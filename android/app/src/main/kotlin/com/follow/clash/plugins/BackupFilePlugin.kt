package com.follow.clash.plugins

import android.app.Activity
import android.content.ContentValues
import android.content.Context
import android.content.IntentSender
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.PluginRegistry
import java.io.File

/// Writes backup archives into the shared Downloads folder and removes them
/// again.
///
/// The app's own data directory dies with the app, so an archive kept there
/// does not outlive an uninstall. A file in `Download/Skyward` does, which is
/// what a backup is for. Scoped storage does not allow a plain file path
/// there, so every operation goes through MediaStore and addresses the file
/// by its content URI.
///
/// Deleting has two cases. While the app that wrote the file is still
/// installed, MediaStore lets it delete its own entry directly. After a
/// reinstall the file belongs to nobody, and Android requires the user to
/// confirm the deletion in a system dialog ([MediaStore.createDeleteRequest]).
class BackupFilePlugin : FlutterPlugin, MethodChannel.MethodCallHandler, ActivityAware {

    private lateinit var context: Context

    private lateinit var methodChannel: MethodChannel

    private var activity: Activity? = null

    private var activityBinding: ActivityPluginBinding? = null

    private val activityResultListener =
        PluginRegistry.ActivityResultListener(::onActivityResult)

    /// The pending system delete dialog, awaited by the Dart call that asked
    /// for it. Only one can be open at a time.
    private var pendingDelete: MethodChannel.Result? = null

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        methodChannel = MethodChannel(binding.binaryMessenger, CHANNEL)
        methodChannel.setMethodCallHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        methodChannel.setMethodCallHandler(null)
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        attachToActivity(binding)
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        attachToActivity(binding)
    }

    override fun onDetachedFromActivity() {
        detachFromActivity()
    }

    override fun onDetachedFromActivityForConfigChanges() {
        detachFromActivity()
    }

    private fun attachToActivity(binding: ActivityPluginBinding) {
        detachFromActivity()
        activityBinding = binding
        activity = binding.activity
        binding.addActivityResultListener(activityResultListener)
    }

    private fun detachFromActivity() {
        activity = null
        val binding = activityBinding ?: return
        activityBinding = null
        binding.removeActivityResultListener(activityResultListener)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "write" -> {
                val sourcePath = call.argument<String>("sourcePath")
                val fileName = call.argument<String>("fileName")
                if (sourcePath.isNullOrBlank() || fileName.isNullOrBlank()) {
                    result.error("bad_arguments", "sourcePath and fileName are required", null)
                } else {
                    result.success(write(sourcePath, fileName))
                }
            }

            "read" -> {
                val uri = call.argument<String>("uri")
                val targetPath = call.argument<String>("targetPath")
                if (uri.isNullOrBlank() || targetPath.isNullOrBlank()) {
                    result.error("bad_arguments", "uri and targetPath are required", null)
                } else {
                    result.success(read(uri, targetPath))
                }
            }

            "exists" -> {
                val uri = call.argument<String>("uri")
                if (uri.isNullOrBlank()) {
                    result.error("bad_arguments", "uri is required", null)
                } else {
                    result.success(exists(uri))
                }
            }

            "delete" -> {
                val uri = call.argument<String>("uri")
                if (uri.isNullOrBlank()) {
                    result.error("bad_arguments", "uri is required", null)
                } else {
                    delete(uri, result)
                }
            }

            "requestDelete" -> {
                val uri = call.argument<String>("uri")
                if (uri.isNullOrBlank()) {
                    result.error("bad_arguments", "uri is required", null)
                } else {
                    requestDelete(uri, result)
                }
            }

            else -> result.notImplemented()
        }
    }

    /// Copies a file into `Download/Skyward` and returns the URI of the entry
    /// it created, or null when the copy failed.
    private fun write(sourcePath: String, fileName: String): String? {
        val source = File(sourcePath)
        if (!source.exists()) {
            return null
        }
        val resolver = context.contentResolver
        val values = ContentValues().apply {
            put(MediaStore.Downloads.DISPLAY_NAME, fileName)
            put(MediaStore.Downloads.MIME_TYPE, MIME_TYPE)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                put(MediaStore.Downloads.RELATIVE_PATH, RELATIVE_PATH)
            }
        }
        val collection = downloadsCollection() ?: return null
        val uri = try {
            resolver.insert(collection, values)
        } catch (_: Exception) {
            null
        } ?: return null
        return try {
            resolver.openOutputStream(uri)?.use { output ->
                source.inputStream().use { input -> input.copyTo(output) }
            } ?: return null
            uri.toString()
        } catch (_: Exception) {
            // A half-written entry must not be left behind for the user to
            // find in their Downloads folder.
            runCatching { resolver.delete(uri, null, null) }
            null
        }
    }

    /// Copies the entry behind [uri] to a plain file, because the archive
    /// reader and the WebDAV client both work on paths.
    private fun read(uri: String, targetPath: String): Boolean {
        val target = File(targetPath)
        return try {
            context.contentResolver.openInputStream(Uri.parse(uri))?.use { input ->
                target.outputStream().use { output -> input.copyTo(output) }
            } != null
        } catch (_: Exception) {
            false
        }
    }

    private fun exists(uri: String): Boolean {
        return try {
            context.contentResolver.openFileDescriptor(Uri.parse(uri), "r")?.use { true } ?: false
        } catch (_: Exception) {
            false
        }
    }

    /// Deletes the entry when MediaStore allows it without asking the user.
    /// A file written by a previous install of this app needs a confirmation
    /// dialog instead, which [requestDelete] raises; the caller gets false
    /// here and follows up with that call.
    private fun delete(uri: String, result: MethodChannel.Result) {
        val deleted = try {
            context.contentResolver.delete(Uri.parse(uri), null, null) > 0
        } catch (_: SecurityException) {
            false
        } catch (_: Exception) {
            false
        }
        result.success(deleted)
    }

    /// Asks Android to show its delete confirmation for an entry this app no
    /// longer owns. Needs API 30; below that the caller keeps the record and
    /// tells the user to remove the file by hand.
    private fun requestDelete(uri: String, result: MethodChannel.Result) {
        val host = activity
        if (host == null) {
            result.success(false)
            return
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R) {
            result.success(false)
            return
        }
        val pending = pendingDelete
        if (pending != null) {
            // A second dialog would replace the first one's result.
            result.success(false)
            return
        }
        try {
            val request = MediaStore.createDeleteRequest(
                context.contentResolver,
                listOf(Uri.parse(uri)),
            )
            pendingDelete = result
            host.startIntentSenderForResult(
                request.intentSender,
                DELETE_REQUEST_CODE,
                null,
                0,
                0,
                0,
            )
        } catch (_: IntentSender.SendIntentException) {
            pendingDelete = null
            result.success(false)
        } catch (_: Exception) {
            pendingDelete = null
            result.success(false)
        }
    }

    private fun onActivityResult(requestCode: Int, resultCode: Int, data: android.content.Intent?): Boolean {
        if (requestCode != DELETE_REQUEST_CODE) {
            return false
        }
        val pending = pendingDelete
        pendingDelete = null
        // The dialog reports whether the user agreed; whether the file is
        // really gone is the caller's next `exists` check.
        pending?.success(resultCode == Activity.RESULT_OK)
        return true
    }

    private fun downloadsCollection(): Uri? {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            MediaStore.Downloads.EXTERNAL_CONTENT_URI
        } else {
            @Suppress("DEPRECATION")
            MediaStore.Files.getContentUri("external")
        }
    }

    companion object {
        const val CHANNEL = "com.follow.clash/backupFile"

        /// The folder inside the shared Downloads folder that holds the
        /// archives. It survives an uninstall, which is the whole point.
        const val RELATIVE_PATH = "Download/Skyward"

        const val MIME_TYPE = "application/zip"

        private const val DELETE_REQUEST_CODE = 0x5B01
    }
}
