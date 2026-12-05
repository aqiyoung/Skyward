// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? _current;

  static AppLocalizations get current {
    assert(
      _current != null,
      'No instance of AppLocalizations was loaded. Try to initialize the AppLocalizations delegate before accessing AppLocalizations.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = AppLocalizations();
      AppLocalizations._current = instance;

      return instance;
    });
  }

  static AppLocalizations of(BuildContext context) {
    final instance = AppLocalizations.maybeOf(context);
    assert(
      instance != null,
      'No instance of AppLocalizations present in the widget tree. Did you add AppLocalizations.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static AppLocalizations? maybeOf(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  /// `Acknowledgments`
  String get acknowledgments {
    return Intl.message(
      'Acknowledgments',
      name: 'acknowledgments',
      desc: '',
      args: [],
    );
  }

  /// `Skyward began as a fork of FlClash by chen08209 and is built on the mihomo (Clash.Meta) core by MetaCubeX. Both are released under GPL-3.0.`
  String get acknowledgmentsDesc {
    return Intl.message(
      'Skyward began as a fork of FlClash by chen08209 and is built on the mihomo (Clash.Meta) core by MetaCubeX. Both are released under GPL-3.0.',
      name: 'acknowledgmentsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Mine`
  String get mine {
    return Intl.message('Mine', name: 'mine', desc: '', args: []);
  }

  /// `Pages`
  String get pagesLabel {
    return Intl.message('Pages', name: 'pagesLabel', desc: '', args: []);
  }

  /// `Tools`
  String get toolEntries {
    return Intl.message('Tools', name: 'toolEntries', desc: '', args: []);
  }

  /// `Search pages, nodes, tools and settings`
  String get searchHint {
    return Intl.message(
      'Search pages, nodes, tools and settings',
      name: 'searchHint',
      desc: '',
      args: [],
    );
  }

  /// `Rule`
  String get rule {
    return Intl.message('Rule', name: 'rule', desc: '', args: []);
  }

  /// `Rules`
  String get rules {
    return Intl.message('Rules', name: 'rules', desc: '', args: []);
  }

  /// `Global`
  String get global {
    return Intl.message('Global', name: 'global', desc: '', args: []);
  }

  /// `Direct`
  String get direct {
    return Intl.message('Direct', name: 'direct', desc: '', args: []);
  }

  /// `Dashboard`
  String get dashboard {
    return Intl.message('Dashboard', name: 'dashboard', desc: '', args: []);
  }

  /// `Proxies`
  String get proxies {
    return Intl.message('Proxies', name: 'proxies', desc: '', args: []);
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Profiles`
  String get profiles {
    return Intl.message('Profiles', name: 'profiles', desc: '', args: []);
  }

  /// `More`
  String get tools {
    return Intl.message('More', name: 'tools', desc: '', args: []);
  }

  /// `Logs`
  String get logs {
    return Intl.message('Logs', name: 'logs', desc: '', args: []);
  }

  /// `Resources`
  String get resources {
    return Intl.message('Resources', name: 'resources', desc: '', args: []);
  }

  /// `Traffic usage`
  String get trafficUsage {
    return Intl.message(
      'Traffic usage',
      name: 'trafficUsage',
      desc: '',
      args: [],
    );
  }

  /// `Network speed`
  String get networkSpeed {
    return Intl.message(
      'Network speed',
      name: 'networkSpeed',
      desc: '',
      args: [],
    );
  }

  /// `Outbound mode`
  String get outboundMode {
    return Intl.message(
      'Outbound mode',
      name: 'outboundMode',
      desc: '',
      args: [],
    );
  }

  /// `Service status`
  String get serviceStatus {
    return Intl.message(
      'Service status',
      name: 'serviceStatus',
      desc: '',
      args: [],
    );
  }

  /// `Access restricted`
  String get serviceRestricted {
    return Intl.message(
      'Access restricted',
      name: 'serviceRestricted',
      desc: '',
      args: [],
    );
  }

  /// `Available`
  String get serviceAvailable {
    return Intl.message(
      'Available',
      name: 'serviceAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Unavailable`
  String get serviceUnavailable {
    return Intl.message(
      'Unavailable',
      name: 'serviceUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Check failed`
  String get serviceFailed {
    return Intl.message(
      'Check failed',
      name: 'serviceFailed',
      desc: '',
      args: [],
    );
  }

  /// `Disallowed ISP`
  String get serviceDisallowedIsp {
    return Intl.message(
      'Disallowed ISP',
      name: 'serviceDisallowedIsp',
      desc: '',
      args: [],
    );
  }

  /// `Blocked`
  String get serviceBlocked {
    return Intl.message('Blocked', name: 'serviceBlocked', desc: '', args: []);
  }

  /// `Region not supported`
  String get serviceUnsupportedRegion {
    return Intl.message(
      'Region not supported',
      name: 'serviceUnsupportedRegion',
      desc: '',
      args: [],
    );
  }

  /// `Originals only`
  String get serviceOriginalsOnly {
    return Intl.message(
      'Originals only',
      name: 'serviceOriginalsOnly',
      desc: '',
      args: [],
    );
  }

  /// `Coming soon`
  String get serviceComingSoon {
    return Intl.message(
      'Coming soon',
      name: 'serviceComingSoon',
      desc: '',
      args: [],
    );
  }

  /// `Not checked`
  String get servicePending {
    return Intl.message(
      'Not checked',
      name: 'servicePending',
      desc: '',
      args: [],
    );
  }

  /// `Manage services`
  String get serviceManage {
    return Intl.message(
      'Manage services',
      name: 'serviceManage',
      desc: '',
      args: [],
    );
  }

  /// `Check`
  String get serviceCheck {
    return Intl.message('Check', name: 'serviceCheck', desc: '', args: []);
  }

  /// `Check all`
  String get serviceCheckAll {
    return Intl.message(
      'Check all',
      name: 'serviceCheckAll',
      desc: '',
      args: [],
    );
  }

  /// `Checked at {time}`
  String serviceCheckedAt(Object time) {
    return Intl.message(
      'Checked at $time',
      name: 'serviceCheckedAt',
      desc: '',
      args: [time],
    );
  }

  /// `Upload`
  String get upload {
    return Intl.message('Upload', name: 'upload', desc: '', args: []);
  }

  /// `Download`
  String get download {
    return Intl.message('Download', name: 'download', desc: '', args: []);
  }

  /// `Used traffic`
  String get usedTraffic {
    return Intl.message(
      'Used traffic',
      name: 'usedTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Total traffic`
  String get totalTraffic {
    return Intl.message(
      'Total traffic',
      name: 'totalTraffic',
      desc: '',
      args: [],
    );
  }

  /// `Expiration time`
  String get expireTime {
    return Intl.message(
      'Expiration time',
      name: 'expireTime',
      desc: '',
      args: [],
    );
  }

  /// `Add a profile to get started`
  String get nullProfileDesc {
    return Intl.message(
      'Add a profile to get started',
      name: 'nullProfileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Language`
  String get language {
    return Intl.message('Language', name: 'language', desc: '', args: []);
  }

  /// `Default`
  String get defaultText {
    return Intl.message('Default', name: 'defaultText', desc: '', args: []);
  }

  /// `More`
  String get more {
    return Intl.message('More', name: 'more', desc: '', args: []);
  }

  /// `Other`
  String get other {
    return Intl.message('Other', name: 'other', desc: '', args: []);
  }

  /// `Other contributors`
  String get otherContributors {
    return Intl.message(
      'Other contributors',
      name: 'otherContributors',
      desc: '',
      args: [],
    );
  }

  /// `App icon design`
  String get appIconDesign {
    return Intl.message(
      'App icon design',
      name: 'appIconDesign',
      desc: '',
      args: [],
    );
  }

  /// `About`
  String get about {
    return Intl.message('About', name: 'about', desc: '', args: []);
  }

  /// `English`
  String get en {
    return Intl.message('English', name: 'en', desc: '', args: []);
  }

  /// `Spanish`
  String get es {
    return Intl.message('Spanish', name: 'es', desc: '', args: []);
  }

  /// `French`
  String get fr {
    return Intl.message('French', name: 'fr', desc: '', args: []);
  }

  /// `Japanese`
  String get ja {
    return Intl.message('Japanese', name: 'ja', desc: '', args: []);
  }

  /// `Korean`
  String get ko {
    return Intl.message('Korean', name: 'ko', desc: '', args: []);
  }

  /// `Russian`
  String get ru {
    return Intl.message('Russian', name: 'ru', desc: '', args: []);
  }

  /// `Simplified Chinese`
  String get zhCN {
    return Intl.message('Simplified Chinese', name: 'zhCN', desc: '', args: []);
  }

  /// `Theme`
  String get theme {
    return Intl.message('Theme', name: 'theme', desc: '', args: []);
  }

  /// `Appearance`
  String get appearance {
    return Intl.message('Appearance', name: 'appearance', desc: '', args: []);
  }

  /// `Preferences`
  String get preferences {
    return Intl.message('Preferences', name: 'preferences', desc: '', args: []);
  }

  /// `More theme settings`
  String get moreThemeSettings {
    return Intl.message(
      'More theme settings',
      name: 'moreThemeSettings',
      desc: '',
      args: [],
    );
  }

  /// `Colors`
  String get colorsSection {
    return Intl.message('Colors', name: 'colorsSection', desc: '', args: []);
  }

  /// `Navigation`
  String get navigationSection {
    return Intl.message(
      'Navigation',
      name: 'navigationSection',
      desc: '',
      args: [],
    );
  }

  /// `Motion`
  String get motionSection {
    return Intl.message('Motion', name: 'motionSection', desc: '', args: []);
  }

  /// `Text`
  String get textSection {
    return Intl.message('Text', name: 'textSection', desc: '', args: []);
  }

  /// `Configuration`
  String get configuration {
    return Intl.message(
      'Configuration',
      name: 'configuration',
      desc: '',
      args: [],
    );
  }

  /// `Data`
  String get data {
    return Intl.message('Data', name: 'data', desc: '', args: []);
  }

  /// `Extend`
  String get extend {
    return Intl.message('Extend', name: 'extend', desc: '', args: []);
  }

  /// `Runtime config`
  String get runtimeConfig {
    return Intl.message(
      'Runtime config',
      name: 'runtimeConfig',
      desc: '',
      args: [],
    );
  }

  /// `Allow LAN`
  String get allowLan {
    return Intl.message('Allow LAN', name: 'allowLan', desc: '', args: []);
  }

  /// `TUN`
  String get tun {
    return Intl.message('TUN', name: 'tun', desc: '', args: []);
  }

  /// `TUN GSO`
  String get tunGso {
    return Intl.message('TUN GSO', name: 'tunGso', desc: '', args: []);
  }

  /// `Boosts network speed. Takes effect after restarting VPN.`
  String get tunGsoDesc {
    return Intl.message(
      'Boosts network speed. Takes effect after restarting VPN.',
      name: 'tunGsoDesc',
      desc: '',
      args: [],
    );
  }

  /// `TUN works only in administrator mode.`
  String get tunDesc {
    return Intl.message(
      'TUN works only in administrator mode.',
      name: 'tunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Minimize on exit`
  String get minimizeOnExit {
    return Intl.message(
      'Minimize on exit',
      name: 'minimizeOnExit',
      desc: '',
      args: [],
    );
  }

  /// `Auto launch`
  String get autoLaunch {
    return Intl.message('Auto launch', name: 'autoLaunch', desc: '', args: []);
  }

  /// `Silent launch`
  String get silentLaunch {
    return Intl.message(
      'Silent launch',
      name: 'silentLaunch',
      desc: '',
      args: [],
    );
  }

  /// `Silent launch starts without showing the window.`
  String get silentLaunchDesc {
    return Intl.message(
      'Silent launch starts without showing the window.',
      name: 'silentLaunchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto run`
  String get autoRun {
    return Intl.message('Auto run', name: 'autoRun', desc: '', args: []);
  }

  /// `Auto run starts the proxy when the app opens.`
  String get autoRunDesc {
    return Intl.message(
      'Auto run starts the proxy when the app opens.',
      name: 'autoRunDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logcat`
  String get logcat {
    return Intl.message('Logcat', name: 'logcat', desc: '', args: []);
  }

  /// `Turning off Logcat hides the logs entry.`
  String get logcatDesc {
    return Intl.message(
      'Turning off Logcat hides the logs entry.',
      name: 'logcatDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto check for updates`
  String get autoCheckUpdate {
    return Intl.message(
      'Auto check for updates',
      name: 'autoCheckUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Verify TLS certificates`
  String get checkCertificate {
    return Intl.message(
      'Verify TLS certificates',
      name: 'checkCertificate',
      desc: '',
      args: [],
    );
  }

  /// `With TLS verification off, subscriptions and backups are open to man-in-the-middle attacks.`
  String get checkCertificateDesc {
    return Intl.message(
      'With TLS verification off, subscriptions and backups are open to man-in-the-middle attacks.',
      name: 'checkCertificateDesc',
      desc: '',
      args: [],
    );
  }

  /// `Access control`
  String get accessControl {
    return Intl.message(
      'Access control',
      name: 'accessControl',
      desc: '',
      args: [],
    );
  }

  /// `Access control picks which apps use the proxy.`
  String get accessControlDesc {
    return Intl.message(
      'Access control picks which apps use the proxy.',
      name: 'accessControlDesc',
      desc: '',
      args: [],
    );
  }

  /// `Edit`
  String get edit {
    return Intl.message('Edit', name: 'edit', desc: '', args: []);
  }

  /// `Confirm`
  String get confirm {
    return Intl.message('Confirm', name: 'confirm', desc: '', args: []);
  }

  /// `Update`
  String get update {
    return Intl.message('Update', name: 'update', desc: '', args: []);
  }

  /// `Version`
  String get version {
    return Intl.message('Version', name: 'version', desc: '', args: []);
  }

  /// `Current version`
  String get currentVersion {
    return Intl.message(
      'Current version',
      name: 'currentVersion',
      desc: '',
      args: [],
    );
  }

  /// `Version update`
  String get versionUpdate {
    return Intl.message(
      'Version update',
      name: 'versionUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Checking…`
  String get versionUpdateChecking {
    return Intl.message(
      'Checking…',
      name: 'versionUpdateChecking',
      desc: '',
      args: [],
    );
  }

  /// `Up to date`
  String get versionUpdateLatest {
    return Intl.message(
      'Up to date',
      name: 'versionUpdateLatest',
      desc: '',
      args: [],
    );
  }

  /// `New version available`
  String get versionUpdateFound {
    return Intl.message(
      'New version available',
      name: 'versionUpdateFound',
      desc: '',
      args: [],
    );
  }

  /// `Downloading…`
  String get versionUpdateDownloading {
    return Intl.message(
      'Downloading…',
      name: 'versionUpdateDownloading',
      desc: '',
      args: [],
    );
  }

  /// `Check failed`
  String get versionUpdateFailed {
    return Intl.message(
      'Check failed',
      name: 'versionUpdateFailed',
      desc: '',
      args: [],
    );
  }

  /// `Add`
  String get add {
    return Intl.message('Add', name: 'add', desc: '', args: []);
  }

  /// `Save`
  String get save {
    return Intl.message('Save', name: 'save', desc: '', args: []);
  }

  /// `Delete`
  String get delete {
    return Intl.message('Delete', name: 'delete', desc: '', args: []);
  }

  /// `seconds`
  String get seconds {
    return Intl.message('seconds', name: 'seconds', desc: '', args: []);
  }

  /// `QR code`
  String get qrcode {
    return Intl.message('QR code', name: 'qrcode', desc: '', args: []);
  }

  /// `Scan a QR code to obtain a profile`
  String get qrcodeDesc {
    return Intl.message(
      'Scan a QR code to obtain a profile',
      name: 'qrcodeDesc',
      desc: '',
      args: [],
    );
  }

  /// `URL`
  String get url {
    return Intl.message('URL', name: 'url', desc: '', args: []);
  }

  /// `Link`
  String get link {
    return Intl.message('Link', name: 'link', desc: '', args: []);
  }

  /// `Obtain a profile from a subscription link or a proxy share link`
  String get linkDesc {
    return Intl.message(
      'Obtain a profile from a subscription link or a proxy share link',
      name: 'linkDesc',
      desc: '',
      args: [],
    );
  }

  /// `File`
  String get file {
    return Intl.message('File', name: 'file', desc: '', args: []);
  }

  /// `Upload a profile file directly`
  String get fileDesc {
    return Intl.message(
      'Upload a profile file directly',
      name: 'fileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Please enter the profile name`
  String get profileNameNullValidationDesc {
    return Intl.message(
      'Please enter the profile name',
      name: 'profileNameNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Rename`
  String get rename {
    return Intl.message('Rename', name: 'rename', desc: '', args: []);
  }

  /// `Please enter the profile URL`
  String get profileUrlNullValidationDesc {
    return Intl.message(
      'Please enter the profile URL',
      name: 'profileUrlNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid profile URL`
  String get profileUrlInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid profile URL',
      name: 'profileUrlInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Auto update`
  String get autoUpdate {
    return Intl.message('Auto update', name: 'autoUpdate', desc: '', args: []);
  }

  /// `Auto-update interval`
  String get autoUpdateInterval {
    return Intl.message(
      'Auto-update interval',
      name: 'autoUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `Please enter the auto-update interval`
  String get profileAutoUpdateIntervalNullValidationDesc {
    return Intl.message(
      'Please enter the auto-update interval',
      name: 'profileAutoUpdateIntervalNullValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid interval`
  String get profileAutoUpdateIntervalInvalidValidationDesc {
    return Intl.message(
      'Please enter a valid interval',
      name: 'profileAutoUpdateIntervalInvalidValidationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Theme mode`
  String get themeMode {
    return Intl.message('Theme mode', name: 'themeMode', desc: '', args: []);
  }

  /// `Theme color`
  String get themeColor {
    return Intl.message('Theme color', name: 'themeColor', desc: '', args: []);
  }

  /// `Preview`
  String get preview {
    return Intl.message('Preview', name: 'preview', desc: '', args: []);
  }

  /// `Auto`
  String get auto {
    return Intl.message('Auto', name: 'auto', desc: '', args: []);
  }

  /// `Light`
  String get light {
    return Intl.message('Light', name: 'light', desc: '', args: []);
  }

  /// `Dark`
  String get dark {
    return Intl.message('Dark', name: 'dark', desc: '', args: []);
  }

  /// `Import from link`
  String get importFromLink {
    return Intl.message(
      'Import from link',
      name: 'importFromLink',
      desc: '',
      args: [],
    );
  }

  /// `Send from phone`
  String get sendFromPhone {
    return Intl.message(
      'Send from phone',
      name: 'sendFromPhone',
      desc: '',
      args: [],
    );
  }

  /// `Scan with your phone and send a link to this device`
  String get sendFromPhoneDesc {
    return Intl.message(
      'Scan with your phone and send a link to this device',
      name: 'sendFromPhoneDesc',
      desc: '',
      args: [],
    );
  }

  /// `Scan the code with your phone's camera and paste the link on the page that opens. Both devices need to be on the same network.`
  String get sendFromPhoneTip {
    return Intl.message(
      'Scan the code with your phone\'s camera and paste the link on the page that opens. Both devices need to be on the same network.',
      name: 'sendFromPhoneTip',
      desc: '',
      args: [],
    );
  }

  /// `This device is not connected to a local network`
  String get sendFromPhoneNoNetwork {
    return Intl.message(
      'This device is not connected to a local network',
      name: 'sendFromPhoneNoNetwork',
      desc: '',
      args: [],
    );
  }

  /// `Receiving a link from your phone needs the Nearby devices permission, which lets Skyward reach the local network. Turn it on in the app's settings.`
  String get sendFromPhonePermissionDenied {
    return Intl.message(
      'Receiving a link from your phone needs the Nearby devices permission, which lets Skyward reach the local network. Turn it on in the app\'s settings.',
      name: 'sendFromPhonePermissionDenied',
      desc: '',
      args: [],
    );
  }

  /// `Send a link to Skyward`
  String get sendFromPhonePageTitle {
    return Intl.message(
      'Send a link to Skyward',
      name: 'sendFromPhonePageTitle',
      desc: '',
      args: [],
    );
  }

  /// `Subscription link or proxy share link`
  String get sendFromPhonePageHint {
    return Intl.message(
      'Subscription link or proxy share link',
      name: 'sendFromPhonePageHint',
      desc: '',
      args: [],
    );
  }

  /// `Send`
  String get send {
    return Intl.message('Send', name: 'send', desc: '', args: []);
  }

  /// `Sent. Confirm the import on the other device.`
  String get sendFromPhonePageSent {
    return Intl.message(
      'Sent. Confirm the import on the other device.',
      name: 'sendFromPhonePageSent',
      desc: '',
      args: [],
    );
  }

  /// `Import the link from your phone?`
  String get sendFromPhoneConfirmTitle {
    return Intl.message(
      'Import the link from your phone?',
      name: 'sendFromPhoneConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Scan with Skyward on another device to import this profile.`
  String get shareQrcodeTip {
    return Intl.message(
      'Scan with Skyward on another device to import this profile.',
      name: 'shareQrcodeTip',
      desc: '',
      args: [],
    );
  }

  /// `This link is too long for a QR code. Use Copy link instead.`
  String get qrcodeTooLongTip {
    return Intl.message(
      'This link is too long for a QR code. Use Copy link instead.',
      name: 'qrcodeTooLongTip',
      desc: '',
      args: [],
    );
  }

  /// `Submit`
  String get submit {
    return Intl.message('Submit', name: 'submit', desc: '', args: []);
  }

  /// `Do you want to create a profile from {url}?`
  String createProfileFromUrlTip(Object url) {
    return Intl.message(
      'Do you want to create a profile from $url?',
      name: 'createProfileFromUrlTip',
      desc: '',
      args: [url],
    );
  }

  /// `Create`
  String get create {
    return Intl.message('Create', name: 'create', desc: '', args: []);
  }

  /// `Please upload a valid QR code`
  String get pleaseUploadValidQrcode {
    return Intl.message(
      'Please upload a valid QR code',
      name: 'pleaseUploadValidQrcode',
      desc: '',
      args: [],
    );
  }

  /// `Blacklist mode`
  String get blacklistMode {
    return Intl.message(
      'Blacklist mode',
      name: 'blacklistMode',
      desc: '',
      args: [],
    );
  }

  /// `Whitelist mode`
  String get whitelistMode {
    return Intl.message(
      'Whitelist mode',
      name: 'whitelistMode',
      desc: '',
      args: [],
    );
  }

  /// `Select all`
  String get selectAll {
    return Intl.message('Select all', name: 'selectAll', desc: '', args: []);
  }

  /// `Deselect all`
  String get cancelSelectAll {
    return Intl.message(
      'Deselect all',
      name: 'cancelSelectAll',
      desc: '',
      args: [],
    );
  }

  /// `App access control`
  String get appAccessControl {
    return Intl.message(
      'App access control',
      name: 'appAccessControl',
      desc: '',
      args: [],
    );
  }

  /// `Only selected apps go through the VPN`
  String get accessControlAllowDesc {
    return Intl.message(
      'Only selected apps go through the VPN',
      name: 'accessControlAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `Selected apps are excluded from the VPN`
  String get accessControlNotAllowDesc {
    return Intl.message(
      'Selected apps are excluded from the VPN',
      name: 'accessControlNotAllowDesc',
      desc: '',
      args: [],
    );
  }

  /// `App access control is disabled`
  String get accessControlDisabledDesc {
    return Intl.message(
      'App access control is disabled',
      name: 'accessControlDisabledDesc',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, other{{count} selected}}`
  String accessControlSelectedCount(num count) {
    return Intl.plural(
      count,
      other: '$count selected',
      name: 'accessControlSelectedCount',
      desc: '',
      args: [count],
    );
  }

  /// `Port`
  String get port {
    return Intl.message('Port', name: 'port', desc: '', args: []);
  }

  /// `Log level`
  String get logLevel {
    return Intl.message('Log level', name: 'logLevel', desc: '', args: []);
  }

  /// `Show`
  String get show {
    return Intl.message('Show', name: 'show', desc: '', args: []);
  }

  /// `Exit`
  String get exit {
    return Intl.message('Exit', name: 'exit', desc: '', args: []);
  }

  /// `System proxy`
  String get systemProxy {
    return Intl.message(
      'System proxy',
      name: 'systemProxy',
      desc: '',
      args: [],
    );
  }

  /// `Safe mode`
  String get safeMode {
    return Intl.message('Safe mode', name: 'safeMode', desc: '', args: []);
  }

  /// `{appName} (Safe mode)`
  String safeModeAppTitle(Object appName) {
    return Intl.message(
      '$appName (Safe mode)',
      name: 'safeModeAppTitle',
      desc: '',
      args: [appName],
    );
  }

  /// `Project`
  String get project {
    return Intl.message('Project', name: 'project', desc: '', args: []);
  }

  /// `Core`
  String get core {
    return Intl.message('Core', name: 'core', desc: '', args: []);
  }

  /// `Tab animation`
  String get tabAnimation {
    return Intl.message(
      'Tab animation',
      name: 'tabAnimation',
      desc: '',
      args: [],
    );
  }

  /// `A multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free.`
  String get desc {
    return Intl.message(
      'A multi-platform proxy client based on ClashMeta, simple and easy to use, open-source and ad-free.',
      name: 'desc',
      desc: '',
      args: [],
    );
  }

  /// `A multi-platform proxy client powered by a from-scratch Rust core, simple and easy to use, open-source and ad-free.`
  String get descRust {
    return Intl.message(
      'A multi-platform proxy client powered by a from-scratch Rust core, simple and easy to use, open-source and ad-free.',
      name: 'descRust',
      desc: '',
      args: [],
    );
  }

  /// `Starting VPN…`
  String get startVpn {
    return Intl.message('Starting VPN…', name: 'startVpn', desc: '', args: []);
  }

  /// `Stopping VPN…`
  String get stopVpn {
    return Intl.message('Stopping VPN…', name: 'stopVpn', desc: '', args: []);
  }

  /// `Local network permission denied: using the gvisor stack, LAN is unreachable.`
  String get localNetworkDeniedTip {
    return Intl.message(
      'Local network permission denied: using the gvisor stack, LAN is unreachable.',
      name: 'localNetworkDeniedTip',
      desc: '',
      args: [],
    );
  }

  /// `Compatibility mode`
  String get compatible {
    return Intl.message(
      'Compatibility mode',
      name: 'compatible',
      desc: '',
      args: [],
    );
  }

  /// `The current proxy group cannot be selected`
  String get notSelectedTip {
    return Intl.message(
      'The current proxy group cannot be selected',
      name: 'notSelectedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to switch proxy; the previous selection has been restored`
  String get changeProxyFailedTip {
    return Intl.message(
      'Failed to switch proxy; the previous selection has been restored',
      name: 'changeProxyFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Failed to save the change; it has been rolled back`
  String get databaseWriteFailedTip {
    return Intl.message(
      'Failed to save the change; it has been rolled back',
      name: 'databaseWriteFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Tip`
  String get tip {
    return Intl.message('Tip', name: 'tip', desc: '', args: []);
  }

  /// `Account`
  String get account {
    return Intl.message('Account', name: 'account', desc: '', args: []);
  }

  /// `Backup`
  String get backup {
    return Intl.message('Backup', name: 'backup', desc: '', args: []);
  }

  /// `Backup successful`
  String get backupSuccess {
    return Intl.message(
      'Backup successful',
      name: 'backupSuccess',
      desc: '',
      args: [],
    );
  }

  /// `No info`
  String get noInfo {
    return Intl.message('No info', name: 'noInfo', desc: '', args: []);
  }

  /// `Please bind WebDAV`
  String get pleaseBindWebDAV {
    return Intl.message(
      'Please bind WebDAV',
      name: 'pleaseBindWebDAV',
      desc: '',
      args: [],
    );
  }

  /// `Bind`
  String get bind {
    return Intl.message('Bind', name: 'bind', desc: '', args: []);
  }

  /// `Connectivity: `
  String get connectivity {
    return Intl.message(
      'Connectivity: ',
      name: 'connectivity',
      desc: '',
      args: [],
    );
  }

  /// `WebDAV configuration`
  String get webDAVConfiguration {
    return Intl.message(
      'WebDAV configuration',
      name: 'webDAVConfiguration',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `WebDAV server address`
  String get addressHelp {
    return Intl.message(
      'WebDAV server address',
      name: 'addressHelp',
      desc: '',
      args: [],
    );
  }

  /// `Please enter a valid WebDAV address`
  String get addressTip {
    return Intl.message(
      'Please enter a valid WebDAV address',
      name: 'addressTip',
      desc: '',
      args: [],
    );
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Authentication`
  String get authentication {
    return Intl.message(
      'Authentication',
      name: 'authentication',
      desc: '',
      args: [],
    );
  }

  /// `Authentication asks for a username and password on the local proxy port.`
  String get authenticationDesc {
    return Intl.message(
      'Authentication asks for a username and password on the local proxy port.',
      name: 'authenticationDesc',
      desc: '',
      args: [],
    );
  }

  /// `The system proxy is not applied while authentication is on.`
  String get authenticationSystemProxyDesc {
    return Intl.message(
      'The system proxy is not applied while authentication is on.',
      name: 'authenticationSystemProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Check for updates`
  String get checkUpdate {
    return Intl.message(
      'Check for updates',
      name: 'checkUpdate',
      desc: '',
      args: [],
    );
  }

  /// `New version found`
  String get discoverNewVersion {
    return Intl.message(
      'New version found',
      name: 'discoverNewVersion',
      desc: '',
      args: [],
    );
  }

  /// `The app is already up to date`
  String get checkUpdateError {
    return Intl.message(
      'The app is already up to date',
      name: 'checkUpdateError',
      desc: '',
      args: [],
    );
  }

  /// `Download`
  String get goDownload {
    return Intl.message('Download', name: 'goDownload', desc: '', args: []);
  }

  /// `Unknown`
  String get unknown {
    return Intl.message('Unknown', name: 'unknown', desc: '', args: []);
  }

  /// `Region`
  String get country {
    return Intl.message('Region', name: 'country', desc: '', args: []);
  }

  /// `Search`
  String get search {
    return Intl.message('Search', name: 'search', desc: '', args: []);
  }

  /// `Allow apps to bypass VPN`
  String get allowBypass {
    return Intl.message(
      'Allow apps to bypass VPN',
      name: 'allowBypass',
      desc: '',
      args: [],
    );
  }

  /// `External controller`
  String get externalController {
    return Intl.message(
      'External controller',
      name: 'externalController',
      desc: '',
      args: [],
    );
  }

  /// `The external controller lets you control the core on port 9090.`
  String get externalControllerDesc {
    return Intl.message(
      'The external controller lets you control the core on port 9090.',
      name: 'externalControllerDesc',
      desc: '',
      args: [],
    );
  }

  /// `External controller secret`
  String get externalControllerSecret {
    return Intl.message(
      'External controller secret',
      name: 'externalControllerSecret',
      desc: '',
      args: [],
    );
  }

  /// `IPv6 traffic is received only while IPv6 is on.`
  String get ipv6Desc {
    return Intl.message(
      'IPv6 traffic is received only while IPv6 is on.',
      name: 'ipv6Desc',
      desc: '',
      args: [],
    );
  }

  /// `App`
  String get app {
    return Intl.message('App', name: 'app', desc: '', args: []);
  }

  /// `General`
  String get general {
    return Intl.message('General', name: 'general', desc: '', args: []);
  }

  /// `Startup and background`
  String get startupAndBackground {
    return Intl.message(
      'Startup and background',
      name: 'startupAndBackground',
      desc: '',
      args: [],
    );
  }

  /// `Requests and updates`
  String get requestsAndUpdates {
    return Intl.message(
      'Requests and updates',
      name: 'requestsAndUpdates',
      desc: '',
      args: [],
    );
  }

  /// `Logs and diagnostics`
  String get logsAndDiagnostics {
    return Intl.message(
      'Logs and diagnostics',
      name: 'logsAndDiagnostics',
      desc: '',
      args: [],
    );
  }

  /// `User-Agent`
  String get userAgent {
    return Intl.message('User-Agent', name: 'userAgent', desc: '', args: []);
  }

  /// `Unified delay`
  String get unifiedDelay {
    return Intl.message(
      'Unified delay',
      name: 'unifiedDelay',
      desc: '',
      args: [],
    );
  }

  /// `TCP concurrent`
  String get tcpConcurrent {
    return Intl.message(
      'TCP concurrent',
      name: 'tcpConcurrent',
      desc: '',
      args: [],
    );
  }

  /// `Geo low-memory mode`
  String get geodataLoader {
    return Intl.message(
      'Geo low-memory mode',
      name: 'geodataLoader',
      desc: '',
      args: [],
    );
  }

  /// `Requests`
  String get requests {
    return Intl.message('Requests', name: 'requests', desc: '', args: []);
  }

  /// `Recent requests`
  String get recentRequests {
    return Intl.message(
      'Recent requests',
      name: 'recentRequests',
      desc: '',
      args: [],
    );
  }

  /// `Find process`
  String get findProcessMode {
    return Intl.message(
      'Find process',
      name: 'findProcessMode',
      desc: '',
      args: [],
    );
  }

  /// `Init`
  String get init {
    return Intl.message('Init', name: 'init', desc: '', args: []);
  }

  /// `Never expires`
  String get infiniteTime {
    return Intl.message(
      'Never expires',
      name: 'infiniteTime',
      desc: '',
      args: [],
    );
  }

  /// `Connections`
  String get connections {
    return Intl.message('Connections', name: 'connections', desc: '', args: []);
  }

  /// `Live connections`
  String get liveConnections {
    return Intl.message(
      'Live connections',
      name: 'liveConnections',
      desc: '',
      args: [],
    );
  }

  /// `Inbound`
  String get inbound {
    return Intl.message('Inbound', name: 'inbound', desc: '', args: []);
  }

  /// `Intranet IP`
  String get intranetIP {
    return Intl.message('Intranet IP', name: 'intranetIP', desc: '', args: []);
  }

  /// `View`
  String get view {
    return Intl.message('View', name: 'view', desc: '', args: []);
  }

  /// `Cut`
  String get cut {
    return Intl.message('Cut', name: 'cut', desc: '', args: []);
  }

  /// `Copy`
  String get copy {
    return Intl.message('Copy', name: 'copy', desc: '', args: []);
  }

  /// `Couldn't copy to the clipboard. The selection may be too large`
  String get clipboardWriteFailed {
    return Intl.message(
      'Couldn\'t copy to the clipboard. The selection may be too large',
      name: 'clipboardWriteFailed',
      desc: '',
      args: [],
    );
  }

  /// `Paste`
  String get paste {
    return Intl.message('Paste', name: 'paste', desc: '', args: []);
  }

  /// `Test URL`
  String get testUrl {
    return Intl.message('Test URL', name: 'testUrl', desc: '', args: []);
  }

  /// `Delay test timeout`
  String get delayTestTimeout {
    return Intl.message(
      'Delay test timeout',
      name: 'delayTestTimeout',
      desc: '',
      args: [],
    );
  }

  /// `Sync`
  String get sync {
    return Intl.message('Sync', name: 'sync', desc: '', args: []);
  }

  /// `Hide from recent tasks`
  String get exclude {
    return Intl.message(
      'Hide from recent tasks',
      name: 'exclude',
      desc: '',
      args: [],
    );
  }

  /// `Compact`
  String get compact {
    return Intl.message('Compact', name: 'compact', desc: '', args: []);
  }

  /// `Tab`
  String get tab {
    return Intl.message('Tab', name: 'tab', desc: '', args: []);
  }

  /// `List`
  String get list {
    return Intl.message('List', name: 'list', desc: '', args: []);
  }

  /// `Delay`
  String get delay {
    return Intl.message('Delay', name: 'delay', desc: '', args: []);
  }

  /// `Style`
  String get style {
    return Intl.message('Style', name: 'style', desc: '', args: []);
  }

  /// `Size`
  String get size {
    return Intl.message('Size', name: 'size', desc: '', args: []);
  }

  /// `Sort`
  String get sort {
    return Intl.message('Sort', name: 'sort', desc: '', args: []);
  }

  /// `Columns`
  String get columns {
    return Intl.message('Columns', name: 'columns', desc: '', args: []);
  }

  /// `Proxy group`
  String get proxyGroup {
    return Intl.message('Proxy group', name: 'proxyGroup', desc: '', args: []);
  }

  /// `Go`
  String get go {
    return Intl.message('Go', name: 'go', desc: '', args: []);
  }

  /// `External link`
  String get externalLink {
    return Intl.message(
      'External link',
      name: 'externalLink',
      desc: '',
      args: [],
    );
  }

  /// `Auto close connections`
  String get autoCloseConnections {
    return Intl.message(
      'Auto close connections',
      name: 'autoCloseConnections',
      desc: '',
      args: [],
    );
  }

  /// `Auto close connections drops open connections when you switch proxies.`
  String get autoCloseConnectionsDesc {
    return Intl.message(
      'Auto close connections drops open connections when you switch proxies.',
      name: 'autoCloseConnectionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Only count proxy traffic`
  String get onlyStatisticsProxy {
    return Intl.message(
      'Only count proxy traffic',
      name: 'onlyStatisticsProxy',
      desc: '',
      args: [],
    );
  }

  /// `Stop button in notification`
  String get showNotificationStopAction {
    return Intl.message(
      'Stop button in notification',
      name: 'showNotificationStopAction',
      desc: '',
      args: [],
    );
  }

  /// `Hide the ongoing notification`
  String get hideNotification {
    return Intl.message(
      'Hide the ongoing notification',
      name: 'hideNotification',
      desc: '',
      args: [],
    );
  }

  /// `The proxy keeps running. Android requires a foreground service to post one, so this makes it silent and keeps it off the lock screen; system settings can turn it off entirely`
  String get hideNotificationTip {
    return Intl.message(
      'The proxy keeps running. Android requires a foreground service to post one, so this makes it silent and keeps it off the lock screen; system settings can turn it off entirely',
      name: 'hideNotificationTip',
      desc: '',
      args: [],
    );
  }

  /// `Pure black mode`
  String get pureBlackMode {
    return Intl.message(
      'Pure black mode',
      name: 'pureBlackMode',
      desc: '',
      args: [],
    );
  }

  /// `Sidebar`
  String get sidebar {
    return Intl.message('Sidebar', name: 'sidebar', desc: '', args: []);
  }

  /// `Background blur`
  String get backgroundBlur {
    return Intl.message(
      'Background blur',
      name: 'backgroundBlur',
      desc: '',
      args: [],
    );
  }

  /// `Background blur lets the desktop behind the window show through the sidebar.`
  String get sidebarBlurDesc {
    return Intl.message(
      'Background blur lets the desktop behind the window show through the sidebar.',
      name: 'sidebarBlurDesc',
      desc: '',
      args: [],
    );
  }

  /// `Liquid Glass`
  String get liquidGlass {
    return Intl.message(
      'Liquid Glass',
      name: 'liquidGlass',
      desc: '',
      args: [],
    );
  }

  /// `TCP keep-alive interval`
  String get keepAliveIntervalDesc {
    return Intl.message(
      'TCP keep-alive interval',
      name: 'keepAliveIntervalDesc',
      desc: '',
      args: [],
    );
  }

  /// ` entries`
  String get entries {
    return Intl.message(' entries', name: 'entries', desc: '', args: []);
  }

  /// `Local`
  String get local {
    return Intl.message('Local', name: 'local', desc: '', args: []);
  }

  /// `Remote`
  String get remote {
    return Intl.message('Remote', name: 'remote', desc: '', args: []);
  }

  /// `Mode`
  String get mode {
    return Intl.message('Mode', name: 'mode', desc: '', args: []);
  }

  /// `Time`
  String get time {
    return Intl.message('Time', name: 'time', desc: '', args: []);
  }

  /// `Source`
  String get source {
    return Intl.message('Source', name: 'source', desc: '', args: []);
  }

  /// `Action`
  String get action {
    return Intl.message('Action', name: 'action', desc: '', args: []);
  }

  /// `Smart selection`
  String get intelligentSelected {
    return Intl.message(
      'Smart selection',
      name: 'intelligentSelected',
      desc: '',
      args: [],
    );
  }

  /// `Import from clipboard`
  String get clipboardImport {
    return Intl.message(
      'Import from clipboard',
      name: 'clipboardImport',
      desc: '',
      args: [],
    );
  }

  /// `Export to clipboard`
  String get clipboardExport {
    return Intl.message(
      'Export to clipboard',
      name: 'clipboardExport',
      desc: '',
      args: [],
    );
  }

  /// `Layout`
  String get layout {
    return Intl.message('Layout', name: 'layout', desc: '', args: []);
  }

  /// `Tight`
  String get tight {
    return Intl.message('Tight', name: 'tight', desc: '', args: []);
  }

  /// `Standard`
  String get standard {
    return Intl.message('Standard', name: 'standard', desc: '', args: []);
  }

  /// `Ultra`
  String get ultra {
    return Intl.message('Ultra', name: 'ultra', desc: '', args: []);
  }

  /// `Loose`
  String get loose {
    return Intl.message('Loose', name: 'loose', desc: '', args: []);
  }

  /// `Sort profiles`
  String get profilesSort {
    return Intl.message(
      'Sort profiles',
      name: 'profilesSort',
      desc: '',
      args: [],
    );
  }

  /// `Start`
  String get start {
    return Intl.message('Start', name: 'start', desc: '', args: []);
  }

  /// `Run time`
  String get runTime {
    return Intl.message('Run time', name: 'runTime', desc: '', args: []);
  }

  /// `Stop`
  String get stop {
    return Intl.message('Stop', name: 'stop', desc: '', args: []);
  }

  /// `Key`
  String get key {
    return Intl.message('Key', name: 'key', desc: '', args: []);
  }

  /// `Value`
  String get value {
    return Intl.message('Value', name: 'value', desc: '', args: []);
  }

  /// `VPN routes all system traffic through VpnService automatically.`
  String get vpnEnableDesc {
    return Intl.message(
      'VPN routes all system traffic through VpnService automatically.',
      name: 'vpnEnableDesc',
      desc: '',
      args: [],
    );
  }

  /// `VPN behaviour`
  String get vpnBehavior {
    return Intl.message(
      'VPN behaviour',
      name: 'vpnBehavior',
      desc: '',
      args: [],
    );
  }

  /// `Traffic scope`
  String get takeoverScope {
    return Intl.message(
      'Traffic scope',
      name: 'takeoverScope',
      desc: '',
      args: [],
    );
  }

  /// `Once the VPN is up, Android routes 0.0.0.0/0 through it; there is no separate switch.`
  String get takeoverScopeDesc {
    return Intl.message(
      'Once the VPN is up, Android routes 0.0.0.0/0 through it; there is no separate switch.',
      name: 'takeoverScopeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Always on`
  String get takeoverScopeAlways {
    return Intl.message(
      'Always on',
      name: 'takeoverScopeAlways',
      desc: '',
      args: [],
    );
  }

  /// `LAN proxy`
  String get localNetwork {
    return Intl.message('LAN proxy', name: 'localNetwork', desc: '', args: []);
  }

  /// `When off, LAN, loopback and multicast addresses bypass the virtual interface.`
  String get localNetworkDesc {
    return Intl.message(
      'When off, LAN, loopback and multicast addresses bypass the virtual interface.',
      name: 'localNetworkDesc',
      desc: '',
      args: [],
    );
  }

  /// `Apps may bring up their own VPN and leave this one.`
  String get allowBypassDesc {
    return Intl.message(
      'Apps may bring up their own VPN and leave this one.',
      name: 'allowBypassDesc',
      desc: '',
      args: [],
    );
  }

  /// `Per app`
  String get perApp {
    return Intl.message('Per app', name: 'perApp', desc: '', args: []);
  }

  /// `Choose which apps use the proxy.`
  String get perAppDesc {
    return Intl.message(
      'Choose which apps use the proxy.',
      name: 'perAppDesc',
      desc: '',
      args: [],
    );
  }

  /// `An empty route address takes over all traffic; excluded subnets stay outside the virtual interface.`
  String get tunRouteDesc {
    return Intl.message(
      'An empty route address takes over all traffic; excluded subnets stay outside the virtual interface.',
      name: 'tunRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Options`
  String get options {
    return Intl.message('Options', name: 'options', desc: '', args: []);
  }

  /// `Enabled`
  String get enabled {
    return Intl.message('Enabled', name: 'enabled', desc: '', args: []);
  }

  /// `Disabled`
  String get disabled {
    return Intl.message('Disabled', name: 'disabled', desc: '', args: []);
  }

  /// `UWP loopback exemption`
  String get loopback {
    return Intl.message(
      'UWP loopback exemption',
      name: 'loopback',
      desc: '',
      args: [],
    );
  }

  /// `External resources`
  String get providers {
    return Intl.message(
      'External resources',
      name: 'providers',
      desc: '',
      args: [],
    );
  }

  /// `Proxy providers`
  String get proxyProviders {
    return Intl.message(
      'Proxy providers',
      name: 'proxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Rule providers`
  String get ruleProviders {
    return Intl.message(
      'Rule providers',
      name: 'ruleProviders',
      desc: '',
      args: [],
    );
  }

  /// `Only remote providers are supported`
  String get providerUrlTip {
    return Intl.message(
      'Only remote providers are supported',
      name: 'providerUrlTip',
      desc: '',
      args: [],
    );
  }

  /// `The rule set has no usable entries`
  String get ruleSetEmptyTip {
    return Intl.message(
      'The rule set has no usable entries',
      name: 'ruleSetEmptyTip',
      desc: '',
      args: [],
    );
  }

  /// `The rule set mixes domains and IP ranges, so its type cannot be told`
  String get ruleSetMixedTip {
    return Intl.message(
      'The rule set mixes domains and IP ranges, so its type cannot be told',
      name: 'ruleSetMixedTip',
      desc: '',
      args: [],
    );
  }

  /// `This mrs file cannot be read`
  String get ruleSetInvalidTip {
    return Intl.message(
      'This mrs file cannot be read',
      name: 'ruleSetInvalidTip',
      desc: '',
      args: [],
    );
  }

  /// `Subscription info`
  String get subscriptionInfo {
    return Intl.message(
      'Subscription info',
      name: 'subscriptionInfo',
      desc: '',
      args: [],
    );
  }

  /// `NTP takes the time from an NTP server instead of the system clock.`
  String get ntpStatusDesc {
    return Intl.message(
      'NTP takes the time from an NTP server instead of the system clock.',
      name: 'ntpStatusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get server {
    return Intl.message('Server', name: 'server', desc: '', args: []);
  }

  /// `Sync interval (minutes)`
  String get ntpInterval {
    return Intl.message(
      'Sync interval (minutes)',
      name: 'ntpInterval',
      desc: '',
      args: [],
    );
  }

  /// `Dialer proxy`
  String get dialerProxy {
    return Intl.message(
      'Dialer proxy',
      name: 'dialerProxy',
      desc: '',
      args: [],
    );
  }

  /// `Dialer proxy is the outbound used to reach the NTP server.`
  String get dialerProxyDesc {
    return Intl.message(
      'Dialer proxy is the outbound used to reach the NTP server.',
      name: 'dialerProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Write to system`
  String get writeToSystem {
    return Intl.message(
      'Write to system',
      name: 'writeToSystem',
      desc: '',
      args: [],
    );
  }

  /// `Write to system also sets the system clock; Android ignores it.`
  String get writeToSystemDesc {
    return Intl.message(
      'Write to system also sets the system clock; Android ignores it.',
      name: 'writeToSystemDesc',
      desc: '',
      args: [],
    );
  }

  /// `Sniffer`
  String get sniffer {
    return Intl.message('Sniffer', name: 'sniffer', desc: '', args: []);
  }

  /// `The sniffer reads the domain from TLS, HTTP and QUIC traffic so rules can match it.`
  String get snifferStatusDesc {
    return Intl.message(
      'The sniffer reads the domain from TLS, HTTP and QUIC traffic so rules can match it.',
      name: 'snifferStatusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Override destination`
  String get overrideDestination {
    return Intl.message(
      'Override destination',
      name: 'overrideDestination',
      desc: '',
      args: [],
    );
  }

  /// `Override destination connects to the sniffed domain instead of the original address.`
  String get overrideDestinationDesc {
    return Intl.message(
      'Override destination connects to the sniffed domain instead of the original address.',
      name: 'overrideDestinationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Force DNS mapping`
  String get forceDnsMapping {
    return Intl.message(
      'Force DNS mapping',
      name: 'forceDnsMapping',
      desc: '',
      args: [],
    );
  }

  /// `Force DNS mapping also sniffs connections whose domain came from a DNS mapping.`
  String get forceDnsMappingDesc {
    return Intl.message(
      'Force DNS mapping also sniffs connections whose domain came from a DNS mapping.',
      name: 'forceDnsMappingDesc',
      desc: '',
      args: [],
    );
  }

  /// `Parse pure IP`
  String get parsePureIp {
    return Intl.message(
      'Parse pure IP',
      name: 'parsePureIp',
      desc: '',
      args: [],
    );
  }

  /// `Parse pure IP sniffs connections that carry only an IP address.`
  String get parsePureIpDesc {
    return Intl.message(
      'Parse pure IP sniffs connections that carry only an IP address.',
      name: 'parsePureIpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Force domains`
  String get forceDomain {
    return Intl.message(
      'Force domains',
      name: 'forceDomain',
      desc: '',
      args: [],
    );
  }

  /// `Force domains are sniffed too; other connections that already have a domain are left alone.`
  String get forceDomainDesc {
    return Intl.message(
      'Force domains are sniffed too; other connections that already have a domain are left alone.',
      name: 'forceDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skip domains`
  String get skipDomain {
    return Intl.message('Skip domains', name: 'skipDomain', desc: '', args: []);
  }

  /// `A sniffed domain on the Skip domains list is not used.`
  String get skipDomainDesc {
    return Intl.message(
      'A sniffed domain on the Skip domains list is not used.',
      name: 'skipDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skip source addresses`
  String get skipSrcAddress {
    return Intl.message(
      'Skip source addresses',
      name: 'skipSrcAddress',
      desc: '',
      args: [],
    );
  }

  /// `Skip destination addresses`
  String get skipDstAddress {
    return Intl.message(
      'Skip destination addresses',
      name: 'skipDstAddress',
      desc: '',
      args: [],
    );
  }

  /// `Protocols`
  String get sniffProtocols {
    return Intl.message(
      'Protocols',
      name: 'sniffProtocols',
      desc: '',
      args: [],
    );
  }

  /// `Ports`
  String get ports {
    return Intl.message('Ports', name: 'ports', desc: '', args: []);
  }

  /// `Override entries`
  String get overrideEntries {
    return Intl.message(
      'Override entries',
      name: 'overrideEntries',
      desc: '',
      args: [],
    );
  }

  /// `Add override entry`
  String get addOverrideEntry {
    return Intl.message(
      'Add override entry',
      name: 'addOverrideEntry',
      desc: '',
      args: [],
    );
  }

  /// `DNS override`
  String get dnsOverride {
    return Intl.message(
      'DNS override',
      name: 'dnsOverride',
      desc: '',
      args: [],
    );
  }

  /// `Entries added here replace the DNS of every URL and file profile; anything not added keeps the profile's own setting. Custom profiles set their DNS in their content.`
  String get dnsOverrideDesc {
    return Intl.message(
      'Entries added here replace the DNS of every URL and file profile; anything not added keeps the profile\'s own setting. Custom profiles set their DNS in their content.',
      name: 'dnsOverrideDesc',
      desc: '',
      args: [],
    );
  }

  /// `This profile lists DNS policies of its own; the entries here replace them whole, so every rule they carried that is not set here stops applying.`
  String get dnsPolicyReplaced {
    return Intl.message(
      'This profile lists DNS policies of its own; the entries here replace them whole, so every rule they carried that is not set here stops applying.',
      name: 'dnsPolicyReplaced',
      desc: '',
      args: [],
    );
  }

  /// `settings`
  String get settingEntries {
    return Intl.message('settings', name: 'settingEntries', desc: '', args: []);
  }

  /// `Add setting`
  String get addSettingEntry {
    return Intl.message(
      'Add setting',
      name: 'addSettingEntry',
      desc: '',
      args: [],
    );
  }

  /// `Applies to this profile only; anything not added uses its default.`
  String get profileSettingsDesc {
    return Intl.message(
      'Applies to this profile only; anything not added uses its default.',
      name: 'profileSettingsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Health check`
  String get healthCheck {
    return Intl.message(
      'Health check',
      name: 'healthCheck',
      desc: '',
      args: [],
    );
  }

  /// `Discard the changes?`
  String get discardChanges {
    return Intl.message(
      'Discard the changes?',
      name: 'discardChanges',
      desc: '',
      args: [],
    );
  }

  /// `Quick edit`
  String get quickEdit {
    return Intl.message('Quick edit', name: 'quickEdit', desc: '', args: []);
  }

  /// `Status`
  String get status {
    return Intl.message('Status', name: 'status', desc: '', args: []);
  }

  /// `With DNS off, the system DNS is used.`
  String get statusDesc {
    return Intl.message(
      'With DNS off, the system DNS is used.',
      name: 'statusDesc',
      desc: '',
      args: [],
    );
  }

  /// `Respect rules`
  String get respectRules {
    return Intl.message(
      'Respect rules',
      name: 'respectRules',
      desc: '',
      args: [],
    );
  }

  /// `Respect rules routes DNS connections by the rules and needs a Proxy Server Nameserver.`
  String get respectRulesDesc {
    return Intl.message(
      'Respect rules routes DNS connections by the rules and needs a Proxy Server Nameserver.',
      name: 'respectRulesDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS mode`
  String get dnsMode {
    return Intl.message('DNS mode', name: 'dnsMode', desc: '', args: []);
  }

  /// `Fake-IP range`
  String get fakeipRange {
    return Intl.message(
      'Fake-IP range',
      name: 'fakeipRange',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP filter`
  String get fakeipFilter {
    return Intl.message(
      'Fake-IP filter',
      name: 'fakeipFilter',
      desc: '',
      args: [],
    );
  }

  /// `Use hosts`
  String get useHosts {
    return Intl.message('Use hosts', name: 'useHosts', desc: '', args: []);
  }

  /// `Use system hosts`
  String get useSystemHosts {
    return Intl.message(
      'Use system hosts',
      name: 'useSystemHosts',
      desc: '',
      args: [],
    );
  }

  /// `Fallback filter`
  String get fallbackFilter {
    return Intl.message(
      'Fallback filter',
      name: 'fallbackFilter',
      desc: '',
      args: [],
    );
  }

  /// `Domain`
  String get domain {
    return Intl.message('Domain', name: 'domain', desc: '', args: []);
  }

  /// `Listen routing mark`
  String get listenRoutingMark {
    return Intl.message(
      'Listen routing mark',
      name: 'listenRoutingMark',
      desc: '',
      args: [],
    );
  }

  /// `Listen routing mark works only on Linux.`
  String get listenRoutingMarkDesc {
    return Intl.message(
      'Listen routing mark works only on Linux.',
      name: 'listenRoutingMarkDesc',
      desc: '',
      args: [],
    );
  }

  /// `IPv6 timeout (ms)`
  String get ipv6Timeout {
    return Intl.message(
      'IPv6 timeout (ms)',
      name: 'ipv6Timeout',
      desc: '',
      args: [],
    );
  }

  /// `Cache algorithm`
  String get cacheAlgorithm {
    return Intl.message(
      'Cache algorithm',
      name: 'cacheAlgorithm',
      desc: '',
      args: [],
    );
  }

  /// `Cache size`
  String get cacheMaxSize {
    return Intl.message('Cache size', name: 'cacheMaxSize', desc: '', args: []);
  }

  /// `Fake-IP range (IPv6)`
  String get fakeipRange6 {
    return Intl.message(
      'Fake-IP range (IPv6)',
      name: 'fakeipRange6',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP filter mode`
  String get fakeipFilterMode {
    return Intl.message(
      'Fake-IP filter mode',
      name: 'fakeipFilterMode',
      desc: '',
      args: [],
    );
  }

  /// `In Fake-IP filter mode, blacklist excludes matches, whitelist fakes only matches, and rule matches as rules.`
  String get fakeipFilterModeDesc {
    return Intl.message(
      'In Fake-IP filter mode, blacklist excludes matches, whitelist fakes only matches, and rule matches as rules.',
      name: 'fakeipFilterModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Fake-IP TTL`
  String get fakeipTtl {
    return Intl.message('Fake-IP TTL', name: 'fakeipTtl', desc: '', args: []);
  }

  /// `Reset`
  String get reset {
    return Intl.message('Reset', name: 'reset', desc: '', args: []);
  }

  /// `Show/Hide`
  String get actionView {
    return Intl.message('Show/Hide', name: 'actionView', desc: '', args: []);
  }

  /// `Start/Stop`
  String get actionStart {
    return Intl.message('Start/Stop', name: 'actionStart', desc: '', args: []);
  }

  /// `Switch mode`
  String get actionMode {
    return Intl.message('Switch mode', name: 'actionMode', desc: '', args: []);
  }

  /// `System proxy`
  String get actionProxy {
    return Intl.message(
      'System proxy',
      name: 'actionProxy',
      desc: '',
      args: [],
    );
  }

  /// `TUN`
  String get actionTun {
    return Intl.message('TUN', name: 'actionTun', desc: '', args: []);
  }

  /// `Rule mode`
  String get actionRuleMode {
    return Intl.message(
      'Rule mode',
      name: 'actionRuleMode',
      desc: '',
      args: [],
    );
  }

  /// `Global mode`
  String get actionGlobalMode {
    return Intl.message(
      'Global mode',
      name: 'actionGlobalMode',
      desc: '',
      args: [],
    );
  }

  /// `Direct mode`
  String get actionDirectMode {
    return Intl.message(
      'Direct mode',
      name: 'actionDirectMode',
      desc: '',
      args: [],
    );
  }

  /// `Test all delays`
  String get actionDelayTest {
    return Intl.message(
      'Test all delays',
      name: 'actionDelayTest',
      desc: '',
      args: [],
    );
  }

  /// `Update profiles`
  String get actionUpdateProfiles {
    return Intl.message(
      'Update profiles',
      name: 'actionUpdateProfiles',
      desc: '',
      args: [],
    );
  }

  /// `Disclaimer`
  String get disclaimer {
    return Intl.message('Disclaimer', name: 'disclaimer', desc: '', args: []);
  }

  /// `Before using Skyward ("the Software"), please read this statement carefully and make sure you understand all of it. Tapping "Agree" means you have read, understood, and accept every term below. If you do not agree, tap "Exit" and stop using the Software.`
  String get disclaimerDesc {
    return Intl.message(
      'Before using Skyward ("the Software"), please read this statement carefully and make sure you understand all of it. Tapping "Agree" means you have read, understood, and accept every term below. If you do not agree, tap "Exit" and stop using the Software.',
      name: 'disclaimerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Nature of the software`
  String get disclaimerSoftwareTitle {
    return Intl.message(
      'Nature of the software',
      name: 'disclaimerSoftwareTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is an open-source network proxy client built on the Clash.Meta (mihomo) core. It only provides local tooling such as configuration management, rule-based routing, and traffic forwarding.`
  String get disclaimerSoftwareContent {
    return Intl.message(
      'The Software is an open-source network proxy client built on the Clash.Meta (mihomo) core. It only provides local tooling such as configuration management, rule-based routing, and traffic forwarding.',
      name: 'disclaimerSoftwareContent',
      desc: '',
      args: [],
    );
  }

  /// `The Software itself does not provide any proxy server, node, subscription, or network access service, and has no partnership, agency, or guarantee relationship with any provider of such services.`
  String get disclaimerNoServiceStatement {
    return Intl.message(
      'The Software itself does not provide any proxy server, node, subscription, or network access service, and has no partnership, agency, or guarantee relationship with any provider of such services.',
      name: 'disclaimerNoServiceStatement',
      desc: '',
      args: [],
    );
  }

  /// `Restrictions on use`
  String get disclaimerUsageTitle {
    return Intl.message(
      'Restrictions on use',
      name: 'disclaimerUsageTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is intended only for non-commercial uses such as learning, exchange, and technical research. Using it for any commercial purpose is strictly prohibited, including but not limited to paid distribution, bundled sales, use as part of a commercial service, or doing business in the name of the Software. Any commercial activity is unrelated to the Software and its developers.\n\nUsing the Software for anything that violates the laws and regulations of your country or region is strictly prohibited, including but not limited to bypassing lawfully imposed network access restrictions, spreading illegal content, launching network attacks, or infringing the lawful rights of others.`
  String get disclaimerUsageContent {
    return Intl.message(
      'The Software is intended only for non-commercial uses such as learning, exchange, and technical research. Using it for any commercial purpose is strictly prohibited, including but not limited to paid distribution, bundled sales, use as part of a commercial service, or doing business in the name of the Software. Any commercial activity is unrelated to the Software and its developers.\n\nUsing the Software for anything that violates the laws and regulations of your country or region is strictly prohibited, including but not limited to bypassing lawfully imposed network access restrictions, spreading illegal content, launching network attacks, or infringing the lawful rights of others.',
      name: 'disclaimerUsageContent',
      desc: '',
      args: [],
    );
  }

  /// `Your responsibility`
  String get disclaimerResponsibilityTitle {
    return Intl.message(
      'Your responsibility',
      name: 'disclaimerResponsibilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `You are responsible for making sure that using the Software is lawful where you live, and you alone bear the legal responsibility for everything you do with it and its consequences.\n\nThe subscriptions, nodes, and configurations you import are your own choice. Whether their source is lawful, their content is safe, and their service is reliable is a matter between you and their providers.`
  String get disclaimerResponsibilityContent {
    return Intl.message(
      'You are responsible for making sure that using the Software is lawful where you live, and you alone bear the legal responsibility for everything you do with it and its consequences.\n\nThe subscriptions, nodes, and configurations you import are your own choice. Whether their source is lawful, their content is safe, and their service is reliable is a matter between you and their providers.',
      name: 'disclaimerResponsibilityContent',
      desc: '',
      args: [],
    );
  }

  /// `Third-party content`
  String get disclaimerThirdPartyTitle {
    return Intl.message(
      'Third-party content',
      name: 'disclaimerThirdPartyTitle',
      desc: '',
      args: [],
    );
  }

  /// `Subscription links, configuration files, rule sets, scripts, external resources, and external links are all provided by third parties. The developers cannot and do not review or guarantee their legality, accuracy, security, or availability.\n\nAny data leak, financial loss, account ban, or other loss caused by third-party content is to be settled between you and the third party; the developers bear no responsibility for it.`
  String get disclaimerThirdPartyContent {
    return Intl.message(
      'Subscription links, configuration files, rule sets, scripts, external resources, and external links are all provided by third parties. The developers cannot and do not review or guarantee their legality, accuracy, security, or availability.\n\nAny data leak, financial loss, account ban, or other loss caused by third-party content is to be settled between you and the third party; the developers bear no responsibility for it.',
      name: 'disclaimerThirdPartyContent',
      desc: '',
      args: [],
    );
  }

  /// `No warranty`
  String get disclaimerWarrantyTitle {
    return Intl.message(
      'No warranty',
      name: 'disclaimerWarrantyTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is provided "as is" and "as available", without warranty of any kind, express or implied, including but not limited to warranties of merchantability, fitness for a particular purpose, non-infringement, uninterrupted availability, freedom from errors, or freedom from security vulnerabilities.\n\nThe developers do not guarantee that the Software will meet your needs or that it will run without interruption or error.`
  String get disclaimerWarrantyContent {
    return Intl.message(
      'The Software is provided "as is" and "as available", without warranty of any kind, express or implied, including but not limited to warranties of merchantability, fitness for a particular purpose, non-infringement, uninterrupted availability, freedom from errors, or freedom from security vulnerabilities.\n\nThe developers do not guarantee that the Software will meet your needs or that it will run without interruption or error.',
      name: 'disclaimerWarrantyContent',
      desc: '',
      args: [],
    );
  }

  /// `Limitation of liability`
  String get disclaimerLiabilityTitle {
    return Intl.message(
      'Limitation of liability',
      name: 'disclaimerLiabilityTitle',
      desc: '',
      args: [],
    );
  }

  /// `To the maximum extent permitted by applicable law, neither the developers nor any contributor shall be liable for any direct, indirect, incidental, special, punitive, or consequential damages arising from the use of or inability to use the Software, including but not limited to data loss, device damage, network failures, business interruption, lost profits, or any resulting legal dispute, even if advised of the possibility of such damages.`
  String get disclaimerLiabilityContent {
    return Intl.message(
      'To the maximum extent permitted by applicable law, neither the developers nor any contributor shall be liable for any direct, indirect, incidental, special, punitive, or consequential damages arising from the use of or inability to use the Software, including but not limited to data loss, device damage, network failures, business interruption, lost profits, or any resulting legal dispute, even if advised of the possibility of such damages.',
      name: 'disclaimerLiabilityContent',
      desc: '',
      args: [],
    );
  }

  /// `Data collection and privacy`
  String get disclaimerPrivacyTitle {
    return Intl.message(
      'Data collection and privacy',
      name: 'disclaimerPrivacyTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software does not collect or upload your subscription URLs, node details, configuration content, visited websites, connection records, traffic content, or logs. This data stays on your device and the developers have no access to it.\n\nThe Software only reaches the network when you use a feature that needs it, such as fetching the subscription URL you provided when updating a profile, or contacting GitHub when checking for updates.\n\nThe Software includes no analytics or crash reporting service on any platform.`
  String get disclaimerPrivacyContent {
    return Intl.message(
      'The Software does not collect or upload your subscription URLs, node details, configuration content, visited websites, connection records, traffic content, or logs. This data stays on your device and the developers have no access to it.\n\nThe Software only reaches the network when you use a feature that needs it, such as fetching the subscription URL you provided when updating a profile, or contacting GitHub when checking for updates.\n\nThe Software includes no analytics or crash reporting service on any platform.',
      name: 'disclaimerPrivacyContent',
      desc: '',
      args: [],
    );
  }

  /// `Open-source license`
  String get disclaimerLicenseTitle {
    return Intl.message(
      'Open-source license',
      name: 'disclaimerLicenseTitle',
      desc: '',
      args: [],
    );
  }

  /// `The Software is open source under the GPL-3.0 license. You may use, modify, and distribute it freely as long as you comply with that license, which requires derivative works to be released under GPL-3.0 as well and the original copyright notices to be kept.\n\nThird-party components in the Software, including the Clash.Meta core, follow their own licenses. The original authors are not responsible for any issue arising from modified or redistributed versions.`
  String get disclaimerLicenseContent {
    return Intl.message(
      'The Software is open source under the GPL-3.0 license. You may use, modify, and distribute it freely as long as you comply with that license, which requires derivative works to be released under GPL-3.0 as well and the original copyright notices to be kept.\n\nThird-party components in the Software, including the Clash.Meta core, follow their own licenses. The original authors are not responsible for any issue arising from modified or redistributed versions.',
      name: 'disclaimerLicenseContent',
      desc: '',
      args: [],
    );
  }

  /// `Changes to this statement`
  String get disclaimerChangesTitle {
    return Intl.message(
      'Changes to this statement',
      name: 'disclaimerChangesTitle',
      desc: '',
      args: [],
    );
  }

  /// `The developers may revise this statement with any release, and the revision takes effect when that release is published. Continuing to use the Software after updating means you accept the revised statement.`
  String get disclaimerChangesContent {
    return Intl.message(
      'The developers may revise this statement with any release, and the revision takes effect when that release is published. Continuing to use the Software after updating means you accept the revised statement.',
      name: 'disclaimerChangesContent',
      desc: '',
      args: [],
    );
  }

  /// `Acceptance`
  String get disclaimerAcceptTitle {
    return Intl.message(
      'Acceptance',
      name: 'disclaimerAcceptTitle',
      desc: '',
      args: [],
    );
  }

  /// `By installing, copying, or using the Software, you are deemed to have read and agreed to this entire statement. If you disagree with any of its terms, stop using and uninstall the Software immediately.`
  String get disclaimerAcceptContent {
    return Intl.message(
      'By installing, copying, or using the Software, you are deemed to have read and agreed to this entire statement. If you disagree with any of its terms, stop using and uninstall the Software immediately.',
      name: 'disclaimerAcceptContent',
      desc: '',
      args: [],
    );
  }

  /// `Restate the statement`
  String get disclaimerRestateTitle {
    return Intl.message(
      'Restate the statement',
      name: 'disclaimerRestateTitle',
      desc: '',
      args: [],
    );
  }

  /// `To confirm you understand, enter the following statement in full in the field below:`
  String get disclaimerRestateTip {
    return Intl.message(
      'To confirm you understand, enter the following statement in full in the field below:',
      name: 'disclaimerRestateTip',
      desc: '',
      args: [],
    );
  }

  /// `Enter the statement above`
  String get disclaimerRestateHint {
    return Intl.message(
      'Enter the statement above',
      name: 'disclaimerRestateHint',
      desc: '',
      args: [],
    );
  }

  /// `Does not match the statement`
  String get disclaimerRestateMismatch {
    return Intl.message(
      'Does not match the statement',
      name: 'disclaimerRestateMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Confirm the statement`
  String get disclaimerAcknowledgeTitle {
    return Intl.message(
      'Confirm the statement',
      name: 'disclaimerAcknowledgeTitle',
      desc: '',
      args: [],
    );
  }

  /// `To confirm you understand, read the following statement and check the box below:`
  String get disclaimerAcknowledgeTip {
    return Intl.message(
      'To confirm you understand, read the following statement and check the box below:',
      name: 'disclaimerAcknowledgeTip',
      desc: '',
      args: [],
    );
  }

  /// `I have read and understand this statement`
  String get disclaimerAcknowledgeLabel {
    return Intl.message(
      'I have read and understand this statement',
      name: 'disclaimerAcknowledgeLabel',
      desc: '',
      args: [],
    );
  }

  /// `Agree`
  String get agree {
    return Intl.message('Agree', name: 'agree', desc: '', args: []);
  }

  /// `Hotkey management`
  String get hotkeyManagement {
    return Intl.message(
      'Hotkey management',
      name: 'hotkeyManagement',
      desc: '',
      args: [],
    );
  }

  /// `Global hotkeys work even while the window is hidden. Tap an action to record its key combination.`
  String get hotkeyDesc {
    return Intl.message(
      'Global hotkeys work even while the window is hidden. Tap an action to record its key combination.',
      name: 'hotkeyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Not set`
  String get hotkeyNotSet {
    return Intl.message('Not set', name: 'hotkeyNotSet', desc: '', args: []);
  }

  /// `Press a key combination`
  String get pressKeyboard {
    return Intl.message(
      'Press a key combination',
      name: 'pressKeyboard',
      desc: '',
      args: [],
    );
  }

  /// `Include at least one of {modifiers}`
  String hotkeyNeedsModifier(Object modifiers) {
    return Intl.message(
      'Include at least one of $modifiers',
      name: 'hotkeyNeedsModifier',
      desc: '',
      args: [modifiers],
    );
  }

  /// `Already used by “{action}”. Saving moves it here.`
  String hotkeyConflictWith(Object action) {
    return Intl.message(
      'Already used by “$action”. Saving moves it here.',
      name: 'hotkeyConflictWith',
      desc: '',
      args: [action],
    );
  }

  /// `Not registered, it may be taken by another app`
  String get hotkeyUnavailable {
    return Intl.message(
      'Not registered, it may be taken by another app',
      name: 'hotkeyUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Remove`
  String get remove {
    return Intl.message('Remove', name: 'remove', desc: '', args: []);
  }

  /// `No network`
  String get noNetwork {
    return Intl.message('No network', name: 'noNetwork', desc: '', args: []);
  }

  /// `With IPv6 on, the VPN allows IPv6 inbound.`
  String get ipv6InboundDesc {
    return Intl.message(
      'With IPv6 on, the VPN allows IPv6 inbound.',
      name: 'ipv6InboundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Export logs`
  String get exportLogs {
    return Intl.message('Export logs', name: 'exportLogs', desc: '', args: []);
  }

  /// `Export successful`
  String get exportSuccess {
    return Intl.message(
      'Export successful',
      name: 'exportSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Icon style`
  String get iconStyle {
    return Intl.message('Icon style', name: 'iconStyle', desc: '', args: []);
  }

  /// `Filled`
  String get iconStyleFilled {
    return Intl.message('Filled', name: 'iconStyleFilled', desc: '', args: []);
  }

  /// `Plain`
  String get iconStylePlain {
    return Intl.message('Plain', name: 'iconStylePlain', desc: '', args: []);
  }

  /// `Hidden`
  String get iconStyleHidden {
    return Intl.message('Hidden', name: 'iconStyleHidden', desc: '', args: []);
  }

  /// `Filter`
  String get filter {
    return Intl.message('Filter', name: 'filter', desc: '', args: []);
  }

  /// `Hide timed-out proxies`
  String get hideTimeoutProxies {
    return Intl.message(
      'Hide timed-out proxies',
      name: 'hideTimeoutProxies',
      desc: '',
      args: [],
    );
  }

  /// `Stack mode`
  String get stackMode {
    return Intl.message('Stack mode', name: 'stackMode', desc: '', args: []);
  }

  /// `Default. A lightweight userspace stack built into sing-tun; only this stack supports TCP congestion control. Restart the VPN after switching.`
  String get stackMipsDesc {
    return Intl.message(
      'Default. A lightweight userspace stack built into sing-tun; only this stack supports TCP congestion control. Restart the VPN after switching.',
      name: 'stackMipsDesc',
      desc: '',
      args: [],
    );
  }

  /// `The gVisor userspace stack: the most complete and compatible, with a higher memory footprint. Restart the VPN after switching.`
  String get stackGvisorDesc {
    return Intl.message(
      'The gVisor userspace stack: the most complete and compatible, with a higher memory footprint. Restart the VPN after switching.',
      name: 'stackGvisorDesc',
      desc: '',
      args: [],
    );
  }

  /// `TCP is handled by the system kernel stack while UDP is forwarded by the kernel. Restart the VPN after switching.`
  String get stackSystemDesc {
    return Intl.message(
      'TCP is handled by the system kernel stack while UDP is forwarded by the kernel. Restart the VPN after switching.',
      name: 'stackSystemDesc',
      desc: '',
      args: [],
    );
  }

  /// `A hybrid: TCP through the system kernel stack and UDP through gVisor. Restart the VPN after switching.`
  String get stackMixedDesc {
    return Intl.message(
      'A hybrid: TCP through the system kernel stack and UDP through gVisor. Restart the VPN after switching.',
      name: 'stackMixedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Network`
  String get network {
    return Intl.message('Network', name: 'network', desc: '', args: []);
  }

  /// `Bypass domains`
  String get bypassDomain {
    return Intl.message(
      'Bypass domains',
      name: 'bypassDomain',
      desc: '',
      args: [],
    );
  }

  /// `Bypass domains apply only while the system proxy is on.`
  String get bypassDomainDesc {
    return Intl.message(
      'Bypass domains apply only while the system proxy is on.',
      name: 'bypassDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to reset?`
  String get resetTip {
    return Intl.message(
      'Are you sure you want to reset?',
      name: 'resetTip',
      desc: '',
      args: [],
    );
  }

  /// `Icon`
  String get icon {
    return Intl.message('Icon', name: 'icon', desc: '', args: []);
  }

  /// `No data`
  String get noData {
    return Intl.message('No data', name: 'noData', desc: '', args: []);
  }

  /// `Font family`
  String get fontFamily {
    return Intl.message('Font family', name: 'fontFamily', desc: '', args: []);
  }

  /// `Installed fonts`
  String get installedFonts {
    return Intl.message(
      'Installed fonts',
      name: 'installedFonts',
      desc: '',
      args: [],
    );
  }

  /// `Toggle`
  String get toggle {
    return Intl.message('Toggle', name: 'toggle', desc: '', args: []);
  }

  /// `System`
  String get system {
    return Intl.message('System', name: 'system', desc: '', args: []);
  }

  /// `Route addresses`
  String get routeAddress {
    return Intl.message(
      'Route addresses',
      name: 'routeAddress',
      desc: '',
      args: [],
    );
  }

  /// `Outbound interface`
  String get interfaceNameMode {
    return Intl.message(
      'Outbound interface',
      name: 'interfaceNameMode',
      desc: '',
      args: [],
    );
  }

  /// `Clear`
  String get interfaceNameModeClear {
    return Intl.message(
      'Clear',
      name: 'interfaceNameModeClear',
      desc: '',
      args: [],
    );
  }

  /// `Follow config`
  String get interfaceNameModeFollow {
    return Intl.message(
      'Follow config',
      name: 'interfaceNameModeFollow',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get interfaceNameModeCustom {
    return Intl.message(
      'Custom',
      name: 'interfaceNameModeCustom',
      desc: '',
      args: [],
    );
  }

  /// `Interface name`
  String get interfaceName {
    return Intl.message(
      'Interface name',
      name: 'interfaceName',
      desc: '',
      args: [],
    );
  }

  /// `Interface name is the network interface outbound connections use.`
  String get interfaceNameDesc {
    return Intl.message(
      'Interface name is the network interface outbound connections use.',
      name: 'interfaceNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Copy environment variables`
  String get copyEnvVar {
    return Intl.message(
      'Copy environment variables',
      name: 'copyEnvVar',
      desc: '',
      args: [],
    );
  }

  /// `Memory info`
  String get memoryInfo {
    return Intl.message('Memory info', name: 'memoryInfo', desc: '', args: []);
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Release memory`
  String get releaseMemory {
    return Intl.message(
      'Release memory',
      name: 'releaseMemory',
      desc: '',
      args: [],
    );
  }

  /// `Heap in use`
  String get memoryCoreHeapInuse {
    return Intl.message(
      'Heap in use',
      name: 'memoryCoreHeapInuse',
      desc: '',
      args: [],
    );
  }

  /// `Heap idle`
  String get memoryCoreHeapIdle {
    return Intl.message(
      'Heap idle',
      name: 'memoryCoreHeapIdle',
      desc: '',
      args: [],
    );
  }

  /// `Goroutine stacks`
  String get memoryCoreStack {
    return Intl.message(
      'Goroutine stacks',
      name: 'memoryCoreStack',
      desc: '',
      args: [],
    );
  }

  /// `Runtime overhead`
  String get memoryCoreRuntime {
    return Intl.message(
      'Runtime overhead',
      name: 'memoryCoreRuntime',
      desc: '',
      args: [],
    );
  }

  /// `Core is not running`
  String get memoryCoreNotRunning {
    return Intl.message(
      'Core is not running',
      name: 'memoryCoreNotRunning',
      desc: '',
      args: [],
    );
  }

  /// `Core budget`
  String get memoryCoreBudget {
    return Intl.message(
      'Core budget',
      name: 'memoryCoreBudget',
      desc: '',
      args: [],
    );
  }

  /// `Resident memory`
  String get memoryAppResident {
    return Intl.message(
      'Resident memory',
      name: 'memoryAppResident',
      desc: '',
      args: [],
    );
  }

  /// `App & shared`
  String get memoryAppShared {
    return Intl.message(
      'App & shared',
      name: 'memoryAppShared',
      desc: '',
      args: [],
    );
  }

  /// `Estimated from process resident memory; it may differ from what the system reports.`
  String get memoryEstimateDesc {
    return Intl.message(
      'Estimated from process resident memory; it may differ from what the system reports.',
      name: 'memoryEstimateDesc',
      desc: '',
      args: [],
    );
  }

  /// `The Core runs inside the app process. Its share is estimated from runtime stats, and the rest counts as app and shared memory.`
  String get memoryEstimateSharedDesc {
    return Intl.message(
      'The Core runs inside the app process. Its share is estimated from runtime stats, and the rest counts as app and shared memory.',
      name: 'memoryEstimateSharedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Memory released`
  String get memoryReleased {
    return Intl.message(
      'Memory released',
      name: 'memoryReleased',
      desc: '',
      args: [],
    );
  }

  /// `Released {size}`
  String memoryReleasedSize(Object size) {
    return Intl.message(
      'Released $size',
      name: 'memoryReleasedSize',
      desc: '',
      args: [size],
    );
  }

  /// `Failed to release memory`
  String get releaseMemoryFailed {
    return Intl.message(
      'Failed to release memory',
      name: 'releaseMemoryFailed',
      desc: '',
      args: [],
    );
  }

  /// `Cancel`
  String get cancel {
    return Intl.message('Cancel', name: 'cancel', desc: '', args: []);
  }

  /// `The file has been modified. Save the changes?`
  String get fileIsUpdate {
    return Intl.message(
      'The file has been modified. Save the changes?',
      name: 'fileIsUpdate',
      desc: '',
      args: [],
    );
  }

  /// `The profile has been modified. Turn off auto update?`
  String get profileHasUpdate {
    return Intl.message(
      'The profile has been modified. Turn off auto update?',
      name: 'profileHasUpdate',
      desc: '',
      args: [],
    );
  }

  /// `Cache the changes?`
  String get hasCacheChange {
    return Intl.message(
      'Cache the changes?',
      name: 'hasCacheChange',
      desc: '',
      args: [],
    );
  }

  /// `Copied successfully`
  String get copySuccess {
    return Intl.message(
      'Copied successfully',
      name: 'copySuccess',
      desc: '',
      args: [],
    );
  }

  /// `Copy link`
  String get copyLink {
    return Intl.message('Copy link', name: 'copyLink', desc: '', args: []);
  }

  /// `Export file`
  String get exportFile {
    return Intl.message('Export file', name: 'exportFile', desc: '', args: []);
  }

  /// `The cache is corrupted. Clear it?`
  String get cacheCorrupt {
    return Intl.message(
      'The cache is corrupted. Clear it?',
      name: 'cacheCorrupt',
      desc: '',
      args: [],
    );
  }

  /// `Relies on a third-party API; for reference only`
  String get detectionTip {
    return Intl.message(
      'Relies on a third-party API; for reference only',
      name: 'detectionTip',
      desc: '',
      args: [],
    );
  }

  /// `Listen`
  String get listen {
    return Intl.message('Listen', name: 'listen', desc: '', args: []);
  }

  /// `Undo`
  String get undo {
    return Intl.message('Undo', name: 'undo', desc: '', args: []);
  }

  /// `Redo`
  String get redo {
    return Intl.message('Redo', name: 'redo', desc: '', args: []);
  }

  /// `Word wrap`
  String get lineWrap {
    return Intl.message('Word wrap', name: 'lineWrap', desc: '', args: []);
  }

  /// `None`
  String get none {
    return Intl.message('None', name: 'none', desc: '', args: []);
  }

  /// `Advanced configuration`
  String get advancedConfig {
    return Intl.message(
      'Advanced configuration',
      name: 'advancedConfig',
      desc: '',
      args: [],
    );
  }

  /// `Advanced configuration holds DNS, added rules, and scripts.`
  String get advancedConfigDesc {
    return Intl.message(
      'Advanced configuration holds DNS, added rules, and scripts.',
      name: 'advancedConfigDesc',
      desc: '',
      args: [],
    );
  }

  /// `Add rule`
  String get addRule {
    return Intl.message('Add rule', name: 'addRule', desc: '', args: []);
  }

  /// `Content`
  String get content {
    return Intl.message('Content', name: 'content', desc: '', args: []);
  }

  /// `Rule target`
  String get ruleTarget {
    return Intl.message('Rule target', name: 'ruleTarget', desc: '', args: []);
  }

  /// `MATCH-TARGET`
  String get matchTarget {
    return Intl.message(
      'MATCH-TARGET',
      name: 'matchTarget',
      desc: '',
      args: [],
    );
  }

  /// `Follow profile`
  String get followProfile {
    return Intl.message(
      'Follow profile',
      name: 'followProfile',
      desc: '',
      args: [],
    );
  }

  /// `Source IP`
  String get sourceIp {
    return Intl.message('Source IP', name: 'sourceIp', desc: '', args: []);
  }

  /// `Don't resolve IP`
  String get noResolve {
    return Intl.message(
      'Don\'t resolve IP',
      name: 'noResolve',
      desc: '',
      args: [],
    );
  }

  /// `Save the changes?`
  String get saveChanges {
    return Intl.message(
      'Save the changes?',
      name: 'saveChanges',
      desc: '',
      args: [],
    );
  }

  /// `Can't save`
  String get cannotSave {
    return Intl.message('Can\'t save', name: 'cannotSave', desc: '', args: []);
  }

  /// `Bottom bar`
  String get navigationBarStyle {
    return Intl.message(
      'Bottom bar',
      name: 'navigationBarStyle',
      desc: '',
      args: [],
    );
  }

  /// `Dock size`
  String get dockScale {
    return Intl.message('Dock size', name: 'dockScale', desc: '', args: []);
  }

  /// `Hide labels while scrolling`
  String get hideLabelOnScroll {
    return Intl.message(
      'Hide labels while scrolling',
      name: 'hideLabelOnScroll',
      desc: '',
      args: [],
    );
  }

  /// `The dock keeps its icons while the page moves`
  String get hideLabelOnScrollDesc {
    return Intl.message(
      'The dock keeps its icons while the page moves',
      name: 'hideLabelOnScrollDesc',
      desc: '',
      args: [],
    );
  }

  /// `Floating`
  String get floating {
    return Intl.message('Floating', name: 'floating', desc: '', args: []);
  }

  /// `Docked`
  String get docked {
    return Intl.message('Docked', name: 'docked', desc: '', args: []);
  }

  /// `Capsule`
  String get capsule {
    return Intl.message('Capsule', name: 'capsule', desc: '', args: []);
  }

  /// `Slide`
  String get slide {
    return Intl.message('Slide', name: 'slide', desc: '', args: []);
  }

  /// `Fade`
  String get fade {
    return Intl.message('Fade', name: 'fade', desc: '', args: []);
  }

  /// `Pure black`
  String get pureBlack {
    return Intl.message('Pure black', name: 'pureBlack', desc: '', args: []);
  }

  /// `Custom color`
  String get customColor {
    return Intl.message(
      'Custom color',
      name: 'customColor',
      desc: '',
      args: [],
    );
  }

  /// `Color style`
  String get colorStyle {
    return Intl.message('Color style', name: 'colorStyle', desc: '', args: []);
  }

  /// `Grid`
  String get grid {
    return Intl.message('Grid', name: 'grid', desc: '', args: []);
  }

  /// `Spectrum`
  String get spectrum {
    return Intl.message('Spectrum', name: 'spectrum', desc: '', args: []);
  }

  /// `Sliders`
  String get sliders {
    return Intl.message('Sliders', name: 'sliders', desc: '', args: []);
  }

  /// `Hue`
  String get hue {
    return Intl.message('Hue', name: 'hue', desc: '', args: []);
  }

  /// `Saturation`
  String get saturation {
    return Intl.message('Saturation', name: 'saturation', desc: '', args: []);
  }

  /// `Brightness`
  String get brightness {
    return Intl.message('Brightness', name: 'brightness', desc: '', args: []);
  }

  /// `Hex`
  String get hex {
    return Intl.message('Hex', name: 'hex', desc: '', args: []);
  }

  /// `Monochrome`
  String get monochromeScheme {
    return Intl.message(
      'Monochrome',
      name: 'monochromeScheme',
      desc: '',
      args: [],
    );
  }

  /// `Vivid`
  String get vividStyle {
    return Intl.message('Vivid', name: 'vividStyle', desc: '', args: []);
  }

  /// `Tinted`
  String get tintedStyle {
    return Intl.message('Tinted', name: 'tintedStyle', desc: '', args: []);
  }

  /// `Soft`
  String get softStyle {
    return Intl.message('Soft', name: 'softStyle', desc: '', args: []);
  }

  /// `Developer mode`
  String get developerMode {
    return Intl.message(
      'Developer mode',
      name: 'developerMode',
      desc: '',
      args: [],
    );
  }

  /// `Developer mode is enabled.`
  String get developerModeEnableTip {
    return Intl.message(
      'Developer mode is enabled.',
      name: 'developerModeEnableTip',
      desc: '',
      args: [],
    );
  }

  /// `Message test`
  String get messageTest {
    return Intl.message(
      'Message test',
      name: 'messageTest',
      desc: '',
      args: [],
    );
  }

  /// `This is a message.`
  String get messageTestTip {
    return Intl.message(
      'This is a message.',
      name: 'messageTestTip',
      desc: '',
      args: [],
    );
  }

  /// `Crash test`
  String get crashTest {
    return Intl.message('Crash test', name: 'crashTest', desc: '', args: []);
  }

  /// `Crash detected`
  String get crashDetected {
    return Intl.message(
      'Crash detected',
      name: 'crashDetected',
      desc: '',
      args: [],
    );
  }

  /// `The app failed to finish launching twice in a row. To break the loop, the profile {name} has been deselected and automatic setup was skipped. You can select it again at any time.`
  String crashDetectedTip(Object name) {
    return Intl.message(
      'The app failed to finish launching twice in a row. To break the loop, the profile $name has been deselected and automatic setup was skipped. You can select it again at any time.',
      name: 'crashDetectedTip',
      desc: '',
      args: [name],
    );
  }

  /// `Launch did not finish`
  String get launchInterrupted {
    return Intl.message(
      'Launch did not finish',
      name: 'launchInterrupted',
      desc: '',
      args: [],
    );
  }

  /// `The app exited unexpectedly while it was starting up last time. Automatic setup was skipped for this launch; you can start it manually to retry.`
  String get launchInterruptedTip {
    return Intl.message(
      'The app exited unexpectedly while it was starting up last time. Automatic setup was skipped for this launch; you can start it manually to retry.',
      name: 'launchInterruptedTip',
      desc: '',
      args: [],
    );
  }

  /// `Clear data`
  String get clearData {
    return Intl.message('Clear data', name: 'clearData', desc: '', args: []);
  }

  /// `Text scaling`
  String get textScale {
    return Intl.message('Text scaling', name: 'textScale', desc: '', args: []);
  }

  /// `Text in the app will look like this`
  String get textScalePreview {
    return Intl.message(
      'Text in the app will look like this',
      name: 'textScalePreview',
      desc: '',
      args: [],
    );
  }

  /// `Follow system`
  String get followSystem {
    return Intl.message(
      'Follow system',
      name: 'followSystem',
      desc: '',
      args: [],
    );
  }

  /// `Internet`
  String get internet {
    return Intl.message('Internet', name: 'internet', desc: '', args: []);
  }

  /// `System apps`
  String get systemApp {
    return Intl.message('System apps', name: 'systemApp', desc: '', args: []);
  }

  /// `No-network apps`
  String get noNetworkApp {
    return Intl.message(
      'No-network apps',
      name: 'noNetworkApp',
      desc: '',
      args: [],
    );
  }

  /// `Restore strategy`
  String get restoreStrategy {
    return Intl.message(
      'Restore strategy',
      name: 'restoreStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Override`
  String get restoreStrategyOverride {
    return Intl.message(
      'Override',
      name: 'restoreStrategyOverride',
      desc: '',
      args: [],
    );
  }

  /// `Compatible`
  String get restoreStrategyCompatible {
    return Intl.message(
      'Compatible',
      name: 'restoreStrategyCompatible',
      desc: '',
      args: [],
    );
  }

  /// `Logs test`
  String get logsTest {
    return Intl.message('Logs test', name: 'logsTest', desc: '', args: []);
  }

  /// `{label} cannot be empty`
  String emptyTip(Object label) {
    return Intl.message(
      '$label cannot be empty',
      name: 'emptyTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be a URL`
  String urlTip(Object label) {
    return Intl.message(
      '$label must be a URL',
      name: 'urlTip',
      desc: '',
      args: [label],
    );
  }

  /// `Not a subscription link or a proxy share link`
  String get invalidLinkTip {
    return Intl.message(
      'Not a subscription link or a proxy share link',
      name: 'invalidLinkTip',
      desc: '',
      args: [],
    );
  }

  /// `{label} must be a number`
  String numberTip(Object label) {
    return Intl.message(
      '$label must be a number',
      name: 'numberTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be between {min} and {max}`
  String numberRangeTip(Object label, Object min, Object max) {
    return Intl.message(
      '$label must be between $min and $max',
      name: 'numberRangeTip',
      desc: '',
      args: [label, min, max],
    );
  }

  /// `Interval`
  String get interval {
    return Intl.message('Interval', name: 'interval', desc: '', args: []);
  }

  /// `{label} already exists`
  String existsTip(Object label) {
    return Intl.message(
      '$label already exists',
      name: 'existsTip',
      desc: '',
      args: [label],
    );
  }

  /// `{label} must be at most {max} characters`
  String maxLengthTip(Object label, Object max) {
    return Intl.message(
      '$label must be at most $max characters',
      name: 'maxLengthTip',
      desc: '',
      args: [label, max],
    );
  }

  /// `Single add`
  String get singleAdd {
    return Intl.message('Single add', name: 'singleAdd', desc: '', args: []);
  }

  /// `Batch add`
  String get batchAdd {
    return Intl.message('Batch add', name: 'batchAdd', desc: '', args: []);
  }

  /// `One item per line, or separated by commas`
  String get batchListInputTip {
    return Intl.message(
      'One item per line, or separated by commas',
      name: 'batchListInputTip',
      desc: '',
      args: [],
    );
  }

  /// `One entry per line: key, a space, then value`
  String get batchMapInputTip {
    return Intl.message(
      'One entry per line: key, a space, then value',
      name: 'batchMapInputTip',
      desc: '',
      args: [],
    );
  }

  /// `Single import`
  String get singleImport {
    return Intl.message(
      'Single import',
      name: 'singleImport',
      desc: '',
      args: [],
    );
  }

  /// `Batch import`
  String get batchImport {
    return Intl.message(
      'Batch import',
      name: 'batchImport',
      desc: '',
      args: [],
    );
  }

  /// `One URL per line`
  String get batchUrlInputTip {
    return Intl.message(
      'One URL per line',
      name: 'batchUrlInputTip',
      desc: '',
      args: [],
    );
  }

  /// `One link per line`
  String get batchLinkInputTip {
    return Intl.message(
      'One link per line',
      name: 'batchLinkInputTip',
      desc: '',
      args: [],
    );
  }

  /// `{count} to add, {skipped} skipped as existing`
  String batchPreviewTip(Object count, Object skipped) {
    return Intl.message(
      '$count to add, $skipped skipped as existing',
      name: 'batchPreviewTip',
      desc: '',
      args: [count, skipped],
    );
  }

  /// `Line {line}: {message}`
  String lineIssueTip(Object line, Object message) {
    return Intl.message(
      'Line $line: $message',
      name: 'lineIssueTip',
      desc: '',
      args: [line, message],
    );
  }

  /// `{label} must be a single item`
  String singleValueTip(Object label) {
    return Intl.message(
      '$label must be a single item',
      name: 'singleValueTip',
      desc: '',
      args: [label],
    );
  }

  /// `Are you sure you want to delete this {label}?`
  String deleteTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete this $label?',
      name: 'deleteTip',
      desc: '',
      args: [label],
    );
  }

  /// `Are you sure you want to delete the selected {label}?`
  String deleteMultipTip(Object label) {
    return Intl.message(
      'Are you sure you want to delete the selected $label?',
      name: 'deleteMultipTip',
      desc: '',
      args: [label],
    );
  }

  /// `No {label} yet`
  String nullTip(Object label) {
    return Intl.message(
      'No $label yet',
      name: 'nullTip',
      desc: '',
      args: [label],
    );
  }

  /// `Script`
  String get script {
    return Intl.message('Script', name: 'script', desc: '', args: []);
  }

  /// `Color`
  String get color {
    return Intl.message('Color', name: 'color', desc: '', args: []);
  }

  /// `Unnamed`
  String get unnamed {
    return Intl.message('Unnamed', name: 'unnamed', desc: '', args: []);
  }

  /// `Please enter a script name`
  String get pleaseEnterScriptName {
    return Intl.message(
      'Please enter a script name',
      name: 'pleaseEnterScriptName',
      desc: '',
      args: [],
    );
  }

  /// `Mixed port`
  String get mixedPort {
    return Intl.message('Mixed port', name: 'mixedPort', desc: '', args: []);
  }

  /// `SOCKS port`
  String get socksPort {
    return Intl.message('SOCKS port', name: 'socksPort', desc: '', args: []);
  }

  /// `Redir port`
  String get redirPort {
    return Intl.message('Redir port', name: 'redirPort', desc: '', args: []);
  }

  /// `TProxy port`
  String get tproxyPort {
    return Intl.message('TProxy port', name: 'tproxyPort', desc: '', args: []);
  }

  /// `{label} must be between 1024 and 49151`
  String portTip(Object label) {
    return Intl.message(
      '$label must be between 1024 and 49151',
      name: 'portTip',
      desc: '',
      args: [label],
    );
  }

  /// `Please enter a different port`
  String get portConflictTip {
    return Intl.message(
      'Please enter a different port',
      name: 'portConflictTip',
      desc: '',
      args: [],
    );
  }

  /// `Import`
  String get import {
    return Intl.message('Import', name: 'import', desc: '', args: []);
  }

  /// `Import from file`
  String get importFile {
    return Intl.message(
      'Import from file',
      name: 'importFile',
      desc: '',
      args: [],
    );
  }

  /// `Import from URL`
  String get importUrl {
    return Intl.message(
      'Import from URL',
      name: 'importUrl',
      desc: '',
      args: [],
    );
  }

  /// `Start from scratch`
  String get startFromScratch {
    return Intl.message(
      'Start from scratch',
      name: 'startFromScratch',
      desc: '',
      args: [],
    );
  }

  /// `Auto-set system DNS`
  String get autoSetSystemDns {
    return Intl.message(
      'Auto-set system DNS',
      name: 'autoSetSystemDns',
      desc: '',
      args: [],
    );
  }

  /// `{label} details`
  String details(Object label) {
    return Intl.message(
      '$label details',
      name: 'details',
      desc: '',
      args: [label],
    );
  }

  /// `Creation time`
  String get creationTime {
    return Intl.message(
      'Creation time',
      name: 'creationTime',
      desc: '',
      args: [],
    );
  }

  /// `Process`
  String get process {
    return Intl.message('Process', name: 'process', desc: '', args: []);
  }

  /// `Host`
  String get host {
    return Intl.message('Host', name: 'host', desc: '', args: []);
  }

  /// `Destination`
  String get destination {
    return Intl.message('Destination', name: 'destination', desc: '', args: []);
  }

  /// `Destination GeoIP`
  String get destinationGeoIP {
    return Intl.message(
      'Destination GeoIP',
      name: 'destinationGeoIP',
      desc: '',
      args: [],
    );
  }

  /// `Destination IP ASN`
  String get destinationIPASN {
    return Intl.message(
      'Destination IP ASN',
      name: 'destinationIPASN',
      desc: '',
      args: [],
    );
  }

  /// `Special proxy`
  String get specialProxy {
    return Intl.message(
      'Special proxy',
      name: 'specialProxy',
      desc: '',
      args: [],
    );
  }

  /// `Special rules`
  String get specialRules {
    return Intl.message(
      'Special rules',
      name: 'specialRules',
      desc: '',
      args: [],
    );
  }

  /// `Remote destination`
  String get remoteDestination {
    return Intl.message(
      'Remote destination',
      name: 'remoteDestination',
      desc: '',
      args: [],
    );
  }

  /// `Network type`
  String get networkType {
    return Intl.message(
      'Network type',
      name: 'networkType',
      desc: '',
      args: [],
    );
  }

  /// `Proxy chain`
  String get proxyChains {
    return Intl.message('Proxy chain', name: 'proxyChains', desc: '', args: []);
  }

  /// `Log`
  String get log {
    return Intl.message('Log', name: 'log', desc: '', args: []);
  }

  /// `Connection`
  String get connection {
    return Intl.message('Connection', name: 'connection', desc: '', args: []);
  }

  /// `Request`
  String get request {
    return Intl.message('Request', name: 'request', desc: '', args: []);
  }

  /// `Connected`
  String get connected {
    return Intl.message('Connected', name: 'connected', desc: '', args: []);
  }

  /// `Disconnected`
  String get disconnected {
    return Intl.message(
      'Disconnected',
      name: 'disconnected',
      desc: '',
      args: [],
    );
  }

  /// `Connecting…`
  String get connecting {
    return Intl.message('Connecting…', name: 'connecting', desc: '', args: []);
  }

  /// `Are you sure you want to restart the core?`
  String get restartCoreTip {
    return Intl.message(
      'Are you sure you want to restart the core?',
      name: 'restartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to force restart the core?`
  String get forceRestartCoreTip {
    return Intl.message(
      'Are you sure you want to force restart the core?',
      name: 'forceRestartCoreTip',
      desc: '',
      args: [],
    );
  }

  /// `DNS hijacking`
  String get dnsHijacking {
    return Intl.message(
      'DNS hijacking',
      name: 'dnsHijacking',
      desc: '',
      args: [],
    );
  }

  /// `Core status`
  String get coreStatus {
    return Intl.message('Core status', name: 'coreStatus', desc: '', args: []);
  }

  /// `Core version`
  String get coreVersion {
    return Intl.message(
      'Core version',
      name: 'coreVersion',
      desc: '',
      args: [],
    );
  }

  /// `Append system DNS`
  String get appendSystemDns {
    return Intl.message(
      'Append system DNS',
      name: 'appendSystemDns',
      desc: '',
      args: [],
    );
  }

  /// `Edit rule`
  String get editRule {
    return Intl.message('Edit rule', name: 'editRule', desc: '', args: []);
  }

  /// `Extend mode`
  String get extendMode {
    return Intl.message('Extend mode', name: 'extendMode', desc: '', args: []);
  }

  /// `Standard mode: adds rules on top of the profile`
  String get standardModeDesc {
    return Intl.message(
      'Standard mode: adds rules on top of the profile',
      name: 'standardModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Script mode: rewrites the whole profile with an extension script`
  String get scriptModeDesc {
    return Intl.message(
      'Script mode: rewrites the whole profile with an extension script',
      name: 'scriptModeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Added rules`
  String get addedRules {
    return Intl.message('Added rules', name: 'addedRules', desc: '', args: []);
  }

  /// `Control global added rules`
  String get controlGlobalAddedRules {
    return Intl.message(
      'Control global added rules',
      name: 'controlGlobalAddedRules',
      desc: '',
      args: [],
    );
  }

  /// `Quick actions`
  String get quickActions {
    return Intl.message(
      'Quick actions',
      name: 'quickActions',
      desc: '',
      args: [],
    );
  }

  /// `Block QUIC`
  String get rulePresetBlockQuic {
    return Intl.message(
      'Block QUIC',
      name: 'rulePresetBlockQuic',
      desc: '',
      args: [],
    );
  }

  /// `Block STUN`
  String get rulePresetBlockStun {
    return Intl.message(
      'Block STUN',
      name: 'rulePresetBlockStun',
      desc: '',
      args: [],
    );
  }

  /// `Block DNS over TLS`
  String get rulePresetBlockDot {
    return Intl.message(
      'Block DNS over TLS',
      name: 'rulePresetBlockDot',
      desc: '',
      args: [],
    );
  }

  /// `Block proxy loopback`
  String get rulePresetBlockLoopback {
    return Intl.message(
      'Block proxy loopback',
      name: 'rulePresetBlockLoopback',
      desc: '',
      args: [],
    );
  }

  /// `Apple and Microsoft direct`
  String get rulePresetSystemServicesDirect {
    return Intl.message(
      'Apple and Microsoft direct',
      name: 'rulePresetSystemServicesDirect',
      desc: '',
      args: [],
    );
  }

  /// `BitTorrent direct`
  String get rulePresetBittorrentDirect {
    return Intl.message(
      'BitTorrent direct',
      name: 'rulePresetBittorrentDirect',
      desc: '',
      args: [],
    );
  }

  /// `LAN direct`
  String get rulePresetLanDirect {
    return Intl.message(
      'LAN direct',
      name: 'rulePresetLanDirect',
      desc: '',
      args: [],
    );
  }

  /// `Extend script`
  String get extendScript {
    return Intl.message(
      'Extend script',
      name: 'extendScript',
      desc: '',
      args: [],
    );
  }

  /// `Go to script configuration`
  String get goToConfigureScript {
    return Intl.message(
      'Go to script configuration',
      name: 'goToConfigureScript',
      desc: '',
      args: [],
    );
  }

  /// `Go to added rules configuration`
  String get goToConfigureAddedRules {
    return Intl.message(
      'Go to added rules configuration',
      name: 'goToConfigureAddedRules',
      desc: '',
      args: [],
    );
  }

  /// `Edit global rules`
  String get editGlobalRules {
    return Intl.message(
      'Edit global rules',
      name: 'editGlobalRules',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to force crash the core?`
  String get confirmForceCrashCore {
    return Intl.message(
      'Are you sure you want to force crash the core?',
      name: 'confirmForceCrashCore',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to clear all data?`
  String get confirmClearAllData {
    return Intl.message(
      'Are you sure you want to clear all data?',
      name: 'confirmClearAllData',
      desc: '',
      args: [],
    );
  }

  /// `Loading…`
  String get loading {
    return Intl.message('Loading…', name: 'loading', desc: '', args: []);
  }

  /// `{count, plural, =1{1 year ago} other{{count} years ago}}`
  String yearsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 year ago',
      other: '$count years ago',
      name: 'yearsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 month ago} other{{count} months ago}}`
  String monthsAgo(num count) {
    return Intl.plural(
      count,
      one: '1 month ago',
      other: '$count months ago',
      name: 'monthsAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 day ago} other{{count} days ago}}`
  String daysAgo(num count) {
    return Intl.plural(
      count,
      one: '1 day ago',
      other: '$count days ago',
      name: 'daysAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 hour ago} other{{count} hours ago}}`
  String hoursAgo(num count) {
    return Intl.plural(
      count,
      one: '1 hour ago',
      other: '$count hours ago',
      name: 'hoursAgo',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 minute ago} other{{count} minutes ago}}`
  String minutesAgo(num count) {
    return Intl.plural(
      count,
      one: '1 minute ago',
      other: '$count minutes ago',
      name: 'minutesAgo',
      desc: '',
      args: [count],
    );
  }

  /// `Just now`
  String get justNow {
    return Intl.message('Just now', name: 'justNow', desc: '', args: []);
  }

  /// `{count, plural, other{{count}y ago}}`
  String yearsAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}y ago',
      name: 'yearsAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}mo ago}}`
  String monthsAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}mo ago',
      name: 'monthsAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}d ago}}`
  String daysAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}d ago',
      name: 'daysAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}h ago}}`
  String hoursAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}h ago',
      name: 'hoursAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, other{{count}m ago}}`
  String minutesAgoShort(num count) {
    return Intl.plural(
      count,
      other: '${count}m ago',
      name: 'minutesAgoShort',
      desc: '',
      args: [count],
    );
  }

  /// `Don't remind me again`
  String get noLongerRemind {
    return Intl.message(
      'Don\'t remind me again',
      name: 'noLongerRemind',
      desc: '',
      args: [],
    );
  }

  /// `Turn on`
  String get turnOn {
    return Intl.message('Turn on', name: 'turnOn', desc: '', args: []);
  }

  /// `Turn off`
  String get turnOff {
    return Intl.message('Turn off', name: 'turnOff', desc: '', args: []);
  }

  /// `VPN-related configuration change detected`
  String get vpnConfigChangeDetected {
    return Intl.message(
      'VPN-related configuration change detected',
      name: 'vpnConfigChangeDetected',
      desc: '',
      args: [],
    );
  }

  /// `Restart`
  String get restart {
    return Intl.message('Restart', name: 'restart', desc: '', args: []);
  }

  /// `Speed statistics`
  String get speedStatistics {
    return Intl.message(
      'Speed statistics',
      name: 'speedStatistics',
      desc: '',
      args: [],
    );
  }

  /// `This page has changes. Are you sure you want to reset?`
  String get resetPageChangesTip {
    return Intl.message(
      'This page has changes. Are you sure you want to reset?',
      name: 'resetPageChangesTip',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get customProfile {
    return Intl.message('Custom', name: 'customProfile', desc: '', args: []);
  }

  /// `Assemble proxy groups and rules from app proxies and other profiles`
  String get customProfileDesc {
    return Intl.message(
      'Assemble proxy groups and rules from app proxies and other profiles',
      name: 'customProfileDesc',
      desc: '',
      args: [],
    );
  }

  /// `Custom profile resources`
  String get customProfileResources {
    return Intl.message(
      'Custom profile resources',
      name: 'customProfileResources',
      desc: '',
      args: [],
    );
  }

  /// `Custom profile resources are the proxies, rule providers, filters, and icon sets you add yourself for custom profiles to use.`
  String get customProfileResourcesDesc {
    return Intl.message(
      'Custom profile resources are the proxies, rule providers, filters, and icon sets you add yourself for custom profiles to use.',
      name: 'customProfileResourcesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Unknown network error`
  String get unknownNetworkError {
    return Intl.message(
      'Unknown network error',
      name: 'unknownNetworkError',
      desc: '',
      args: [],
    );
  }

  /// `This backup comes from a newer version of the app. Update the app before restoring it`
  String get backupFromNewerVersion {
    return Intl.message(
      'This backup comes from a newer version of the app. Update the app before restoring it',
      name: 'backupFromNewerVersion',
      desc: '',
      args: [],
    );
  }

  /// `The request timed out. Check your network or proxy, then try again`
  String get networkTimeoutError {
    return Intl.message(
      'The request timed out. Check your network or proxy, then try again',
      name: 'networkTimeoutError',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't resolve the server address. Check that the URL is correct and DNS is working`
  String get networkHostLookupError {
    return Intl.message(
      'Couldn\'t resolve the server address. Check that the URL is correct and DNS is working',
      name: 'networkHostLookupError',
      desc: '',
      args: [],
    );
  }

  /// `Monochrome icon`
  String get monochromeIcon {
    return Intl.message(
      'Monochrome icon',
      name: 'monochromeIcon',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't connect to the server. Check your network connection or proxy settings`
  String get networkConnectionError {
    return Intl.message(
      'Couldn\'t connect to the server. Check your network connection or proxy settings',
      name: 'networkConnectionError',
      desc: '',
      args: [],
    );
  }

  /// `Secure connection failed. The server's certificate may be invalid, or the connection is being intercepted`
  String get networkTlsError {
    return Intl.message(
      'Secure connection failed. The server\'s certificate may be invalid, or the connection is being intercepted',
      name: 'networkTlsError',
      desc: '',
      args: [],
    );
  }

  /// `The request was cancelled`
  String get networkCancelledError {
    return Intl.message(
      'The request was cancelled',
      name: 'networkCancelledError',
      desc: '',
      args: [],
    );
  }

  /// `The server denied access (HTTP {code}). The link may have expired, or the credentials are wrong`
  String networkAccessDeniedError(Object code) {
    return Intl.message(
      'The server denied access (HTTP $code). The link may have expired, or the credentials are wrong',
      name: 'networkAccessDeniedError',
      desc: '',
      args: [code],
    );
  }

  /// `Nothing was found at this address (HTTP {code}). Check that the URL is correct`
  String networkNotFoundError(Object code) {
    return Intl.message(
      'Nothing was found at this address (HTTP $code). Check that the URL is correct',
      name: 'networkNotFoundError',
      desc: '',
      args: [code],
    );
  }

  /// `Too many requests (HTTP 429). Wait a moment and try again`
  String get networkRateLimitedError {
    return Intl.message(
      'Too many requests (HTTP 429). Wait a moment and try again',
      name: 'networkRateLimitedError',
      desc: '',
      args: [],
    );
  }

  /// `The server ran into a problem (HTTP {code}). Try again later`
  String networkServerError(Object code) {
    return Intl.message(
      'The server ran into a problem (HTTP $code). Try again later',
      name: 'networkServerError',
      desc: '',
      args: [code],
    );
  }

  /// `The server rejected the request (HTTP {code})`
  String networkBadResponseError(Object code) {
    return Intl.message(
      'The server rejected the request (HTTP $code)',
      name: 'networkBadResponseError',
      desc: '',
      args: [code],
    );
  }

  /// `Network request failed: {detail}`
  String networkRequestFailed(Object detail) {
    return Intl.message(
      'Network request failed: $detail',
      name: 'networkRequestFailed',
      desc: '',
      args: [detail],
    );
  }

  /// `Invalid backup file`
  String get invalidBackupFile {
    return Intl.message(
      'Invalid backup file',
      name: 'invalidBackupFile',
      desc: '',
      args: [],
    );
  }

  /// `Prune cache`
  String get pruneCache {
    return Intl.message('Prune cache', name: 'pruneCache', desc: '', args: []);
  }

  /// `Backup and restore`
  String get backupAndRestore {
    return Intl.message(
      'Backup and restore',
      name: 'backupAndRestore',
      desc: '',
      args: [],
    );
  }

  /// `Restore`
  String get restore {
    return Intl.message('Restore', name: 'restore', desc: '', args: []);
  }

  /// `Restore successful`
  String get restoreSuccess {
    return Intl.message(
      'Restore successful',
      name: 'restoreSuccess',
      desc: '',
      args: [],
    );
  }

  /// `Restore profiles only`
  String get restoreOnlyConfig {
    return Intl.message(
      'Restore profiles only',
      name: 'restoreOnlyConfig',
      desc: '',
      args: [],
    );
  }

  /// `Restore all data`
  String get restoreAllData {
    return Intl.message(
      'Restore all data',
      name: 'restoreAllData',
      desc: '',
      args: [],
    );
  }

  /// `Add profile`
  String get addProfile {
    return Intl.message('Add profile', name: 'addProfile', desc: '', args: []);
  }

  /// `Delay test`
  String get delayTest {
    return Intl.message('Delay test', name: 'delayTest', desc: '', args: []);
  }

  /// `Proxy group is empty`
  String get proxyGroupEmpty {
    return Intl.message(
      'Proxy group is empty',
      name: 'proxyGroupEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Are you sure you want to exit the current window?`
  String get confirmExitWindow {
    return Intl.message(
      'Are you sure you want to exit the current window?',
      name: 'confirmExitWindow',
      desc: '',
      args: [],
    );
  }

  /// `Optional`
  String get optional {
    return Intl.message('Optional', name: 'optional', desc: '', args: []);
  }

  /// `Max failures`
  String get maxFailedTimes {
    return Intl.message(
      'Max failures',
      name: 'maxFailedTimes',
      desc: '',
      args: [],
    );
  }

  /// `Test interval`
  String get testInterval {
    return Intl.message(
      'Test interval',
      name: 'testInterval',
      desc: '',
      args: [],
    );
  }

  /// `Exclude filter`
  String get excludeFilter {
    return Intl.message(
      'Exclude filter',
      name: 'excludeFilter',
      desc: '',
      args: [],
    );
  }

  /// `Expected status`
  String get expectedStatus {
    return Intl.message(
      'Expected status',
      name: 'expectedStatus',
      desc: '',
      args: [],
    );
  }

  /// `Strategy`
  String get strategy {
    return Intl.message('Strategy', name: 'strategy', desc: '', args: []);
  }

  /// `Tolerance`
  String get tolerance {
    return Intl.message('Tolerance', name: 'tolerance', desc: '', args: []);
  }

  /// `Enter the proxy group name`
  String get inputProxyGroupName {
    return Intl.message(
      'Enter the proxy group name',
      name: 'inputProxyGroupName',
      desc: '',
      args: [],
    );
  }

  /// `Helper service unavailable; TUN mode cannot be enabled. Reinstall Skyward to restore it.`
  String get helperCorruptTip {
    return Intl.message(
      'Helper service unavailable; TUN mode cannot be enabled. Reinstall Skyward to restore it.',
      name: 'helperCorruptTip',
      desc: '',
      args: [],
    );
  }

  /// `TUN could not be authorized, so it was turned off.`
  String get tunAuthorizationFailed {
    return Intl.message(
      'TUN could not be authorized, so it was turned off.',
      name: 'tunAuthorizationFailed',
      desc: '',
      args: [],
    );
  }

  /// `Enter your password for sudo`
  String get sudoPasswordTitle {
    return Intl.message(
      'Enter your password for sudo',
      name: 'sudoPasswordTitle',
      desc: '',
      args: [],
    );
  }

  /// `Windows refused to run SkywardCore.exe (error {code}). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow Skyward in that policy or turn it off, then try again.`
  String coreBlockedByPolicyTip(Object code) {
    return Intl.message(
      'Windows refused to run SkywardCore.exe (error $code). An app control policy such as Smart App Control or AppLocker blocks unsigned programs; allow Skyward in that policy or turn it off, then try again.',
      name: 'coreBlockedByPolicyTip',
      desc: '',
      args: [code],
    );
  }

  /// `Windows Smart App Control blocked SkywardCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start Skyward again. Smart App Control cannot be turned back on without reinstalling Windows.`
  String get coreBlockedBySmartAppControlTip {
    return Intl.message(
      'Windows Smart App Control blocked SkywardCore.exe because it is not signed. Open Windows Security → App & browser control → Smart App Control settings, choose Off, then start Skyward again. Smart App Control cannot be turned back on without reinstalling Windows.',
      name: 'coreBlockedBySmartAppControlTip',
      desc: '',
      args: [],
    );
  }

  /// `Hide from list`
  String get hideFromList {
    return Intl.message(
      'Hide from list',
      name: 'hideFromList',
      desc: '',
      args: [],
    );
  }

  /// `Test when used`
  String get testWhenUsed {
    return Intl.message(
      'Test when used',
      name: 'testWhenUsed',
      desc: '',
      args: [],
    );
  }

  /// `Disable UDP`
  String get disableUDP {
    return Intl.message('Disable UDP', name: 'disableUDP', desc: '', args: []);
  }

  /// `Are you sure you want to delete this proxy group?`
  String get confirmDeleteProxyGroup {
    return Intl.message(
      'Are you sure you want to delete this proxy group?',
      name: 'confirmDeleteProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Rule is empty`
  String get ruleEmpty {
    return Intl.message('Rule is empty', name: 'ruleEmpty', desc: '', args: []);
  }

  /// `Enter the rule content`
  String get inputRuleContent {
    return Intl.message(
      'Enter the rule content',
      name: 'inputRuleContent',
      desc: '',
      args: [],
    );
  }

  /// `Rule set`
  String get ruleSet {
    return Intl.message('Rule set', name: 'ruleSet', desc: '', args: []);
  }

  /// `Please select a rule set`
  String get selectRuleSet {
    return Intl.message(
      'Please select a rule set',
      name: 'selectRuleSet',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy`
  String get splitStrategy {
    return Intl.message(
      'Split strategy',
      name: 'splitStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Please select a split strategy`
  String get selectSplitStrategy {
    return Intl.message(
      'Please select a split strategy',
      name: 'selectSplitStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Don't resolve hostname`
  String get noResolveHostname {
    return Intl.message(
      'Don\'t resolve hostname',
      name: 'noResolveHostname',
      desc: '',
      args: [],
    );
  }

  /// `Match source IP`
  String get matchSourceIp {
    return Intl.message(
      'Match source IP',
      name: 'matchSourceIp',
      desc: '',
      args: [],
    );
  }

  /// `Basic info`
  String get basicInfo {
    return Intl.message('Basic info', name: 'basicInfo', desc: '', args: []);
  }

  /// `Additional parameters`
  String get additionalParameters {
    return Intl.message(
      'Additional parameters',
      name: 'additionalParameters',
      desc: '',
      args: [],
    );
  }

  /// `Proxy type`
  String get proxyType {
    return Intl.message('Proxy type', name: 'proxyType', desc: '', args: []);
  }

  /// `Basic strategies`
  String get basicStrategy {
    return Intl.message(
      'Basic strategies',
      name: 'basicStrategy',
      desc: '',
      args: [],
    );
  }

  /// `Edit proxy`
  String get editProxy {
    return Intl.message('Edit proxy', name: 'editProxy', desc: '', args: []);
  }

  /// `Add nodes`
  String get addNodes {
    return Intl.message('Add nodes', name: 'addNodes', desc: '', args: []);
  }

  /// `Add proxy group`
  String get addProxyGroup {
    return Intl.message(
      'Add proxy group',
      name: 'addProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Edit proxy group`
  String get editProxyGroup {
    return Intl.message(
      'Edit proxy group',
      name: 'editProxyGroup',
      desc: '',
      args: [],
    );
  }

  /// `Icon URL`
  String get iconUrl {
    return Intl.message('Icon URL', name: 'iconUrl', desc: '', args: []);
  }

  /// `Icon records`
  String get iconRecords {
    return Intl.message(
      'Icon records',
      name: 'iconRecords',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get custom {
    return Intl.message('Custom', name: 'custom', desc: '', args: []);
  }

  /// `Match the full domain`
  String get ruleActionDomainDesc {
    return Intl.message(
      'Match the full domain',
      name: 'ruleActionDomainDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain suffix`
  String get ruleActionDomainSuffixDesc {
    return Intl.message(
      'Match a domain suffix',
      name: 'ruleActionDomainSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain keyword`
  String get ruleActionDomainKeywordDesc {
    return Intl.message(
      'Match a domain keyword',
      name: 'ruleActionDomainKeywordDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a domain regex`
  String get ruleActionDomainRegexDesc {
    return Intl.message(
      'Match a domain regex',
      name: 'ruleActionDomainRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Wildcard match; only * and ? are supported`
  String get ruleActionDomainWildcardDesc {
    return Intl.message(
      'Wildcard match; only * and ? are supported',
      name: 'ruleActionDomainWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match domains in Geosite`
  String get ruleActionGeositeDesc {
    return Intl.message(
      'Match domains in Geosite',
      name: 'ruleActionGeositeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range`
  String get ruleActionIpCidrDesc {
    return Intl.message(
      'Match an IP address range',
      name: 'ruleActionIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP address range; IP-CIDR6 is just an alias`
  String get ruleActionIpCidr6Desc {
    return Intl.message(
      'Match an IP address range; IP-CIDR6 is just an alias',
      name: 'ruleActionIpCidr6Desc',
      desc: '',
      args: [],
    );
  }

  /// `Match an IP suffix range`
  String get ruleActionIpSuffixDesc {
    return Intl.message(
      'Match an IP suffix range',
      name: 'ruleActionIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's ASN`
  String get ruleActionIpAsnDesc {
    return Intl.message(
      'Match the IP\'s ASN',
      name: 'ruleActionIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the IP's country code`
  String get ruleActionGeoipDesc {
    return Intl.message(
      'Match the IP\'s country code',
      name: 'ruleActionGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's country code`
  String get ruleActionSrcGeoipDesc {
    return Intl.message(
      'Match the source IP\'s country code',
      name: 'ruleActionSrcGeoipDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source IP's ASN`
  String get ruleActionSrcIpAsnDesc {
    return Intl.message(
      'Match the source IP\'s ASN',
      name: 'ruleActionSrcIpAsnDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP address range`
  String get ruleActionSrcIpCidrDesc {
    return Intl.message(
      'Match a source IP address range',
      name: 'ruleActionSrcIpCidrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match a source IP suffix range`
  String get ruleActionSrcIpSuffixDesc {
    return Intl.message(
      'Match a source IP suffix range',
      name: 'ruleActionSrcIpSuffixDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the destination port range`
  String get ruleActionDstPortDesc {
    return Intl.message(
      'Match the destination port range',
      name: 'ruleActionDstPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the source port range`
  String get ruleActionSrcPortDesc {
    return Intl.message(
      'Match the source port range',
      name: 'ruleActionSrcPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound port`
  String get ruleActionInPortDesc {
    return Intl.message(
      'Match the inbound port',
      name: 'ruleActionInPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound type`
  String get ruleActionInTypeDesc {
    return Intl.message(
      'Match the inbound type',
      name: 'ruleActionInTypeDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound username; separate multiple usernames with /`
  String get ruleActionInUserDesc {
    return Intl.message(
      'Match the inbound username; separate multiple usernames with /',
      name: 'ruleActionInUserDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the inbound name`
  String get ruleActionInNameDesc {
    return Intl.message(
      'Match the inbound name',
      name: 'ruleActionInNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the rematch name; separate multiple names with /`
  String get ruleActionRematchNameDesc {
    return Intl.message(
      'Match the rematch name; separate multiple names with /',
      name: 'ruleActionRematchNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by the full process path`
  String get ruleActionProcessPathDesc {
    return Intl.message(
      'Match by the full process path',
      name: 'ruleActionProcessPathDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path regex`
  String get ruleActionProcessPathRegexDesc {
    return Intl.message(
      'Match by process path regex',
      name: 'ruleActionProcessPathRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process path wildcard; only * and ? are supported`
  String get ruleActionProcessPathWildcardDesc {
    return Intl.message(
      'Match by process path wildcard; only * and ? are supported',
      name: 'ruleActionProcessPathWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name; matches the package name on Android`
  String get ruleActionProcessNameDesc {
    return Intl.message(
      'Match by process name; matches the package name on Android',
      name: 'ruleActionProcessNameDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name regex; matches the package name on Android`
  String get ruleActionProcessNameRegexDesc {
    return Intl.message(
      'Match by process name regex; matches the package name on Android',
      name: 'ruleActionProcessNameRegexDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match by process name wildcard; only * and ? are supported`
  String get ruleActionProcessNameWildcardDesc {
    return Intl.message(
      'Match by process name wildcard; only * and ? are supported',
      name: 'ruleActionProcessNameWildcardDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the Linux user ID`
  String get ruleActionUidDesc {
    return Intl.message(
      'Match the Linux user ID',
      name: 'ruleActionUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match TCP or UDP`
  String get ruleActionNetworkDesc {
    return Intl.message(
      'Match TCP or UDP',
      name: 'ruleActionNetworkDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match the DSCP mark (tproxy UDP inbound only)`
  String get ruleActionDscpDesc {
    return Intl.message(
      'Match the DSCP mark (tproxy UDP inbound only)',
      name: 'ruleActionDscpDesc',
      desc: '',
      args: [],
    );
  }

  /// `Reference a rule set; requires rule-providers`
  String get ruleActionRuleSetDesc {
    return Intl.message(
      'Reference a rule set; requires rule-providers',
      name: 'ruleActionRuleSetDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule AND`
  String get ruleActionAndDesc {
    return Intl.message(
      'Logical rule AND',
      name: 'ruleActionAndDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule OR`
  String get ruleActionOrDesc {
    return Intl.message(
      'Logical rule OR',
      name: 'ruleActionOrDesc',
      desc: '',
      args: [],
    );
  }

  /// `Logical rule NOT`
  String get ruleActionNotDesc {
    return Intl.message(
      'Logical rule NOT',
      name: 'ruleActionNotDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match into a sub-rule; mind the parentheses`
  String get ruleActionSubRuleDesc {
    return Intl.message(
      'Match into a sub-rule; mind the parentheses',
      name: 'ruleActionSubRuleDesc',
      desc: '',
      args: [],
    );
  }

  /// `Match all requests, no conditions needed`
  String get ruleActionMatchDesc {
    return Intl.message(
      'Match all requests, no conditions needed',
      name: 'ruleActionMatchDesc',
      desc: '',
      args: [],
    );
  }

  /// `Content cannot be empty`
  String get contentNotEmpty {
    return Intl.message(
      'Content cannot be empty',
      name: 'contentNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Split strategy cannot be empty`
  String get splitStrategyNotEmpty {
    return Intl.message(
      'Split strategy cannot be empty',
      name: 'splitStrategyNotEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Timeout`
  String get timeout {
    return Intl.message('Timeout', name: 'timeout', desc: '', args: []);
  }

  /// `Failed`
  String get delayFailed {
    return Intl.message('Failed', name: 'delayFailed', desc: '', args: []);
  }

  /// `{subRule} is an invalid SUB_RULE`
  String invalidSubRule(Object subRule) {
    return Intl.message(
      '$subRule is an invalid SUB_RULE',
      name: 'invalidSubRule',
      desc: '',
      args: [subRule],
    );
  }

  /// `{target} is an invalid policy`
  String invalidPolicy(Object target) {
    return Intl.message(
      '$target is an invalid policy',
      name: 'invalidPolicy',
      desc: '',
      args: [target],
    );
  }

  /// `{providerName} is an invalid proxy provider`
  String invalidProxyProvider(Object providerName) {
    return Intl.message(
      '$providerName is an invalid proxy provider',
      name: 'invalidProxyProvider',
      desc: '',
      args: [providerName],
    );
  }

  /// `{ruleSet} is an invalid rule set`
  String invalidRuleSet(Object ruleSet) {
    return Intl.message(
      '$ruleSet is an invalid rule set',
      name: 'invalidRuleSet',
      desc: '',
      args: [ruleSet],
    );
  }

  /// `Only tcp or udp is supported`
  String get invalidNetworkContent {
    return Intl.message(
      'Only tcp or udp is supported',
      name: 'invalidNetworkContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter numbers or ranges such as 80 or 8000-9000, separated by /`
  String get invalidRangeContent {
    return Intl.message(
      'Enter numbers or ranges such as 80 or 8000-9000, separated by /',
      name: 'invalidRangeContent',
      desc: '',
      args: [],
    );
  }

  /// `A DSCP mark cannot exceed 63`
  String get invalidDscpContent {
    return Intl.message(
      'A DSCP mark cannot exceed 63',
      name: 'invalidDscpContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter an IP range in CIDR form such as 192.168.0.0/16`
  String get invalidCidrContent {
    return Intl.message(
      'Enter an IP range in CIDR form such as 192.168.0.0/16',
      name: 'invalidCidrContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter a port or a range such as 443 or 8000-9000`
  String get invalidPortRangeContent {
    return Intl.message(
      'Enter a port or a range such as 443 or 8000-9000',
      name: 'invalidPortRangeContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter a domain or an IP address`
  String get invalidHostContent {
    return Intl.message(
      'Enter a domain or an IP address',
      name: 'invalidHostContent',
      desc: '',
      args: [],
    );
  }

  /// `Enter an address and port such as 0.0.0.0:1053`
  String get invalidListenContent {
    return Intl.message(
      'Enter an address and port such as 0.0.0.0:1053',
      name: 'invalidListenContent',
      desc: '',
      args: [],
    );
  }

  /// `{proxyName} is an invalid proxy`
  String invalidProxy(Object proxyName) {
    return Intl.message(
      '$proxyName is an invalid proxy',
      name: 'invalidProxy',
      desc: '',
      args: [proxyName],
    );
  }

  /// `Location permission required`
  String get locationPermissionRequired {
    return Intl.message(
      'Location permission required',
      name: 'locationPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check {appName} in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.`
  String locationPermissionGuide(Object appName) {
    return Intl.message(
      '1. Open System Settings > Privacy & Security\n2. Choose Location Services\n3. Find and check $appName in the list\n\nWhen you are done, return to the app to continue. Thank you for your cooperation.',
      name: 'locationPermissionGuide',
      desc: '',
      args: [appName],
    );
  }

  /// `Prerequisites`
  String get prerequisites {
    return Intl.message(
      'Prerequisites',
      name: 'prerequisites',
      desc: '',
      args: [],
    );
  }

  /// `Ignore battery optimization`
  String get ignoreBatteryOptimization {
    return Intl.message(
      'Ignore battery optimization',
      name: 'ignoreBatteryOptimization',
      desc: '',
      args: [],
    );
  }

  /// `Ignore battery optimization keeps the app running in the background.`
  String get batteryOptimizationDesc {
    return Intl.message(
      'Ignore battery optimization keeps the app running in the background.',
      name: 'batteryOptimizationDesc',
      desc: '',
      args: [],
    );
  }

  /// `Location permission`
  String get locationPermission {
    return Intl.message(
      'Location permission',
      name: 'locationPermission',
      desc: '',
      args: [],
    );
  }

  /// `The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.`
  String get locationPermissionDesc {
    return Intl.message(
      'The system requires location permission to read the Wi-Fi name. On Android choose "Allow all the time", otherwise the Wi-Fi name cannot be read while the app is in the background.',
      name: 'locationPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Exclude SSIDs`
  String get excludeSsids {
    return Intl.message(
      'Exclude SSIDs',
      name: 'excludeSsids',
      desc: '',
      args: [],
    );
  }

  /// `When connected to Wi-Fi with an excluded SSID, the app's running state switches automatically.`
  String get excludeSsidsDesc {
    return Intl.message(
      'When connected to Wi-Fi with an excluded SSID, the app\'s running state switches automatically.',
      name: 'excludeSsidsDesc',
      desc: '',
      args: [],
    );
  }

  /// `SSIDs are empty`
  String get ssidsEmpty {
    return Intl.message(
      'SSIDs are empty',
      name: 'ssidsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `On demand`
  String get onDemand {
    return Intl.message('On demand', name: 'onDemand', desc: '', args: []);
  }

  /// `On demand pauses the proxy on excluded Wi-Fi.`
  String get onDemandDesc {
    return Intl.message(
      'On demand pauses the proxy on excluded Wi-Fi.',
      name: 'onDemandDesc',
      desc: '',
      args: [],
    );
  }

  /// `Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.`
  String get locationPermissionDeniedMessage {
    return Intl.message(
      'Location permission was denied, so the current Wi-Fi name cannot be read. Please enable location permission manually in system settings.',
      name: 'locationPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Add SSID`
  String get addSsid {
    return Intl.message('Add SSID', name: 'addSsid', desc: '', args: []);
  }

  /// `Edit SSID`
  String get editSsid {
    return Intl.message('Edit SSID', name: 'editSsid', desc: '', args: []);
  }

  /// `Authorized`
  String get authorized {
    return Intl.message('Authorized', name: 'authorized', desc: '', args: []);
  }

  /// `Tap to authorize`
  String get tapToAuthorize {
    return Intl.message(
      'Tap to authorize',
      name: 'tapToAuthorize',
      desc: '',
      args: [],
    );
  }

  /// `Suspended…`
  String get suspended {
    return Intl.message('Suspended…', name: 'suspended', desc: '', args: []);
  }

  /// `Auto-update interval`
  String get resourceUpdateInterval {
    return Intl.message(
      'Auto-update interval',
      name: 'resourceUpdateInterval',
      desc: '',
      args: [],
    );
  }

  /// `The auto-update interval must be greater than 0`
  String get resourceUpdateIntervalTip {
    return Intl.message(
      'The auto-update interval must be greater than 0',
      name: 'resourceUpdateIntervalTip',
      desc: '',
      args: [],
    );
  }

  /// `hours`
  String get hours {
    return Intl.message('hours', name: 'hours', desc: '', args: []);
  }

  /// `minutes`
  String get minutes {
    return Intl.message('minutes', name: 'minutes', desc: '', args: []);
  }

  /// `Geo`
  String get geoResources {
    return Intl.message('Geo', name: 'geoResources', desc: '', args: []);
  }

  /// `{name} is already up to date`
  String geoSkipped(Object name) {
    return Intl.message(
      '$name is already up to date',
      name: 'geoSkipped',
      desc: '',
      args: [name],
    );
  }

  /// `{name} updated`
  String geoUpdated(Object name) {
    return Intl.message(
      '$name updated',
      name: 'geoUpdated',
      desc: '',
      args: [name],
    );
  }

  /// `{count, plural, =1{1 second} other{{count} seconds}}`
  String secondsCount(num count) {
    return Intl.plural(
      count,
      one: '1 second',
      other: '$count seconds',
      name: 'secondsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 proxy} other{{label} proxies}}`
  String proxiesCount(num count, Object label) {
    return Intl.plural(
      count,
      one: '1 proxy',
      other: '$label proxies',
      name: 'proxiesCount',
      desc: '',
      args: [count, label],
    );
  }

  /// `{count, plural, =1{1 rule} other{{label} rules}}`
  String rulesCount(num count, Object label) {
    return Intl.plural(
      count,
      one: '1 rule',
      other: '$label rules',
      name: 'rulesCount',
      desc: '',
      args: [count, label],
    );
  }

  /// `{count, plural, =1{1 proxy group} other{{label} proxy groups}}`
  String proxyGroupsCount(num count, Object label) {
    return Intl.plural(
      count,
      one: '1 proxy group',
      other: '$label proxy groups',
      name: 'proxyGroupsCount',
      desc: '',
      args: [count, label],
    );
  }

  /// `Breaking changes`
  String get changelogBreaking {
    return Intl.message(
      'Breaking changes',
      name: 'changelogBreaking',
      desc: '',
      args: [],
    );
  }

  /// `New features`
  String get changelogFeatures {
    return Intl.message(
      'New features',
      name: 'changelogFeatures',
      desc: '',
      args: [],
    );
  }

  /// `Bug fixes`
  String get changelogFixes {
    return Intl.message(
      'Bug fixes',
      name: 'changelogFixes',
      desc: '',
      args: [],
    );
  }

  /// `Performance`
  String get changelogPerformance {
    return Intl.message(
      'Performance',
      name: 'changelogPerformance',
      desc: '',
      args: [],
    );
  }

  /// `Reverts`
  String get changelogReverts {
    return Intl.message(
      'Reverts',
      name: 'changelogReverts',
      desc: '',
      args: [],
    );
  }

  /// `Close`
  String get close {
    return Intl.message('Close', name: 'close', desc: '', args: []);
  }

  /// `Back`
  String get back {
    return Intl.message('Back', name: 'back', desc: '', args: []);
  }

  /// `Minimize`
  String get minimize {
    return Intl.message('Minimize', name: 'minimize', desc: '', args: []);
  }

  /// `Maximize`
  String get maximize {
    return Intl.message('Maximize', name: 'maximize', desc: '', args: []);
  }

  /// `Restore down`
  String get unmaximize {
    return Intl.message('Restore down', name: 'unmaximize', desc: '', args: []);
  }

  /// `Pin window`
  String get pinWindow {
    return Intl.message('Pin window', name: 'pinWindow', desc: '', args: []);
  }

  /// `Unpin window`
  String get unpinWindow {
    return Intl.message(
      'Unpin window',
      name: 'unpinWindow',
      desc: '',
      args: [],
    );
  }

  /// `Exit full screen`
  String get exitFullScreen {
    return Intl.message(
      'Exit full screen',
      name: 'exitFullScreen',
      desc: '',
      args: [],
    );
  }

  /// `Flashlight`
  String get torch {
    return Intl.message('Flashlight', name: 'torch', desc: '', args: []);
  }

  /// `Choose from album`
  String get pickFromAlbum {
    return Intl.message(
      'Choose from album',
      name: 'pickFromAlbum',
      desc: '',
      args: [],
    );
  }

  /// `Block connection`
  String get blockConnection {
    return Intl.message(
      'Block connection',
      name: 'blockConnection',
      desc: '',
      args: [],
    );
  }

  /// `Close connections`
  String get closeConnections {
    return Intl.message(
      'Close connections',
      name: 'closeConnections',
      desc: '',
      args: [],
    );
  }

  /// `Scroll to selected`
  String get scrollToSelected {
    return Intl.message(
      'Scroll to selected',
      name: 'scrollToSelected',
      desc: '',
      args: [],
    );
  }

  /// `Expand`
  String get showMore {
    return Intl.message('Expand', name: 'showMore', desc: '', args: []);
  }

  /// `Collapse`
  String get showLess {
    return Intl.message('Collapse', name: 'showLess', desc: '', args: []);
  }

  /// `Previous match`
  String get previousMatch {
    return Intl.message(
      'Previous match',
      name: 'previousMatch',
      desc: '',
      args: [],
    );
  }

  /// `Next match`
  String get nextMatch {
    return Intl.message('Next match', name: 'nextMatch', desc: '', args: []);
  }

  /// `Clear search`
  String get clearSearch {
    return Intl.message(
      'Clear search',
      name: 'clearSearch',
      desc: '',
      args: [],
    );
  }

  /// `No matching results`
  String get noSearchResults {
    return Intl.message(
      'No matching results',
      name: 'noSearchResults',
      desc: '',
      args: [],
    );
  }

  /// `Show password`
  String get showPassword {
    return Intl.message(
      'Show password',
      name: 'showPassword',
      desc: '',
      args: [],
    );
  }

  /// `Hide password`
  String get hidePassword {
    return Intl.message(
      'Hide password',
      name: 'hidePassword',
      desc: '',
      args: [],
    );
  }

  /// `Authorize`
  String get authorize {
    return Intl.message('Authorize', name: 'authorize', desc: '', args: []);
  }

  /// `App list permission required`
  String get installedAppsPermissionRequired {
    return Intl.message(
      'App list permission required',
      name: 'installedAppsPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.`
  String get installedAppsPermissionDesc {
    return Intl.message(
      'This system hides the installed app list until the permission is granted. Authorize it to configure the per-app proxy.',
      name: 'installedAppsPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.`
  String get installedAppsPermissionDeniedMessage {
    return Intl.message(
      'The app list permission was denied, so installed apps cannot be listed. Please grant it manually in system settings.',
      name: 'installedAppsPermissionDeniedMessage',
      desc: '',
      args: [],
    );
  }

  /// `Outbound IP`
  String get outboundIp {
    return Intl.message('Outbound IP', name: 'outboundIp', desc: '', args: []);
  }

  /// `IP address`
  String get ipAddress {
    return Intl.message('IP address', name: 'ipAddress', desc: '', args: []);
  }

  /// `Level`
  String get ipQualityLevel {
    return Intl.message('Level', name: 'ipQualityLevel', desc: '', args: []);
  }

  /// `Good`
  String get ipQualityGood {
    return Intl.message('Good', name: 'ipQualityGood', desc: '', args: []);
  }

  /// `Normal`
  String get ipQualityNormal {
    return Intl.message('Normal', name: 'ipQualityNormal', desc: '', args: []);
  }

  /// `Risky`
  String get ipQualityRisky {
    return Intl.message('Risky', name: 'ipQualityRisky', desc: '', args: []);
  }

  /// `Type`
  String get ipType {
    return Intl.message('Type', name: 'ipType', desc: '', args: []);
  }

  /// `Residential`
  String get ipTypeResidential {
    return Intl.message(
      'Residential',
      name: 'ipTypeResidential',
      desc: '',
      args: [],
    );
  }

  /// `Mobile network`
  String get ipTypeMobile {
    return Intl.message(
      'Mobile network',
      name: 'ipTypeMobile',
      desc: '',
      args: [],
    );
  }

  /// `Business`
  String get ipTypeBusiness {
    return Intl.message('Business', name: 'ipTypeBusiness', desc: '', args: []);
  }

  /// `Data center`
  String get ipTypeHosting {
    return Intl.message(
      'Data center',
      name: 'ipTypeHosting',
      desc: '',
      args: [],
    );
  }

  /// `Flags`
  String get ipFlags {
    return Intl.message('Flags', name: 'ipFlags', desc: '', args: []);
  }

  /// `Proxy`
  String get ipFlagProxy {
    return Intl.message('Proxy', name: 'ipFlagProxy', desc: '', args: []);
  }

  /// `VPN`
  String get ipFlagVpn {
    return Intl.message('VPN', name: 'ipFlagVpn', desc: '', args: []);
  }

  /// `Tor`
  String get ipFlagTor {
    return Intl.message('Tor', name: 'ipFlagTor', desc: '', args: []);
  }

  /// `Abuse history`
  String get ipFlagAbuser {
    return Intl.message(
      'Abuse history',
      name: 'ipFlagAbuser',
      desc: '',
      args: [],
    );
  }

  /// `Organization`
  String get ipOrganization {
    return Intl.message(
      'Organization',
      name: 'ipOrganization',
      desc: '',
      args: [],
    );
  }

  /// `ASN`
  String get ipAsn {
    return Intl.message('ASN', name: 'ipAsn', desc: '', args: []);
  }

  /// `Answered by`
  String get ipQualitySource {
    return Intl.message(
      'Answered by',
      name: 'ipQualitySource',
      desc: '',
      args: [],
    );
  }

  /// `Sources`
  String get ipQualitySources {
    return Intl.message(
      'Sources',
      name: 'ipQualitySources',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't determine the IP type`
  String get ipQualityFailed {
    return Intl.message(
      'Couldn\'t determine the IP type',
      name: 'ipQualityFailed',
      desc: '',
      args: [],
    );
  }

  /// `Check again`
  String get ipQualityRetry {
    return Intl.message(
      'Check again',
      name: 'ipQualityRetry',
      desc: '',
      args: [],
    );
  }

  /// `No type`
  String get ipSourceNoType {
    return Intl.message('No type', name: 'ipSourceNoType', desc: '', args: []);
  }

  /// `Rate limited`
  String get ipSourceRateLimited {
    return Intl.message(
      'Rate limited',
      name: 'ipSourceRateLimited',
      desc: '',
      args: [],
    );
  }

  /// `Different outbound IP`
  String get ipSourceIpMismatch {
    return Intl.message(
      'Different outbound IP',
      name: 'ipSourceIpMismatch',
      desc: '',
      args: [],
    );
  }

  /// `Hide IP`
  String get hideIp {
    return Intl.message('Hide IP', name: 'hideIp', desc: '', args: []);
  }

  /// `Editor unavailable`
  String get editorUnavailable {
    return Intl.message(
      'Editor unavailable',
      name: 'editorUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Replace`
  String get replace {
    return Intl.message('Replace', name: 'replace', desc: '', args: []);
  }

  /// `Replace all`
  String get replaceAll {
    return Intl.message('Replace all', name: 'replaceAll', desc: '', args: []);
  }

  /// `Camera permission required`
  String get cameraPermissionRequired {
    return Intl.message(
      'Camera permission required',
      name: 'cameraPermissionRequired',
      desc: '',
      args: [],
    );
  }

  /// `Allow camera access in system settings to scan QR codes, or choose a QR code image from the album.`
  String get cameraPermissionDesc {
    return Intl.message(
      'Allow camera access in system settings to scan QR codes, or choose a QR code image from the album.',
      name: 'cameraPermissionDesc',
      desc: '',
      args: [],
    );
  }

  /// `Camera unavailable`
  String get cameraUnavailable {
    return Intl.message(
      'Camera unavailable',
      name: 'cameraUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message('Retry', name: 'retry', desc: '', args: []);
  }

  /// `This QR code doesn't contain a profile link`
  String get invalidProfileQrcode {
    return Intl.message(
      'This QR code doesn\'t contain a profile link',
      name: 'invalidProfileQrcode',
      desc: '',
      args: [],
    );
  }

  /// `DNS queries`
  String get dnsQueries {
    return Intl.message('DNS queries', name: 'dnsQueries', desc: '', args: []);
  }

  /// `Record type`
  String get recordType {
    return Intl.message('Record type', name: 'recordType', desc: '', args: []);
  }

  /// `Answers`
  String get answers {
    return Intl.message('Answers', name: 'answers', desc: '', args: []);
  }

  /// `Response code`
  String get responseCode {
    return Intl.message(
      'Response code',
      name: 'responseCode',
      desc: '',
      args: [],
    );
  }

  /// `Error`
  String get error {
    return Intl.message('Error', name: 'error', desc: '', args: []);
  }

  /// `Initiator`
  String get initiator {
    return Intl.message('Initiator', name: 'initiator', desc: '', args: []);
  }

  /// `Cache`
  String get cache {
    return Intl.message('Cache', name: 'cache', desc: '', args: []);
  }

  /// `Yes`
  String get yes {
    return Intl.message('Yes', name: 'yes', desc: '', args: []);
  }

  /// `No`
  String get no {
    return Intl.message('No', name: 'no', desc: '', args: []);
  }

  /// `This external resource is not a text file`
  String get nonTextProviderFile {
    return Intl.message(
      'This external resource is not a text file',
      name: 'nonTextProviderFile',
      desc: '',
      args: [],
    );
  }

  /// `Add proxy`
  String get addCustomProxy {
    return Intl.message(
      'Add proxy',
      name: 'addCustomProxy',
      desc: '',
      args: [],
    );
  }

  /// `The configuration must be a YAML mapping with a name and a type`
  String get definitionNotMap {
    return Intl.message(
      'The configuration must be a YAML mapping with a name and a type',
      name: 'definitionNotMap',
      desc: '',
      args: [],
    );
  }

  /// `The rule must start with a supported type, such as DOMAIN,example.com,DIRECT`
  String get ruleTextInvalid {
    return Intl.message(
      'The rule must start with a supported type, such as DOMAIN,example.com,DIRECT',
      name: 'ruleTextInvalid',
      desc: '',
      args: [],
    );
  }

  /// `The rules must be a YAML list with one rule per item, such as - DOMAIN,example.com,DIRECT`
  String get ruleListInvalid {
    return Intl.message(
      'The rules must be a YAML list with one rule per item, such as - DOMAIN,example.com,DIRECT',
      name: 'ruleListInvalid',
      desc: '',
      args: [],
    );
  }

  /// `No proxy could be read from the links`
  String get shareLinksInvalid {
    return Intl.message(
      'No proxy could be read from the links',
      name: 'shareLinksInvalid',
      desc: '',
      args: [],
    );
  }

  /// `No proxy could be read from {link}`
  String shareLinkUnreadable(Object link) {
    return Intl.message(
      'No proxy could be read from $link',
      name: 'shareLinkUnreadable',
      desc: '',
      args: [link],
    );
  }

  /// `{name} and others ({count} proxies)`
  String proxiesProfileLabel(Object name, Object count) {
    return Intl.message(
      '$name and others ($count proxies)',
      name: 'proxiesProfileLabel',
      desc: '',
      args: [name, count],
    );
  }

  /// `Enter one link here; edit several from the quick edit of the list`
  String get singleShareLinkOnly {
    return Intl.message(
      'Enter one link here; edit several from the quick edit of the list',
      name: 'singleShareLinkOnly',
      desc: '',
      args: [],
    );
  }

  /// `Username`
  String get username {
    return Intl.message('Username', name: 'username', desc: '', args: []);
  }

  /// `Empty fallback`
  String get emptyFallback {
    return Intl.message(
      'Empty fallback',
      name: 'emptyFallback',
      desc: '',
      args: [],
    );
  }

  /// `Default selection`
  String get defaultSelected {
    return Intl.message(
      'Default selection',
      name: 'defaultSelected',
      desc: '',
      args: [],
    );
  }

  /// `Hash by inbound user`
  String get hashByInUser {
    return Intl.message(
      'Hash by inbound user',
      name: 'hashByInUser',
      desc: '',
      args: [],
    );
  }

  /// `No local proxies`
  String get appProxiesEmpty {
    return Intl.message(
      'No local proxies',
      name: 'appProxiesEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Nodes`
  String get nodes {
    return Intl.message('Nodes', name: 'nodes', desc: '', args: []);
  }

  /// `Local proxies`
  String get localProxies {
    return Intl.message(
      'Local proxies',
      name: 'localProxies',
      desc: '',
      args: [],
    );
  }

  /// `The name is empty`
  String get customIssueEmptyName {
    return Intl.message(
      'The name is empty',
      name: 'customIssueEmptyName',
      desc: '',
      args: [],
    );
  }

  /// `{name} is a built-in policy name and cannot be used here`
  String customIssueReservedName(Object name) {
    return Intl.message(
      '$name is a built-in policy name and cannot be used here',
      name: 'customIssueReservedName',
      desc: '',
      args: [name],
    );
  }

  /// `The name {name} is already used by another proxy or proxy group`
  String customIssueDuplicateName(Object name) {
    return Intl.message(
      'The name $name is already used by another proxy or proxy group',
      name: 'customIssueDuplicateName',
      desc: '',
      args: [name],
    );
  }

  /// `The core cannot parse this proxy: {message}`
  String customIssueCoreRejected(Object message) {
    return Intl.message(
      'The core cannot parse this proxy: $message',
      name: 'customIssueCoreRejected',
      desc: '',
      args: [message],
    );
  }

  /// `These proxies or policies do not exist: {names}`
  String customIssueMissingProxies(Object names) {
    return Intl.message(
      'These proxies or policies do not exist: $names',
      name: 'customIssueMissingProxies',
      desc: '',
      args: [names],
    );
  }

  /// `These proxy providers do not exist: {names}`
  String customIssueMissingProviders(Object names) {
    return Intl.message(
      'These proxy providers do not exist: $names',
      name: 'customIssueMissingProviders',
      desc: '',
      args: [names],
    );
  }

  /// `No proxies or proxy providers are selected, so the core rejects this group`
  String get customIssueNoProxySource {
    return Intl.message(
      'No proxies or proxy providers are selected, so the core rejects this group',
      name: 'customIssueNoProxySource',
      desc: '',
      args: [],
    );
  }

  /// `Proxy groups reference each other in a loop: {path}`
  String customIssueGroupLoop(Object path) {
    return Intl.message(
      'Proxy groups reference each other in a loop: $path',
      name: 'customIssueGroupLoop',
      desc: '',
      args: [path],
    );
  }

  /// `The empty fallback must be a proxy, but {name} does not exist or is a proxy group`
  String customIssueInvalidEmptyFallback(Object name) {
    return Intl.message(
      'The empty fallback must be a proxy, but $name does not exist or is a proxy group',
      name: 'customIssueInvalidEmptyFallback',
      desc: '',
      args: [name],
    );
  }

  /// `{name} is not a valid regex: {message}`
  String customIssueInvalidFilter(Object name, Object message) {
    return Intl.message(
      '$name is not a valid regex: $message',
      name: 'customIssueInvalidFilter',
      desc: '',
      args: [name, message],
    );
  }

  /// `The dialer proxy {name} does not exist`
  String customIssueMissingDialer(Object name) {
    return Intl.message(
      'The dialer proxy $name does not exist',
      name: 'customIssueMissingDialer',
      desc: '',
      args: [name],
    );
  }

  /// `{proxy} dials through {target}, which leads back to {proxy}, so the dial loops`
  String customIssueDialerLoop(Object proxy, Object target) {
    return Intl.message(
      '$proxy dials through $target, which leads back to $proxy, so the dial loops',
      name: 'customIssueDialerLoop',
      desc: '',
      args: [proxy, target],
    );
  }

  /// `Dialing through {name} leads back to the proxy that uses it, so the connection was stopped`
  String dialerProxyLoopStopped(Object name) {
    return Intl.message(
      'Dialing through $name leads back to the proxy that uses it, so the connection was stopped',
      name: 'dialerProxyLoopStopped',
      desc: '',
      args: [name],
    );
  }

  /// `{count} items have problems, and applying this profile may fail`
  String customIssuesSummary(Object count) {
    return Intl.message(
      '$count items have problems, and applying this profile may fail',
      name: 'customIssuesSummary',
      desc: '',
      args: [count],
    );
  }

  /// `{label} is still used by {profiles}, which will not work properly once it is deleted. Are you sure you want to delete it?`
  String providerInUse(Object label, Object profiles) {
    return Intl.message(
      '$label is still used by $profiles, which will not work properly once it is deleted. Are you sure you want to delete it?',
      name: 'providerInUse',
      desc: '',
      args: [label, profiles],
    );
  }

  /// `{label} is still named by rules, proxy groups, dialer proxies, DNS or NTP in this profile, which stop working once it is deleted. Are you sure you want to delete it?`
  String proxyGroupInUse(Object label) {
    return Intl.message(
      '$label is still named by rules, proxy groups, dialer proxies, DNS or NTP in this profile, which stop working once it is deleted. Are you sure you want to delete it?',
      name: 'proxyGroupInUse',
      desc: '',
      args: [label],
    );
  }

  /// `These proxies will be deleted: {removed}. A line whose name changed counts as a new proxy, and custom profiles naming the deleted ones will flag them as missing. Apply anyway?`
  String proxiesRemovedTip(Object removed) {
    return Intl.message(
      'These proxies will be deleted: $removed. A line whose name changed counts as a new proxy, and custom profiles naming the deleted ones will flag them as missing. Apply anyway?',
      name: 'proxiesRemovedTip',
      desc: '',
      args: [removed],
    );
  }

  /// `These proxies will be deleted: {removed}. These will be added: {added}. A line whose name changed counts as a new proxy, and custom profiles naming the deleted ones will flag them as missing. Apply anyway?`
  String proxiesReplacedTip(Object removed, Object added) {
    return Intl.message(
      'These proxies will be deleted: $removed. These will be added: $added. A line whose name changed counts as a new proxy, and custom profiles naming the deleted ones will flag them as missing. Apply anyway?',
      name: 'proxiesReplacedTip',
      desc: '',
      args: [removed, added],
    );
  }

  /// `Size`
  String get fontSize {
    return Intl.message('Size', name: 'fontSize', desc: '', args: []);
  }

  /// `Large`
  String get large {
    return Intl.message('Large', name: 'large', desc: '', args: []);
  }

  /// `Extra large`
  String get extraLarge {
    return Intl.message('Extra large', name: 'extraLarge', desc: '', args: []);
  }

  /// `Switch profile`
  String get switchProfile {
    return Intl.message(
      'Switch profile',
      name: 'switchProfile',
      desc: '',
      args: [],
    );
  }

  /// `Last updated`
  String get lastUpdated {
    return Intl.message(
      'Last updated',
      name: 'lastUpdated',
      desc: '',
      args: [],
    );
  }

  /// `Filters`
  String get filters {
    return Intl.message('Filters', name: 'filters', desc: '', args: []);
  }

  /// `Label`
  String get label {
    return Intl.message('Label', name: 'label', desc: '', args: []);
  }

  /// `Regex`
  String get regex {
    return Intl.message('Regex', name: 'regex', desc: '', args: []);
  }

  /// `Match case`
  String get matchCase {
    return Intl.message('Match case', name: 'matchCase', desc: '', args: []);
  }

  /// `Icon sets`
  String get iconSets {
    return Intl.message('Icon sets', name: 'iconSets', desc: '', args: []);
  }

  /// `Not a valid icon set`
  String get invalidIconSet {
    return Intl.message(
      'Not a valid icon set',
      name: 'invalidIconSet',
      desc: '',
      args: [],
    );
  }

  /// `Suggested`
  String get recommendedIcons {
    return Intl.message(
      'Suggested',
      name: 'recommendedIcons',
      desc: '',
      args: [],
    );
  }

  /// `Local image`
  String get localImage {
    return Intl.message('Local image', name: 'localImage', desc: '', args: []);
  }

  /// `No icon sets yet. Add them in Custom profile resources → Icon sets`
  String get iconSetsEmptyTip {
    return Intl.message(
      'No icon sets yet. Add them in Custom profile resources → Icon sets',
      name: 'iconSetsEmptyTip',
      desc: '',
      args: [],
    );
  }

  /// `Outbound`
  String get outbound {
    return Intl.message('Outbound', name: 'outbound', desc: '', args: []);
  }

  /// `Strict route`
  String get strictRoute {
    return Intl.message(
      'Strict route',
      name: 'strictRoute',
      desc: '',
      args: [],
    );
  }

  /// `TCP congestion control`
  String get congestionController {
    return Intl.message(
      'TCP congestion control',
      name: 'congestionController',
      desc: '',
      args: [],
    );
  }

  /// `TCP congestion control works only with the mips stack.`
  String get congestionControllerDesc {
    return Intl.message(
      'TCP congestion control works only with the mips stack.',
      name: 'congestionControllerDesc',
      desc: '',
      args: [],
    );
  }

  /// `Route exclude addresses`
  String get routeExcludeAddress {
    return Intl.message(
      'Route exclude addresses',
      name: 'routeExcludeAddress',
      desc: '',
      args: [],
    );
  }

  /// `TCP keep-alive idle`
  String get keepAliveIdle {
    return Intl.message(
      'TCP keep-alive idle',
      name: 'keepAliveIdle',
      desc: '',
      args: [],
    );
  }

  /// `Disable TCP keep-alive`
  String get disableKeepAlive {
    return Intl.message(
      'Disable TCP keep-alive',
      name: 'disableKeepAlive',
      desc: '',
      args: [],
    );
  }

  /// `Routing mark`
  String get routingMark {
    return Intl.message(
      'Routing mark',
      name: 'routingMark',
      desc: '',
      args: [],
    );
  }

  /// `Strict route keeps traffic such as DNS from bypassing TUN, and with IPv6 off it blocks this device's IPv6 connections.`
  String get strictRouteDesc {
    return Intl.message(
      'Strict route keeps traffic such as DNS from bypassing TUN, and with IPv6 off it blocks this device\'s IPv6 connections.',
      name: 'strictRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Startup failed`
  String get initFailed {
    return Intl.message(
      'Startup failed',
      name: 'initFailed',
      desc: '',
      args: [],
    );
  }

  /// `Skyward ran into an error while starting and can't continue. Copy the details to report the problem. If it keeps happening, clearing the data usually lets the app start again.`
  String get initFailedTip {
    return Intl.message(
      'Skyward ran into an error while starting and can\'t continue. Copy the details to report the problem. If it keeps happening, clearing the data usually lets the app start again.',
      name: 'initFailedTip',
      desc: '',
      args: [],
    );
  }

  /// `Error details`
  String get errorDetails {
    return Intl.message(
      'Error details',
      name: 'errorDetails',
      desc: '',
      args: [],
    );
  }

  /// `Stack trace`
  String get stackTrace {
    return Intl.message('Stack trace', name: 'stackTrace', desc: '', args: []);
  }

  /// `This deletes all profiles, settings, and local data, then closes the app. Open it again to start fresh.`
  String get clearDataAndExitTip {
    return Intl.message(
      'This deletes all profiles, settings, and local data, then closes the app. Open it again to start fresh.',
      name: 'clearDataAndExitTip',
      desc: '',
      args: [],
    );
  }

  /// `Couldn't clear the data: {detail}`
  String clearDataFailed(Object detail) {
    return Intl.message(
      'Couldn\'t clear the data: $detail',
      name: 'clearDataFailed',
      desc: '',
      args: [detail],
    );
  }

  /// `Bypass private addresses`
  String get bypassPrivateRoute {
    return Intl.message(
      'Bypass private addresses',
      name: 'bypassPrivateRoute',
      desc: '',
      args: [],
    );
  }

  /// `With Bypass private addresses on, LAN, loopback and multicast addresses skip TUN.`
  String get bypassPrivateRouteDesc {
    return Intl.message(
      'With Bypass private addresses on, LAN, loopback and multicast addresses skip TUN.',
      name: 'bypassPrivateRouteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Disable ICMP forwarding`
  String get disableIcmpForwarding {
    return Intl.message(
      'Disable ICMP forwarding',
      name: 'disableIcmpForwarding',
      desc: '',
      args: [],
    );
  }

  /// `With ICMP forwarding disabled, TUN answers ping itself, so ping no longer shows the real latency.`
  String get disableIcmpForwardingDesc {
    return Intl.message(
      'With ICMP forwarding disabled, TUN answers ping itself, so ping no longer shows the real latency.',
      name: 'disableIcmpForwardingDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded interfaces`
  String get excludeInterface {
    return Intl.message(
      'Excluded interfaces',
      name: 'excludeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Traffic arriving on excluded interfaces, such as docker0, skips TUN.`
  String get excludeInterfaceDesc {
    return Intl.message(
      'Traffic arriving on excluded interfaces, such as docker0, skips TUN.',
      name: 'excludeInterfaceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Included interfaces`
  String get includeInterface {
    return Intl.message(
      'Included interfaces',
      name: 'includeInterface',
      desc: '',
      args: [],
    );
  }

  /// `Only traffic arriving on included interfaces goes through TUN, and excluded interfaces no longer apply.`
  String get includeInterfaceDesc {
    return Intl.message(
      'Only traffic arriving on included interfaces goes through TUN, and excluded interfaces no longer apply.',
      name: 'includeInterfaceDesc',
      desc: '',
      args: [],
    );
  }

  /// `Included user IDs`
  String get includeUid {
    return Intl.message(
      'Included user IDs',
      name: 'includeUid',
      desc: '',
      args: [],
    );
  }

  /// `Only traffic from processes of included user IDs goes through TUN.`
  String get includeUidDesc {
    return Intl.message(
      'Only traffic from processes of included user IDs goes through TUN.',
      name: 'includeUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded user IDs`
  String get excludeUid {
    return Intl.message(
      'Excluded user IDs',
      name: 'excludeUid',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from processes of excluded user IDs skips TUN.`
  String get excludeUidDesc {
    return Intl.message(
      'Traffic from processes of excluded user IDs skips TUN.',
      name: 'excludeUidDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded source ports`
  String get excludeSrcPort {
    return Intl.message(
      'Excluded source ports',
      name: 'excludeSrcPort',
      desc: '',
      args: [],
    );
  }

  /// `Traffic from excluded source ports skips TUN.`
  String get excludeSrcPortDesc {
    return Intl.message(
      'Traffic from excluded source ports skips TUN.',
      name: 'excludeSrcPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Excluded destination ports`
  String get excludeDstPort {
    return Intl.message(
      'Excluded destination ports',
      name: 'excludeDstPort',
      desc: '',
      args: [],
    );
  }

  /// `Traffic to excluded destination ports skips TUN.`
  String get excludeDstPortDesc {
    return Intl.message(
      'Traffic to excluded destination ports skips TUN.',
      name: 'excludeDstPortDesc',
      desc: '',
      args: [],
    );
  }

  /// `UDP timeout`
  String get udpTimeout {
    return Intl.message('UDP timeout', name: 'udpTimeout', desc: '', args: []);
  }

  /// `The UDP timeout is in seconds and works only with the gvisor, system and mixed stacks.`
  String get udpTimeoutDesc {
    return Intl.message(
      'The UDP timeout is in seconds and works only with the gvisor, system and mixed stacks.',
      name: 'udpTimeoutDesc',
      desc: '',
      args: [],
    );
  }

  /// `Without this entry, TUN hijacks every DNS query to port 53 (any:53).`
  String get dnsHijackDesc {
    return Intl.message(
      'Without this entry, TUN hijacks every DNS query to port 53 (any:53).',
      name: 'dnsHijackDesc',
      desc: '',
      args: [],
    );
  }

  /// `Entries added here replace the TUN settings of every profile; anything not added keeps the profile's own setting. Entries a custom profile adds itself take precedence.`
  String get tunOverrideDesc {
    return Intl.message(
      'Entries added here replace the TUN settings of every profile; anything not added keeps the profile\'s own setting. Entries a custom profile adds itself take precedence.',
      name: 'tunOverrideDesc',
      desc: '',
      args: [],
    );
  }

  /// `Applies to this profile only and takes precedence over the TUN override entries in the network settings.`
  String get profileTunSettingsDesc {
    return Intl.message(
      'Applies to this profile only and takes precedence over the TUN override entries in the network settings.',
      name: 'profileTunSettingsDesc',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 setting} other{{count} settings}}`
  String settingsCount(num count) {
    return Intl.plural(
      count,
      one: '1 setting',
      other: '$count settings',
      name: 'settingsCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} in effect`
  String sectionsInEffect(Object count) {
    return Intl.message(
      '$count in effect',
      name: 'sectionsInEffect',
      desc: '',
      args: [count],
    );
  }

  /// `{count, plural, =1{1 item} other{{count} items}}`
  String itemsCount(num count) {
    return Intl.plural(
      count,
      one: '1 item',
      other: '$count items',
      name: 'itemsCount',
      desc: '',
      args: [count],
    );
  }

  /// `Name prefix`
  String get additionalPrefix {
    return Intl.message(
      'Name prefix',
      name: 'additionalPrefix',
      desc: '',
      args: [],
    );
  }

  /// `Name suffix`
  String get additionalSuffix {
    return Intl.message(
      'Name suffix',
      name: 'additionalSuffix',
      desc: '',
      args: [],
    );
  }

  /// `Skip certificate verification`
  String get skipCertVerify {
    return Intl.message(
      'Skip certificate verification',
      name: 'skipCertVerify',
      desc: '',
      args: [],
    );
  }

  /// `IP version`
  String get ipVersion {
    return Intl.message('IP version', name: 'ipVersion', desc: '', args: []);
  }

  /// `Add filters`
  String get addFilters {
    return Intl.message('Add filters', name: 'addFilters', desc: '', args: []);
  }

  /// `{label}: {message}`
  String failedItem(Object label, Object message) {
    return Intl.message(
      '$label: $message',
      name: 'failedItem',
      desc: '',
      args: [label, message],
    );
  }

  /// `{count} items failed`
  String failedCount(Object count) {
    return Intl.message(
      '$count items failed',
      name: 'failedCount',
      desc: '',
      args: [count],
    );
  }

  /// `This file is not a config that can be imported`
  String get importConfigInvalid {
    return Intl.message(
      'This file is not a config that can be imported',
      name: 'importConfigInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Importing replaces the proxy groups, rules and settings this profile has now`
  String get importConfigReplaceTip {
    return Intl.message(
      'Importing replaces the proxy groups, rules and settings this profile has now',
      name: 'importConfigReplaceTip',
      desc: '',
      args: [],
    );
  }

  /// `Network name`
  String get networkName {
    return Intl.message(
      'Network name',
      name: 'networkName',
      desc: '',
      args: [],
    );
  }

  /// `Network secret`
  String get networkSecret {
    return Intl.message(
      'Network secret',
      name: 'networkSecret',
      desc: '',
      args: [],
    );
  }

  /// `Peers`
  String get peers {
    return Intl.message('Peers', name: 'peers', desc: '', args: []);
  }

  /// `Virtual IPv4`
  String get virtualIpv4 {
    return Intl.message(
      'Virtual IPv4',
      name: 'virtualIpv4',
      desc: '',
      args: [],
    );
  }

  /// `Hostname`
  String get hostname {
    return Intl.message('Hostname', name: 'hostname', desc: '', args: []);
  }

  /// `Exit nodes`
  String get exitNodes {
    return Intl.message('Exit nodes', name: 'exitNodes', desc: '', args: []);
  }

  /// `Cipher`
  String get cipher {
    return Intl.message('Cipher', name: 'cipher', desc: '', args: []);
  }

  /// `Protocol`
  String get protocol {
    return Intl.message('Protocol', name: 'protocol', desc: '', args: []);
  }

  /// `Protocol parameter`
  String get protocolParam {
    return Intl.message(
      'Protocol parameter',
      name: 'protocolParam',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation`
  String get obfs {
    return Intl.message('Obfuscation', name: 'obfs', desc: '', args: []);
  }

  /// `Obfuscation parameter`
  String get obfsParam {
    return Intl.message(
      'Obfuscation parameter',
      name: 'obfsParam',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation password`
  String get obfsPassword {
    return Intl.message(
      'Obfuscation password',
      name: 'obfsPassword',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation mode`
  String get obfsMode {
    return Intl.message(
      'Obfuscation mode',
      name: 'obfsMode',
      desc: '',
      args: [],
    );
  }

  /// `Obfuscation host`
  String get obfsHost {
    return Intl.message(
      'Obfuscation host',
      name: 'obfsHost',
      desc: '',
      args: [],
    );
  }

  /// `Plugin`
  String get plugin {
    return Intl.message('Plugin', name: 'plugin', desc: '', args: []);
  }

  /// `Plugin mode`
  String get pluginMode {
    return Intl.message('Plugin mode', name: 'pluginMode', desc: '', args: []);
  }

  /// `Plugin host`
  String get pluginHost {
    return Intl.message('Plugin host', name: 'pluginHost', desc: '', args: []);
  }

  /// `Plugin path`
  String get pluginPath {
    return Intl.message('Plugin path', name: 'pluginPath', desc: '', args: []);
  }

  /// `Plugin username`
  String get pluginUsername {
    return Intl.message(
      'Plugin username',
      name: 'pluginUsername',
      desc: '',
      args: [],
    );
  }

  /// `Plugin password`
  String get pluginPassword {
    return Intl.message(
      'Plugin password',
      name: 'pluginPassword',
      desc: '',
      args: [],
    );
  }

  /// `Plugin cipher`
  String get pluginCipher {
    return Intl.message(
      'Plugin cipher',
      name: 'pluginCipher',
      desc: '',
      args: [],
    );
  }

  /// `Private key`
  String get privateKey {
    return Intl.message('Private key', name: 'privateKey', desc: '', args: []);
  }

  /// `Public key`
  String get publicKey {
    return Intl.message('Public key', name: 'publicKey', desc: '', args: []);
  }

  /// `Private key passphrase`
  String get privateKeyPassphrase {
    return Intl.message(
      'Private key passphrase',
      name: 'privateKeyPassphrase',
      desc: '',
      args: [],
    );
  }

  /// `Pre-shared key`
  String get preSharedKey {
    return Intl.message(
      'Pre-shared key',
      name: 'preSharedKey',
      desc: '',
      args: [],
    );
  }

  /// `Key`
  String get secretKey {
    return Intl.message('Key', name: 'secretKey', desc: '', args: []);
  }

  /// `Transport`
  String get transport {
    return Intl.message('Transport', name: 'transport', desc: '', args: []);
  }

  /// `Upload bandwidth`
  String get uploadBandwidth {
    return Intl.message(
      'Upload bandwidth',
      name: 'uploadBandwidth',
      desc: '',
      args: [],
    );
  }

  /// `Download bandwidth`
  String get downloadBandwidth {
    return Intl.message(
      'Download bandwidth',
      name: 'downloadBandwidth',
      desc: '',
      args: [],
    );
  }

  /// `Protocol version`
  String get protocolVersion {
    return Intl.message(
      'Protocol version',
      name: 'protocolVersion',
      desc: '',
      args: [],
    );
  }

  /// `Port hopping`
  String get portHopping {
    return Intl.message(
      'Port hopping',
      name: 'portHopping',
      desc: '',
      args: [],
    );
  }

  /// `Hop interval`
  String get hopInterval {
    return Intl.message(
      'Hop interval',
      name: 'hopInterval',
      desc: '',
      args: [],
    );
  }

  /// `Congestion control`
  String get congestionControl {
    return Intl.message(
      'Congestion control',
      name: 'congestionControl',
      desc: '',
      args: [],
    );
  }

  /// `UDP relay mode`
  String get udpRelayMode {
    return Intl.message(
      'UDP relay mode',
      name: 'udpRelayMode',
      desc: '',
      args: [],
    );
  }

  /// `Allowed IPs`
  String get allowedIps {
    return Intl.message('Allowed IPs', name: 'allowedIps', desc: '', args: []);
  }

  /// `Remote DNS resolution`
  String get remoteDnsResolve {
    return Intl.message(
      'Remote DNS resolution',
      name: 'remoteDnsResolve',
      desc: '',
      args: [],
    );
  }

  /// `Client fingerprint`
  String get clientFingerprint {
    return Intl.message(
      'Client fingerprint',
      name: 'clientFingerprint',
      desc: '',
      args: [],
    );
  }

  /// `Request headers`
  String get requestHeaders {
    return Intl.message(
      'Request headers',
      name: 'requestHeaders',
      desc: '',
      args: [],
    );
  }

  /// `{transport} Headers`
  String transportHeaders(Object transport) {
    return Intl.message(
      '$transport Headers',
      name: 'transportHeaders',
      desc: '',
      args: [transport],
    );
  }

  /// `Required`
  String get required {
    return Intl.message('Required', name: 'required', desc: '', args: []);
  }

  /// `Age secret key`
  String get ageSecretKey {
    return Intl.message(
      'Age secret key',
      name: 'ageSecretKey',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted profile`
  String get ageEncryptedProfile {
    return Intl.message(
      'Encrypted profile',
      name: 'ageEncryptedProfile',
      desc: '',
      args: [],
    );
  }

  /// `This profile is encrypted with age and needs an age secret key to decrypt`
  String get ageSecretKeyRequiredTip {
    return Intl.message(
      'This profile is encrypted with age and needs an age secret key to decrypt',
      name: 'ageSecretKeyRequiredTip',
      desc: '',
      args: [],
    );
  }

  /// `Holds the start button and can't be removed`
  String get currentOutboundDesc {
    return Intl.message(
      'Holds the start button and can\'t be removed',
      name: 'currentOutboundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Running`
  String get running {
    return Intl.message('Running', name: 'running', desc: '', args: []);
  }

  /// `Not running`
  String get notRunning {
    return Intl.message('Not running', name: 'notRunning', desc: '', args: []);
  }

  /// `Peak {value}`
  String trafficPeak(Object value) {
    return Intl.message(
      'Peak $value',
      name: 'trafficPeak',
      desc: '',
      args: [value],
    );
  }

  /// `Total {value}`
  String trafficTotal(Object value) {
    return Intl.message(
      'Total $value',
      name: 'trafficTotal',
      desc: '',
      args: [value],
    );
  }

  /// `Quality`
  String get ipQualityShort {
    return Intl.message('Quality', name: 'ipQualityShort', desc: '', args: []);
  }

  /// `Unknown type`
  String get ipTypeUnknown {
    return Intl.message(
      'Unknown type',
      name: 'ipTypeUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Tap the icon to retry`
  String get tapIconToRetry {
    return Intl.message(
      'Tap the icon to retry',
      name: 'tapIconToRetry',
      desc: '',
      args: [],
    );
  }

  /// `Traffic takeover`
  String get networkTakeover {
    return Intl.message(
      'Traffic takeover',
      name: 'networkTakeover',
      desc: '',
      args: [],
    );
  }

  /// `Network control`
  String get networkControl {
    return Intl.message(
      'Network control',
      name: 'networkControl',
      desc: '',
      args: [],
    );
  }

  /// `Network overview`
  String get networkOverview {
    return Intl.message(
      'Network overview',
      name: 'networkOverview',
      desc: '',
      args: [],
    );
  }

  /// `Port {port}`
  String portValue(Object port) {
    return Intl.message(
      'Port $port',
      name: 'portValue',
      desc: '',
      args: [port],
    );
  }

  /// `{count, plural, =1{1 issue} other{{count} issues}}`
  String serviceAbnormalCount(num count) {
    return Intl.plural(
      count,
      one: '1 issue',
      other: '$count issues',
      name: 'serviceAbnormalCount',
      desc: '',
      args: [count],
    );
  }

  /// `All available`
  String get serviceAllAvailable {
    return Intl.message(
      'All available',
      name: 'serviceAllAvailable',
      desc: '',
      args: [],
    );
  }

  /// `Shown on the dashboard`
  String get serviceShownOnDashboard {
    return Intl.message(
      'Shown on the dashboard',
      name: 'serviceShownOnDashboard',
      desc: '',
      args: [],
    );
  }

  /// `{count} timed out`
  String groupTimeoutCount(Object count) {
    return Intl.message(
      '$count timed out',
      name: 'groupTimeoutCount',
      desc: '',
      args: [count],
    );
  }

  /// `groups`
  String get groupCountUnit {
    return Intl.message('groups', name: 'groupCountUnit', desc: '', args: []);
  }

  /// `{count, plural, =1{1 group} other{{count} groups}}`
  String groupCount(num count) {
    return Intl.plural(
      count,
      one: '1 group',
      other: '$count groups',
      name: 'groupCount',
      desc: '',
      args: [count],
    );
  }

  /// `Groups show up here once the core starts`
  String get proxyGroupsAfterStart {
    return Intl.message(
      'Groups show up here once the core starts',
      name: 'proxyGroupsAfterStart',
      desc: '',
      args: [],
    );
  }

  /// `used`
  String get usedShort {
    return Intl.message('used', name: 'usedShort', desc: '', args: []);
  }

  /// `Updated {time}`
  String profileUpdatedAt(Object time) {
    return Intl.message(
      'Updated $time',
      name: 'profileUpdatedAt',
      desc: '',
      args: [time],
    );
  }

  /// `Expires {date}, {days, plural, =1{1 day} other{{days} days}} left`
  String profileExpiresIn(Object date, num days) {
    return Intl.message(
      'Expires $date, ${Intl.plural(days, one: '1 day', other: '$days days')} left',
      name: 'profileExpiresIn',
      desc: '',
      args: [date, days],
    );
  }

  /// `Applies to this profile only and takes precedence over the DNS override entries in the network settings.`
  String get profileDnsSettingsDesc {
    return Intl.message(
      'Applies to this profile only and takes precedence over the DNS override entries in the network settings.',
      name: 'profileDnsSettingsDesc',
      desc: '',
      args: [],
    );
  }

  /// `{days, plural, =1{1 day left} other{{days} days left}}`
  String profileDaysLeft(num days) {
    return Intl.plural(
      days,
      one: '1 day left',
      other: '$days days left',
      name: 'profileDaysLeft',
      desc: '',
      args: [days],
    );
  }

  /// `Target`
  String get target {
    return Intl.message('Target', name: 'target', desc: '', args: []);
  }

  /// `Exit`
  String get outboundExit {
    return Intl.message('Exit', name: 'outboundExit', desc: '', args: []);
  }

  /// `Duration`
  String get duration {
    return Intl.message('Duration', name: 'duration', desc: '', args: []);
  }

  /// `Traffic`
  String get traffic {
    return Intl.message('Traffic', name: 'traffic', desc: '', args: []);
  }

  /// `Downloaded`
  String get totalDownload {
    return Intl.message(
      'Downloaded',
      name: 'totalDownload',
      desc: '',
      args: [],
    );
  }

  /// `Uploaded`
  String get totalUpload {
    return Intl.message('Uploaded', name: 'totalUpload', desc: '', args: []);
  }

  /// `From`
  String get initiatorShort {
    return Intl.message('From', name: 'initiatorShort', desc: '', args: []);
  }

  /// `Result`
  String get result {
    return Intl.message('Result', name: 'result', desc: '', args: []);
  }

  /// `Took`
  String get elapsed {
    return Intl.message('Took', name: 'elapsed', desc: '', args: []);
  }

  /// `Connection stats`
  String get connectionStats {
    return Intl.message(
      'Connection stats',
      name: 'connectionStats',
      desc: '',
      args: [],
    );
  }

  /// `Live connections, recent requests and DNS queries`
  String get connectionStatsDesc {
    return Intl.message(
      'Live connections, recent requests and DNS queries',
      name: 'connectionStatsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Route`
  String get routeBoard {
    return Intl.message('Route', name: 'routeBoard', desc: '', args: []);
  }

  /// `The hops this device's traffic takes`
  String get routeBoardDesc {
    return Intl.message(
      'The hops this device\'s traffic takes',
      name: 'routeBoardDesc',
      desc: '',
      args: [],
    );
  }

  /// `3D globe`
  String get routeMapGlobe {
    return Intl.message('3D globe', name: 'routeMapGlobe', desc: '', args: []);
  }

  /// `Flat map`
  String get routeMapFlat {
    return Intl.message('Flat map', name: 'routeMapFlat', desc: '', args: []);
  }

  /// `Carrier`
  String get routeCarrier {
    return Intl.message('Carrier', name: 'routeCarrier', desc: '', args: []);
  }

  /// `From`
  String get routeFrom {
    return Intl.message('From', name: 'routeFrom', desc: '', args: []);
  }

  /// `Via`
  String get routeVia {
    return Intl.message('Via', name: 'routeVia', desc: '', args: []);
  }

  /// `To`
  String get routeTo {
    return Intl.message('To', name: 'routeTo', desc: '', args: []);
  }

  /// `Memory the app and the core use`
  String get memoryInfoDesc {
    return Intl.message(
      'Memory the app and the core use',
      name: 'memoryInfoDesc',
      desc: '',
      args: [],
    );
  }

  /// `Edit dashboard`
  String get editDashboard {
    return Intl.message(
      'Edit dashboard',
      name: 'editDashboard',
      desc: '',
      args: [],
    );
  }

  /// `Done`
  String get done {
    return Intl.message('Done', name: 'done', desc: '', args: []);
  }

  /// `Available to add`
  String get dashboardAddableSection {
    return Intl.message(
      'Available to add',
      name: 'dashboardAddableSection',
      desc: '',
      args: [],
    );
  }

  /// `Split stack`
  String get dashboardSplitStack {
    return Intl.message(
      'Split stack',
      name: 'dashboardSplitStack',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 SUB-RULE rule was dropped, since custom profiles do not support sub-rules} other{{label} SUB-RULE rules were dropped, since custom profiles do not support sub-rules}}`
  String customImportDroppedSubRules(num count, Object label) {
    return Intl.plural(
      count,
      one:
          '1 SUB-RULE rule was dropped, since custom profiles do not support sub-rules',
      other:
          '$label SUB-RULE rules were dropped, since custom profiles do not support sub-rules',
      name: 'customImportDroppedSubRules',
      desc: '',
      args: [count, label],
    );
  }

  /// `Auto-include`
  String get autoInclude {
    return Intl.message(
      'Auto-include',
      name: 'autoInclude',
      desc: '',
      args: [],
    );
  }

  /// `All referenced proxies`
  String get allReferencedProxies {
    return Intl.message(
      'All referenced proxies',
      name: 'allReferencedProxies',
      desc: '',
      args: [],
    );
  }

  /// `All referenced proxy providers`
  String get allReferencedProxyProviders {
    return Intl.message(
      'All referenced proxy providers',
      name: 'allReferencedProxyProviders',
      desc: '',
      args: [],
    );
  }

  /// `Clear DNS cache`
  String get clearDnsCache {
    return Intl.message(
      'Clear DNS cache',
      name: 'clearDnsCache',
      desc: '',
      args: [],
    );
  }

  /// `DNS cache cleared`
  String get dnsCacheCleared {
    return Intl.message(
      'DNS cache cleared',
      name: 'dnsCacheCleared',
      desc: '',
      args: [],
    );
  }

  /// `Failed to clear DNS cache`
  String get clearDnsCacheFailed {
    return Intl.message(
      'Failed to clear DNS cache',
      name: 'clearDnsCacheFailed',
      desc: '',
      args: [],
    );
  }

  /// `Select`
  String get select {
    return Intl.message('Select', name: 'select', desc: '', args: []);
  }

  /// `Preferred`
  String get preferred {
    return Intl.message('Preferred', name: 'preferred', desc: '', args: []);
  }

  /// `Add to local proxies`
  String get addToLocalProxies {
    return Intl.message(
      'Add to local proxies',
      name: 'addToLocalProxies',
      desc: '',
      args: [],
    );
  }

  /// `Added {name} to local proxies`
  String addedToLocalProxies(Object name) {
    return Intl.message(
      'Added $name to local proxies',
      name: 'addedToLocalProxies',
      desc: '',
      args: [name],
    );
  }

  /// `{name} is already in local proxies`
  String alreadyInLocalProxies(Object name) {
    return Intl.message(
      '$name is already in local proxies',
      name: 'alreadyInLocalProxies',
      desc: '',
      args: [name],
    );
  }

  /// `Storage`
  String get storage {
    return Intl.message('Storage', name: 'storage', desc: '', args: []);
  }

  /// `Database`
  String get database {
    return Intl.message('Database', name: 'database', desc: '', args: []);
  }

  /// `Temporary files`
  String get temporary {
    return Intl.message(
      'Temporary files',
      name: 'temporary',
      desc: '',
      args: [],
    );
  }

  /// `Diagnostics`
  String get diagnostics {
    return Intl.message('Diagnostics', name: 'diagnostics', desc: '', args: []);
  }

  /// `Clear cache`
  String get clearCache {
    return Intl.message('Clear cache', name: 'clearCache', desc: '', args: []);
  }

  /// `Type`
  String get type {
    return Intl.message('Type', name: 'type', desc: '', args: []);
  }

  /// `Paste a subscription link from the clipboard`
  String get pasteDesc {
    return Intl.message(
      'Paste a subscription link from the clipboard',
      name: 'pasteDesc',
      desc: '',
      args: [],
    );
  }

  /// `Privacy Policy`
  String get privacyPolicy {
    return Intl.message(
      'Privacy Policy',
      name: 'privacyPolicy',
      desc: '',
      args: [],
    );
  }

  /// `Data Collection`
  String get privacyPolicyDataCollectionTitle {
    return Intl.message(
      'Data Collection',
      name: 'privacyPolicyDataCollectionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Skyward does not collect or upload your subscription URLs, node information, configuration content, visited websites, connection records, traffic content, or logs. All such data is stored only on your device and is never transmitted to the developer.\n\nThe app only accesses the network when you use features that require it, such as updating subscriptions (accessing the subscription URL you provided) or checking for updates (accessing GitHub).`
  String get privacyPolicyDataCollectionContent {
    return Intl.message(
      'Skyward does not collect or upload your subscription URLs, node information, configuration content, visited websites, connection records, traffic content, or logs. All such data is stored only on your device and is never transmitted to the developer.\n\nThe app only accesses the network when you use features that require it, such as updating subscriptions (accessing the subscription URL you provided) or checking for updates (accessing GitHub).',
      name: 'privacyPolicyDataCollectionContent',
      desc: '',
      args: [],
    );
  }

  /// `How We Use Data`
  String get privacyPolicyDataUseTitle {
    return Intl.message(
      'How We Use Data',
      name: 'privacyPolicyDataUseTitle',
      desc: '',
      args: [],
    );
  }

  /// `All data stays on your device. We use it solely to provide the app's functionality: managing your proxy configurations, establishing VPN connections, and displaying network statistics. We do not use your data for advertising, analytics, or any other purpose.`
  String get privacyPolicyDataUseContent {
    return Intl.message(
      'All data stays on your device. We use it solely to provide the app\'s functionality: managing your proxy configurations, establishing VPN connections, and displaying network statistics. We do not use your data for advertising, analytics, or any other purpose.',
      name: 'privacyPolicyDataUseContent',
      desc: '',
      args: [],
    );
  }

  /// `Data Sharing`
  String get privacyPolicyDataSharingTitle {
    return Intl.message(
      'Data Sharing',
      name: 'privacyPolicyDataSharingTitle',
      desc: '',
      args: [],
    );
  }

  /// `We do not share, sell, or disclose your data to any third party. There are no analytics SDKs, crash reporting services, or advertising frameworks integrated into the app.`
  String get privacyPolicyDataSharingContent {
    return Intl.message(
      'We do not share, sell, or disclose your data to any third party. There are no analytics SDKs, crash reporting services, or advertising frameworks integrated into the app.',
      name: 'privacyPolicyDataSharingContent',
      desc: '',
      args: [],
    );
  }

  /// `Data Security`
  String get privacyPolicyDataSecurityTitle {
    return Intl.message(
      'Data Security',
      name: 'privacyPolicyDataSecurityTitle',
      desc: '',
      args: [],
    );
  }

  /// `Your configuration and subscription data is stored in the app's private storage on your device, protected by the operating system's sandbox. Sensitive items such as the controller secret are stored in the system keystore where available.`
  String get privacyPolicyDataSecurityContent {
    return Intl.message(
      'Your configuration and subscription data is stored in the app\'s private storage on your device, protected by the operating system\'s sandbox. Sensitive items such as the controller secret are stored in the system keystore where available.',
      name: 'privacyPolicyDataSecurityContent',
      desc: '',
      args: [],
    );
  }

  /// `Data Retention`
  String get privacyPolicyDataRetentionTitle {
    return Intl.message(
      'Data Retention',
      name: 'privacyPolicyDataRetentionTitle',
      desc: '',
      args: [],
    );
  }

  /// `Data remains on your device until you delete it. Uninstalling the app removes all app data. We retain nothing on any server because we operate no servers that receive your data.`
  String get privacyPolicyDataRetentionContent {
    return Intl.message(
      'Data remains on your device until you delete it. Uninstalling the app removes all app data. We retain nothing on any server because we operate no servers that receive your data.',
      name: 'privacyPolicyDataRetentionContent',
      desc: '',
      args: [],
    );
  }

  /// `Contact`
  String get privacyPolicyContactTitle {
    return Intl.message(
      'Contact',
      name: 'privacyPolicyContactTitle',
      desc: '',
      args: [],
    );
  }

  /// `If you have questions about this privacy policy, please open an issue at https://github.com/threely-lab/Skyward.`
  String get privacyPolicyContactContent {
    return Intl.message(
      'If you have questions about this privacy policy, please open an issue at https://github.com/threely-lab/Skyward.',
      name: 'privacyPolicyContactContent',
      desc: '',
      args: [],
    );
  }

  /// `Block Ads`
  String get rulePresetAdBlock {
    return Intl.message(
      'Block Ads',
      name: 'rulePresetAdBlock',
      desc: '',
      args: [],
    );
  }

  /// `Blocks common ad and tracker domains, ahead of the rules a subscription ships.`
  String get adBlockDescription {
    return Intl.message(
      'Blocks common ad and tracker domains, ahead of the rules a subscription ships.',
      name: 'adBlockDescription',
      desc: '',
      args: [],
    );
  }

  /// `WebRTC`
  String get webrtcGuard {
    return Intl.message('WebRTC', name: 'webrtcGuard', desc: '', args: []);
  }

  /// `Block`
  String get webrtcGuardBlock {
    return Intl.message('Block', name: 'webrtcGuardBlock', desc: '', args: []);
  }

  /// `Through proxy`
  String get webrtcGuardProxy {
    return Intl.message(
      'Through proxy',
      name: 'webrtcGuardProxy',
      desc: '',
      args: [],
    );
  }

  /// `Leave alone`
  String get webrtcGuardOff {
    return Intl.message(
      'Leave alone',
      name: 'webrtcGuardOff',
      desc: '',
      args: [],
    );
  }

  /// `Pages and calls ask a STUN server for this machine's public address. Blocking is safest, but peer-to-peer traffic falls back to a relay or fails. Through proxy hands out the node's exit address instead, which needs a node that carries UDP. Leave alone passes discovery to the profile's rules.`
  String get webrtcGuardDesc {
    return Intl.message(
      'Pages and calls ask a STUN server for this machine\'s public address. Blocking is safest, but peer-to-peer traffic falls back to a relay or fails. Through proxy hands out the node\'s exit address instead, which needs a node that carries UDP. Leave alone passes discovery to the profile\'s rules.',
      name: 'webrtcGuardDesc',
      desc: '',
      args: [],
    );
  }

  /// `DNS leak check`
  String get dnsLeakCheck {
    return Intl.message(
      'DNS leak check',
      name: 'dnsLeakCheck',
      desc: '',
      args: [],
    );
  }

  /// `Check again`
  String get dnsLeakRerun {
    return Intl.message(
      'Check again',
      name: 'dnsLeakRerun',
      desc: '',
      args: [],
    );
  }

  /// `Checking`
  String get dnsLeakRunning {
    return Intl.message('Checking', name: 'dnsLeakRunning', desc: '', args: []);
  }

  /// `Pass`
  String get dnsLeakPass {
    return Intl.message('Pass', name: 'dnsLeakPass', desc: '', args: []);
  }

  /// `Warn`
  String get dnsLeakWarn {
    return Intl.message('Warn', name: 'dnsLeakWarn', desc: '', args: []);
  }

  /// `Fail`
  String get dnsLeakFail {
    return Intl.message('Fail', name: 'dnsLeakFail', desc: '', args: []);
  }

  /// `Unknown`
  String get dnsLeakUnknown {
    return Intl.message('Unknown', name: 'dnsLeakUnknown', desc: '', args: []);
  }

  /// `Traffic capture`
  String get dnsLeakTunnel {
    return Intl.message(
      'Traffic capture',
      name: 'dnsLeakTunnel',
      desc: '',
      args: [],
    );
  }

  /// `The core is stopped or the VPN is off, so apps resolve names themselves`
  String get dnsLeakTunnelBad {
    return Intl.message(
      'The core is stopped or the VPN is off, so apps resolve names themselves',
      name: 'dnsLeakTunnelBad',
      desc: '',
      args: [],
    );
  }

  /// `DNS hijack`
  String get dnsLeakHijack {
    return Intl.message(
      'DNS hijack',
      name: 'dnsLeakHijack',
      desc: '',
      args: [],
    );
  }

  /// `any:53 is not set, so queries to other resolvers are not captured`
  String get dnsLeakHijackBad {
    return Intl.message(
      'any:53 is not set, so queries to other resolvers are not captured',
      name: 'dnsLeakHijackBad',
      desc: '',
      args: [],
    );
  }

  /// `Encrypted resolution`
  String get dnsLeakEncrypted {
    return Intl.message(
      'Encrypted resolution',
      name: 'dnsLeakEncrypted',
      desc: '',
      args: [],
    );
  }

  /// `The upstream is plain DNS, so every query is readable on the way out`
  String get dnsLeakEncryptedBad {
    return Intl.message(
      'The upstream is plain DNS, so every query is readable on the way out',
      name: 'dnsLeakEncryptedBad',
      desc: '',
      args: [],
    );
  }

  /// `Fake address`
  String get dnsLeakFakeIp {
    return Intl.message(
      'Fake address',
      name: 'dnsLeakFakeIp',
      desc: '',
      args: [],
    );
  }

  /// `The answer is not 198.18.x.x, so fake-IP did not answer this query`
  String get dnsLeakFakeIpBad {
    return Intl.message(
      'The answer is not 198.18.x.x, so fake-IP did not answer this query',
      name: 'dnsLeakFakeIpBad',
      desc: '',
      args: [],
    );
  }

  /// `Port 53 leak`
  String get dnsLeakDirect {
    return Intl.message(
      'Port 53 leak',
      name: 'dnsLeakDirect',
      desc: '',
      args: [],
    );
  }

  /// `A direct query to 223.5.5.5 returned a real address, so plain DNS still leaves the device`
  String get dnsLeakDirectBad {
    return Intl.message(
      'A direct query to 223.5.5.5 returned a real address, so plain DNS still leaves the device',
      name: 'dnsLeakDirectBad',
      desc: '',
      args: [],
    );
  }

  /// `IPv6`
  String get dnsLeakIpv6 {
    return Intl.message('IPv6', name: 'dnsLeakIpv6', desc: '', args: []);
  }

  /// `This device holds a global IPv6 address, and v6 traffic can bypass an IPv4-only capture`
  String get dnsLeakIpv6Bad {
    return Intl.message(
      'This device holds a global IPv6 address, and v6 traffic can bypass an IPv4-only capture',
      name: 'dnsLeakIpv6Bad',
      desc: '',
      args: [],
    );
  }

  /// `For anything that failed, open VPN and DNS hijacking in Advanced > Network, turn off Private DNS in the system settings, and replace plain upstreams with DoH under DNS overrides.`
  String get dnsLeakAdvice {
    return Intl.message(
      'For anything that failed, open VPN and DNS hijacking in Advanced > Network, turn off Private DNS in the system settings, and replace plain upstreams with DoH under DNS overrides.',
      name: 'dnsLeakAdvice',
      desc: '',
      args: [],
    );
  }

  /// `Verify in a browser`
  String get dnsLeakExternal {
    return Intl.message(
      'Verify in a browser',
      name: 'dnsLeakExternal',
      desc: '',
      args: [],
    );
  }

  /// `Leak check`
  String get leakCheck {
    return Intl.message('Leak check', name: 'leakCheck', desc: '', args: []);
  }

  /// `Guard mode`
  String get webrtcLeakGuard {
    return Intl.message(
      'Guard mode',
      name: 'webrtcLeakGuard',
      desc: '',
      args: [],
    );
  }

  /// `STUN probe`
  String get webrtcLeakStun {
    return Intl.message(
      'STUN probe',
      name: 'webrtcLeakStun',
      desc: '',
      args: [],
    );
  }

  /// `Reflected address`
  String get webrtcLeakReflected {
    return Intl.message(
      'Reflected address',
      name: 'webrtcLeakReflected',
      desc: '',
      args: [],
    );
  }

  /// `Guard is off, so a page can read this device's public address`
  String get webrtcLeakGuardOffBad {
    return Intl.message(
      'Guard is off, so a page can read this device\'s public address',
      name: 'webrtcLeakGuardOffBad',
      desc: '',
      args: [],
    );
  }

  /// `Discovery goes through the proxy; the node must carry UDP`
  String get webrtcLeakGuardProxyBad {
    return Intl.message(
      'Discovery goes through the proxy; the node must carry UDP',
      name: 'webrtcLeakGuardProxyBad',
      desc: '',
      args: [],
    );
  }

  /// `No STUN answer came back, so the block is in force`
  String get webrtcLeakStunBlocked {
    return Intl.message(
      'No STUN answer came back, so the block is in force',
      name: 'webrtcLeakStunBlocked',
      desc: '',
      args: [],
    );
  }

  /// `A STUN server answered`
  String get webrtcLeakStunOpen {
    return Intl.message(
      'A STUN server answered',
      name: 'webrtcLeakStunOpen',
      desc: '',
      args: [],
    );
  }

  /// `No STUN answer came back, so the result is inconclusive`
  String get webrtcLeakStunSilent {
    return Intl.message(
      'No STUN answer came back, so the result is inconclusive',
      name: 'webrtcLeakStunSilent',
      desc: '',
      args: [],
    );
  }

  /// `No STUN host could be resolved; the network is unavailable`
  String get webrtcLeakStunUnresolved {
    return Intl.message(
      'No STUN host could be resolved; the network is unavailable',
      name: 'webrtcLeakStunUnresolved',
      desc: '',
      args: [],
    );
  }

  /// `With Block, seeing no reflected address is expected. To test a real leak, set WebRTC to Leave alone in Advanced > Network, check again, then switch back.`
  String get webrtcLeakAdvice {
    return Intl.message(
      'With Block, seeing no reflected address is expected. To test a real leak, set WebRTC to Leave alone in Advanced > Network, check again, then switch back.',
      name: 'webrtcLeakAdvice',
      desc: '',
      args: [],
    );
  }

  /// `Verify WebRTC in a browser`
  String get webrtcLeakExternal {
    return Intl.message(
      'Verify WebRTC in a browser',
      name: 'webrtcLeakExternal',
      desc: '',
      args: [],
    );
  }

  /// `Haptic feedback`
  String get hapticFeedback {
    return Intl.message(
      'Haptic feedback',
      name: 'hapticFeedback',
      desc: '',
      args: [],
    );
  }

  /// `A light vibration on taps across the app.`
  String get hapticFeedbackDesc {
    return Intl.message(
      'A light vibration on taps across the app.',
      name: 'hapticFeedbackDesc',
      desc: '',
      args: [],
    );
  }

  /// `Usage stats`
  String get usageStats {
    return Intl.message('Usage stats', name: 'usageStats', desc: '', args: []);
  }

  /// `Usage details`
  String get usageDetails {
    return Intl.message(
      'Usage details',
      name: 'usageDetails',
      desc: '',
      args: [],
    );
  }

  /// `Last 7 days`
  String get last7Days {
    return Intl.message('Last 7 days', name: 'last7Days', desc: '', args: []);
  }

  /// `This month`
  String get thisMonth {
    return Intl.message('This month', name: 'thisMonth', desc: '', args: []);
  }

  /// `Today`
  String get today {
    return Intl.message('Today', name: 'today', desc: '', args: []);
  }

  /// `Refresh`
  String get refresh {
    return Intl.message('Refresh', name: 'refresh', desc: '', args: []);
  }

  /// `Day`
  String get day {
    return Intl.message('Day', name: 'day', desc: '', args: []);
  }

  /// `Week`
  String get week {
    return Intl.message('Week', name: 'week', desc: '', args: []);
  }

  /// `Month`
  String get month {
    return Intl.message('Month', name: 'month', desc: '', args: []);
  }

  /// `Previous`
  String get previousPeriod {
    return Intl.message('Previous', name: 'previousPeriod', desc: '', args: []);
  }

  /// `Next`
  String get nextPeriod {
    return Intl.message('Next', name: 'nextPeriod', desc: '', args: []);
  }

  /// `Traffic overview`
  String get trafficOverview {
    return Intl.message(
      'Traffic overview',
      name: 'trafficOverview',
      desc: '',
      args: [],
    );
  }

  /// `Running time`
  String get totalUptime {
    return Intl.message(
      'Running time',
      name: 'totalUptime',
      desc: '',
      args: [],
    );
  }

  /// `Traffic trend`
  String get trafficTrend {
    return Intl.message(
      'Traffic trend',
      name: 'trafficTrend',
      desc: '',
      args: [],
    );
  }

  /// `Rule hits`
  String get ruleHits {
    return Intl.message('Rule hits', name: 'ruleHits', desc: '', args: []);
  }

  /// `Traffic ranking`
  String get trafficRanking {
    return Intl.message(
      'Traffic ranking',
      name: 'trafficRanking',
      desc: '',
      args: [],
    );
  }

  /// `hits`
  String get hitsUnit {
    return Intl.message('hits', name: 'hitsUnit', desc: '', args: []);
  }

  /// `Week of {month}/{day}`
  String weeklyRange(Object month, Object day) {
    return Intl.message(
      'Week of $month/$day',
      name: 'weeklyRange',
      desc: '',
      args: [month, day],
    );
  }

  /// `Week {week} of {year}`
  String weekOfYear(Object week, Object year) {
    return Intl.message(
      'Week $week of $year',
      name: 'weekOfYear',
      desc: '',
      args: [week, year],
    );
  }

  /// `{count} connections`
  String connectionCount(Object count) {
    return Intl.message(
      '$count connections',
      name: 'connectionCount',
      desc: '',
      args: [count],
    );
  }

  /// `Proxy {value} · {percent}`
  String proxyShare(Object value, Object percent) {
    return Intl.message(
      'Proxy $value · $percent',
      name: 'proxyShare',
      desc: '',
      args: [value, percent],
    );
  }

  /// `Direct {value} · {percent}`
  String directShare(Object value, Object percent) {
    return Intl.message(
      'Direct $value · $percent',
      name: 'directShare',
      desc: '',
      args: [value, percent],
    );
  }

  /// `{count} min`
  String durationMinutes(Object count) {
    return Intl.message(
      '$count min',
      name: 'durationMinutes',
      desc: '',
      args: [count],
    );
  }

  /// `{hours} h {minutes} min`
  String durationHours(Object hours, Object minutes) {
    return Intl.message(
      '$hours h $minutes min',
      name: 'durationHours',
      desc: '',
      args: [hours, minutes],
    );
  }

  /// `{days} d {hours} h`
  String durationDays(Object days, Object hours) {
    return Intl.message(
      '$days d $hours h',
      name: 'durationDays',
      desc: '',
      args: [days, hours],
    );
  }

  /// `Peak {hour}:00 · {value}`
  String trafficPeakLine(Object hour, Object value) {
    return Intl.message(
      'Peak $hour:00 · $value',
      name: 'trafficPeakLine',
      desc: '',
      args: [hour, value],
    );
  }

  /// `Peak {date} · {value}`
  String trafficPeakDateLine(Object date, Object value) {
    return Intl.message(
      'Peak $date · $value',
      name: 'trafficPeakDateLine',
      desc: '',
      args: [date, value],
    );
  }

  /// `{percent} of hit traffic · {count}`
  String ruleHitShare(Object percent, Object count) {
    return Intl.message(
      '$percent of hit traffic · $count',
      name: 'ruleHitShare',
      desc: '',
      args: [percent, count],
    );
  }

  /// `{count} rules hit`
  String ruleHitCount(Object count) {
    return Intl.message(
      '$count rules hit',
      name: 'ruleHitCount',
      desc: '',
      args: [count],
    );
  }

  /// `{count} · ↑ {upload} ↓ {download}`
  String ruleHitDetail(Object count, Object upload, Object download) {
    return Intl.message(
      '$count · ↑ $upload ↓ $download',
      name: 'ruleHitDetail',
      desc: '',
      args: [count, upload, download],
    );
  }

  /// `{percent} · ↑ {upload} ↓ {download}`
  String rankDetail(Object percent, Object upload, Object download) {
    return Intl.message(
      '$percent · ↑ $upload ↓ $download',
      name: 'rankDetail',
      desc: '',
      args: [percent, upload, download],
    );
  }

  /// `Connection test`
  String get speedTest {
    return Intl.message(
      'Connection test',
      name: 'speedTest',
      desc: '',
      args: [],
    );
  }

  /// `Ready`
  String get speedTestReady {
    return Intl.message('Ready', name: 'speedTestReady', desc: '', args: []);
  }

  /// `Testing`
  String get speedTestTesting {
    return Intl.message(
      'Testing',
      name: 'speedTestTesting',
      desc: '',
      args: [],
    );
  }

  /// `Start test`
  String get speedTestStart {
    return Intl.message(
      'Start test',
      name: 'speedTestStart',
      desc: '',
      args: [],
    );
  }

  /// `Stop`
  String get speedTestStop {
    return Intl.message('Stop', name: 'speedTestStop', desc: '', args: []);
  }

  /// `Result`
  String get speedTestResult {
    return Intl.message('Result', name: 'speedTestResult', desc: '', args: []);
  }

  /// `Test failed`
  String get speedTestFailed {
    return Intl.message(
      'Test failed',
      name: 'speedTestFailed',
      desc: '',
      args: [],
    );
  }

  /// `Test route`
  String get speedTestRoute {
    return Intl.message(
      'Test route',
      name: 'speedTestRoute',
      desc: '',
      args: [],
    );
  }

  /// `System route`
  String get speedTestSystemRoute {
    return Intl.message(
      'System route',
      name: 'speedTestSystemRoute',
      desc: '',
      args: [],
    );
  }

  /// `Mbps`
  String get speedTestMbps {
    return Intl.message('Mbps', name: 'speedTestMbps', desc: '', args: []);
  }

  /// `ms`
  String get speedTestMs {
    return Intl.message('ms', name: 'speedTestMs', desc: '', args: []);
  }

  /// `Provider`
  String get speedTestProvider {
    return Intl.message(
      'Provider',
      name: 'speedTestProvider',
      desc: '',
      args: [],
    );
  }

  /// `Testing download`
  String get speedTestDownloading {
    return Intl.message(
      'Testing download',
      name: 'speedTestDownloading',
      desc: '',
      args: [],
    );
  }

  /// `Testing upload`
  String get speedTestUploading {
    return Intl.message(
      'Testing upload',
      name: 'speedTestUploading',
      desc: '',
      args: [],
    );
  }

  /// `Measuring latency`
  String get speedTestPinging {
    return Intl.message(
      'Measuring latency',
      name: 'speedTestPinging',
      desc: '',
      args: [],
    );
  }

  /// `Auto routing`
  String get rcxTitle {
    return Intl.message('Auto routing', name: 'rcxTitle', desc: '', args: []);
  }

  /// `Use scripted selection`
  String get rcxMakeSmart {
    return Intl.message(
      'Use scripted selection',
      name: 'rcxMakeSmart',
      desc: '',
      args: [],
    );
  }

  /// `The selected behaviour determines how this group picks a server.`
  String get rcxMakeSmartHint {
    return Intl.message(
      'The selected behaviour determines how this group picks a server.',
      name: 'rcxMakeSmartHint',
      desc: '',
      args: [],
    );
  }

  /// `Remove scripted selection`
  String get rcxTurnOff {
    return Intl.message(
      'Remove scripted selection',
      name: 'rcxTurnOff',
      desc: '',
      args: [],
    );
  }

  /// `Change server`
  String get rcxChangeServer {
    return Intl.message(
      'Change server',
      name: 'rcxChangeServer',
      desc: '',
      args: [],
    );
  }

  /// `Back to auto`
  String get rcxBackToAuto {
    return Intl.message(
      'Back to auto',
      name: 'rcxBackToAuto',
      desc: '',
      args: [],
    );
  }

  /// `Control`
  String get rcxControl {
    return Intl.message('Control', name: 'rcxControl', desc: '', args: []);
  }

  /// `Auto`
  String get rcxModeAuto {
    return Intl.message('Auto', name: 'rcxModeAuto', desc: '', args: []);
  }

  /// `Picks the best working server in the server order and switches when it fails.`
  String get rcxModeAutoHint {
    return Intl.message(
      'Picks the best working server in the server order and switches when it fails.',
      name: 'rcxModeAutoHint',
      desc: '',
      args: [],
    );
  }

  /// `Manual`
  String get rcxModeManual {
    return Intl.message('Manual', name: 'rcxModeManual', desc: '', args: []);
  }

  /// `The group stays on the server you pick in Proxies.`
  String get rcxModeManualHint {
    return Intl.message(
      'The group stays on the server you pick in Proxies.',
      name: 'rcxModeManualHint',
      desc: '',
      args: [],
    );
  }

  /// `Pinned: {node}`
  String rcxPinned(String node) {
    return Intl.message(
      'Pinned: $node',
      name: 'rcxPinned',
      desc: '',
      args: [node],
    );
  }

  /// `Pinned`
  String get rcxPinnedLabel {
    return Intl.message('Pinned', name: 'rcxPinnedLabel', desc: '', args: []);
  }

  /// `Behaviour`
  String get rcxProfile {
    return Intl.message('Behaviour', name: 'rcxProfile', desc: '', args: []);
  }

  /// `Built-in`
  String get rcxSourceBuiltin {
    return Intl.message(
      'Built-in',
      name: 'rcxSourceBuiltin',
      desc: '',
      args: [],
    );
  }

  /// `From provider`
  String get rcxSourceProvider {
    return Intl.message(
      'From provider',
      name: 'rcxSourceProvider',
      desc: '',
      args: [],
    );
  }

  /// `Mine`
  String get rcxSourceUser {
    return Intl.message('Mine', name: 'rcxSourceUser', desc: '', args: []);
  }

  /// `Simple`
  String get rcxLevelSimple {
    return Intl.message('Simple', name: 'rcxLevelSimple', desc: '', args: []);
  }

  /// `Advanced`
  String get rcxLevelAdvanced {
    return Intl.message(
      'Advanced',
      name: 'rcxLevelAdvanced',
      desc: '',
      args: [],
    );
  }

  /// `Servers`
  String get rcxServers {
    return Intl.message('Servers', name: 'rcxServers', desc: '', args: []);
  }

  /// `Name pattern`
  String get rcxServersPattern {
    return Intl.message(
      'Name pattern',
      name: 'rcxServersPattern',
      desc: '',
      args: [],
    );
  }

  /// `{count} of {total} match`
  String rcxServersMatch(int count, int total) {
    return Intl.message(
      '$count of $total match',
      name: 'rcxServersMatch',
      desc: '',
      args: [count, total],
    );
  }

  /// `The pattern is not a valid regular expression`
  String get rcxPatternInvalid {
    return Intl.message(
      'The pattern is not a valid regular expression',
      name: 'rcxPatternInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Switching`
  String get rcxSwitching {
    return Intl.message('Switching', name: 'rcxSwitching', desc: '', args: []);
  }

  /// `Rarely`
  String get rcxFeelCalm {
    return Intl.message('Rarely', name: 'rcxFeelCalm', desc: '', args: []);
  }

  /// `Often`
  String get rcxFeelEager {
    return Intl.message('Often', name: 'rcxFeelEager', desc: '', args: []);
  }

  /// `Balanced`
  String get rcxBalanced {
    return Intl.message('Balanced', name: 'rcxBalanced', desc: '', args: []);
  }

  /// `Check frequency`
  String get rcxChecks {
    return Intl.message(
      'Check frequency',
      name: 'rcxChecks',
      desc: '',
      args: [],
    );
  }

  /// `Economical`
  String get rcxEnergyEco {
    return Intl.message('Economical', name: 'rcxEnergyEco', desc: '', args: []);
  }

  /// `Precise`
  String get rcxEnergyPrecise {
    return Intl.message(
      'Precise',
      name: 'rcxEnergyPrecise',
      desc: '',
      args: [],
    );
  }

  /// `Checks today: {requests} · {used} of {cap}`
  String rcxEnergyToday(int requests, String used, String cap) {
    return Intl.message(
      'Checks today: $requests · $used of $cap',
      name: 'rcxEnergyToday',
      desc: '',
      args: [requests, used, cap],
    );
  }

  /// `Why this server`
  String get rcxWhy {
    return Intl.message('Why this server', name: 'rcxWhy', desc: '', args: []);
  }

  /// `History`
  String get rcxHistory {
    return Intl.message('History', name: 'rcxHistory', desc: '', args: []);
  }

  /// `Working`
  String get rcxHealthAlive {
    return Intl.message('Working', name: 'rcxHealthAlive', desc: '', args: []);
  }

  /// `Worked before`
  String get rcxHealthStale {
    return Intl.message(
      'Worked before',
      name: 'rcxHealthStale',
      desc: '',
      args: [],
    );
  }

  /// `Not checked`
  String get rcxHealthUnknown {
    return Intl.message(
      'Not checked',
      name: 'rcxHealthUnknown',
      desc: '',
      args: [],
    );
  }

  /// `Not working`
  String get rcxHealthDead {
    return Intl.message(
      'Not working',
      name: 'rcxHealthDead',
      desc: '',
      args: [],
    );
  }

  /// `Controlled manually`
  String get rcxReasonManual {
    return Intl.message(
      'Controlled manually',
      name: 'rcxReasonManual',
      desc: '',
      args: [],
    );
  }

  /// `Holding the pinned server`
  String get rcxReasonHoldPinned {
    return Intl.message(
      'Holding the pinned server',
      name: 'rcxReasonHoldPinned',
      desc: '',
      args: [],
    );
  }

  /// `Switched to the pinned server {node}`
  String rcxReasonSwitchPinned(String node) {
    return Intl.message(
      'Switched to the pinned server $node',
      name: 'rcxReasonSwitchPinned',
      desc: '',
      args: [node],
    );
  }

  /// `No working server in the pool; holding the current one`
  String get rcxReasonStranded {
    return Intl.message(
      'No working server in the pool; holding the current one',
      name: 'rcxReasonStranded',
      desc: '',
      args: [],
    );
  }

  /// `No working server; fell back to {node}`
  String rcxReasonSwitchStranded(String node) {
    return Intl.message(
      'No working server; fell back to $node',
      name: 'rcxReasonSwitchStranded',
      desc: '',
      args: [node],
    );
  }

  /// `Selected the best available server`
  String get rcxReasonInitial {
    return Intl.message(
      'Selected the best available server',
      name: 'rcxReasonInitial',
      desc: '',
      args: [],
    );
  }

  /// `Changed server; {from} is skipped for 15 minutes`
  String rcxReasonChangeServer(String from) {
    return Intl.message(
      'Changed server; $from is skipped for 15 minutes',
      name: 'rcxReasonChangeServer',
      desc: '',
      args: [from],
    );
  }

  /// `{from} stopped working; switched to the best standby`
  String rcxReasonFailover(String from) {
    return Intl.message(
      '$from stopped working; switched to the best standby',
      name: 'rcxReasonFailover',
      desc: '',
      args: [from],
    );
  }

  /// `{from} is no longer in the pool`
  String rcxReasonOutOfPool(String from) {
    return Intl.message(
      '$from is no longer in the pool',
      name: 'rcxReasonOutOfPool',
      desc: '',
      args: [from],
    );
  }

  /// `No other working server to change to`
  String get rcxReasonNoAlternative {
    return Intl.message(
      'No other working server to change to',
      name: 'rcxReasonNoAlternative',
      desc: '',
      args: [],
    );
  }

  /// `This is the best server`
  String get rcxReasonBest {
    return Intl.message(
      'This is the best server',
      name: 'rcxReasonBest',
      desc: '',
      args: [],
    );
  }

  /// `Checking a better candidate`
  String get rcxReasonChecking {
    return Intl.message(
      'Checking a better candidate',
      name: 'rcxReasonChecking',
      desc: '',
      args: [],
    );
  }

  /// `Working; kept until it fails`
  String get rcxReasonWorking {
    return Intl.message(
      'Working; kept until it fails',
      name: 'rcxReasonWorking',
      desc: '',
      args: [],
    );
  }

  /// `Switched recently; holding before the next change`
  String get rcxReasonDwell {
    return Intl.message(
      'Switched recently; holding before the next change',
      name: 'rcxReasonDwell',
      desc: '',
      args: [],
    );
  }

  /// `Switch limit reached ({limit} per hour)`
  String rcxReasonFlapLimit(int limit) {
    return Intl.message(
      'Switch limit reached ($limit per hour)',
      name: 'rcxReasonFlapLimit',
      desc: '',
      args: [limit],
    );
  }

  /// `A faster server needs another measurement`
  String get rcxReasonConfirming {
    return Intl.message(
      'A faster server needs another measurement',
      name: 'rcxReasonConfirming',
      desc: '',
      args: [],
    );
  }

  /// `Moved to a server in “{tier}”`
  String rcxReasonBetterTier(String tier) {
    return Intl.message(
      'Moved to a server in “$tier”',
      name: 'rcxReasonBetterTier',
      desc: '',
      args: [tier],
    );
  }

  /// `Switched from {from}: {gain} ms faster`
  String rcxReasonFaster(String from, int gain) {
    return Intl.message(
      'Switched from $from: $gain ms faster',
      name: 'rcxReasonFaster',
      desc: '',
      args: [from, gain],
    );
  }

  /// `Could not select the server`
  String get rcxReasonSelectFailed {
    return Intl.message(
      'Could not select the server',
      name: 'rcxReasonSelectFailed',
      desc: '',
      args: [],
    );
  }

  /// `Will switch to {node} once a check confirms it`
  String rcxUntilCheck(String node) {
    return Intl.message(
      'Will switch to $node once a check confirms it',
      name: 'rcxUntilCheck',
      desc: '',
      args: [node],
    );
  }

  /// `May switch to {node} in {minutes} min`
  String rcxUntilDwell(String node, int minutes) {
    return Intl.message(
      'May switch to $node in $minutes min',
      name: 'rcxUntilDwell',
      desc: '',
      args: [node, minutes],
    );
  }

  /// `Will switch to {node} if it stays {gain} ms faster`
  String rcxUntilConfirm(String node, int gain) {
    return Intl.message(
      'Will switch to $node if it stays $gain ms faster',
      name: 'rcxUntilConfirm',
      desc: '',
      args: [node, gain],
    );
  }

  /// `Not in the pool`
  String get rcxExcludedNoMatch {
    return Intl.message(
      'Not in the pool',
      name: 'rcxExcludedNoMatch',
      desc: '',
      args: [],
    );
  }

  /// `Excluded by the behaviour`
  String get rcxExcludedByProfile {
    return Intl.message(
      'Excluded by the behaviour',
      name: 'rcxExcludedByProfile',
      desc: '',
      args: [],
    );
  }

  /// `Not a server`
  String get rcxExcludedUnroutable {
    return Intl.message(
      'Not a server',
      name: 'rcxExcludedUnroutable',
      desc: '',
      args: [],
    );
  }

  /// `Skipped after “Change server”`
  String get rcxExcludedCooldown {
    return Intl.message(
      'Skipped after “Change server”',
      name: 'rcxExcludedCooldown',
      desc: '',
      args: [],
    );
  }

  /// `Matches no preference`
  String get rcxExcludedNoTier {
    return Intl.message(
      'Matches no preference',
      name: 'rcxExcludedNoTier',
      desc: '',
      args: [],
    );
  }

  /// `Behaviour {profile} was not found; the default is used`
  String rcxProblemProfileMissing(String profile) {
    return Intl.message(
      'Behaviour $profile was not found; the default is used',
      name: 'rcxProblemProfileMissing',
      desc: '',
      args: [profile],
    );
  }

  /// `Behaviour error: {error}`
  String rcxProblemProfileInvalid(String error) {
    return Intl.message(
      'Behaviour error: $error',
      name: 'rcxProblemProfileInvalid',
      desc: '',
      args: [error],
    );
  }

  /// `This group is not a selector in the current config`
  String get rcxProblemGroupUnavailable {
    return Intl.message(
      'This group is not a selector in the current config',
      name: 'rcxProblemGroupUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `The group has no servers`
  String get rcxProblemGroupEmpty {
    return Intl.message(
      'The group has no servers',
      name: 'rcxProblemGroupEmpty',
      desc: '',
      args: [],
    );
  }

  /// `The network looks down; no server is blamed`
  String get rcxReasonNetworkSuspect {
    return Intl.message(
      'The network looks down; no server is blamed',
      name: 'rcxReasonNetworkSuspect',
      desc: '',
      args: [],
    );
  }

  /// `Network changed`
  String get rcxReasonNetworkChanged {
    return Intl.message(
      'Network changed',
      name: 'rcxReasonNetworkChanged',
      desc: '',
      args: [],
    );
  }

  /// `{node} stopped working`
  String rcxJournalFailure(String node) {
    return Intl.message(
      '$node stopped working',
      name: 'rcxJournalFailure',
      desc: '',
      args: [node],
    );
  }

  /// `Routing state could not be saved: {error}`
  String rcxProblemStoreFailed(String error) {
    return Intl.message(
      'Routing state could not be saved: $error',
      name: 'rcxProblemStoreFailed',
      desc: '',
      args: [error],
    );
  }

  /// `Choose from`
  String get rcxChangeTo {
    return Intl.message('Choose from', name: 'rcxChangeTo', desc: '', args: []);
  }

  /// `Any`
  String get rcxAnyServer {
    return Intl.message('Any', name: 'rcxAnyServer', desc: '', args: []);
  }

  /// `Network: {kind}`
  String rcxNetwork(String kind) {
    return Intl.message(
      'Network: $kind',
      name: 'rcxNetwork',
      desc: '',
      args: [kind],
    );
  }

  /// `open internet`
  String get rcxKindOpen {
    return Intl.message(
      'open internet',
      name: 'rcxKindOpen',
      desc: '',
      args: [],
    );
  }

  /// `whitelists only`
  String get rcxKindWhitelist {
    return Intl.message(
      'whitelists only',
      name: 'rcxKindWhitelist',
      desc: '',
      args: [],
    );
  }

  /// `sign-in page`
  String get rcxKindPortal {
    return Intl.message(
      'sign-in page',
      name: 'rcxKindPortal',
      desc: '',
      args: [],
    );
  }

  /// `checking`
  String get rcxKindChecking {
    return Intl.message(
      'checking',
      name: 'rcxKindChecking',
      desc: '',
      args: [],
    );
  }

  /// `Paused while the network is “{kind}”: nothing is checked or switched`
  String rcxReasonPaused(String kind) {
    return Intl.message(
      'Paused while the network is “$kind”: nothing is checked or switched',
      name: 'rcxReasonPaused',
      desc: '',
      args: [kind],
    );
  }

  /// `Not checked yet`
  String get rcxExcludedPending {
    return Intl.message(
      'Not checked yet',
      name: 'rcxExcludedPending',
      desc: '',
      args: [],
    );
  }

  /// `may reach “{tier}” after a check`
  String rcxPendingTier(String tier) {
    return Intl.message(
      'may reach “$tier” after a check',
      name: 'rcxPendingTier',
      desc: '',
      args: [tier],
    );
  }

  /// `opens blocked`
  String get rcxCheckOpen {
    return Intl.message(
      'opens blocked',
      name: 'rcxCheckOpen',
      desc: '',
      args: [],
    );
  }

  /// `exit {country}`
  String rcxExit(String country) {
    return Intl.message(
      'exit $country',
      name: 'rcxExit',
      desc: '',
      args: [country],
    );
  }

  /// `Direct sites now go through this group`
  String get rcxReasonSplitOn {
    return Intl.message(
      'Direct sites now go through this group',
      name: 'rcxReasonSplitOn',
      desc: '',
      args: [],
    );
  }

  /// `Direct sites go direct again`
  String get rcxReasonSplitOff {
    return Intl.message(
      'Direct sites go direct again',
      name: 'rcxReasonSplitOff',
      desc: '',
      args: [],
    );
  }

  /// `Direct sites through this group`
  String get rcxDirectSplit {
    return Intl.message(
      'Direct sites through this group',
      name: 'rcxDirectSplit',
      desc: '',
      args: [],
    );
  }

  /// `When sites your rules send direct stop opening, they go through this group. Local addresses always stay direct.`
  String get rcxDirectSplitHint {
    return Intl.message(
      'When sites your rules send direct stop opening, they go through this group. Local addresses always stay direct.',
      name: 'rcxDirectSplitHint',
      desc: '',
      args: [],
    );
  }

  /// `On now`
  String get rcxDirectSplitActive {
    return Intl.message(
      'On now',
      name: 'rcxDirectSplitActive',
      desc: '',
      args: [],
    );
  }

  /// `Ready: direct sites still open`
  String get rcxDirectSplitStandby {
    return Intl.message(
      'Ready: direct sites still open',
      name: 'rcxDirectSplitStandby',
      desc: '',
      args: [],
    );
  }

  /// `Add tag`
  String get rcxAddTag {
    return Intl.message(
      'Add tag',
      name: 'rcxAddTag',
      desc: 'Row: add a named server filter (tag) to a routing profile',
      args: [],
    );
  }

  /// `Advanced`
  String get rcxAdvanced {
    return Intl.message(
      'Advanced',
      name: 'rcxAdvanced',
      desc: 'Section title for advanced profile parts edited as YAML',
      args: [],
    );
  }

  /// `Based on`
  String get rcxBasedOn {
    return Intl.message(
      'Based on',
      name: 'rcxBasedOn',
      desc: 'Row: the profile this one extends',
      args: [],
    );
  }

  /// `Behaviour`
  String get rcxBehaviour {
    return Intl.message(
      'Behaviour',
      name: 'rcxBehaviour',
      desc: 'Section title: switching, checks, no-candidate behaviour',
      args: [],
    );
  }

  /// `Bring changes over`
  String get rcxBringChanges {
    return Intl.message(
      'Bring changes over',
      name: 'rcxBringChanges',
      desc: 'Action: merge changes of the source profile into the user\'s copy',
      args: [],
    );
  }

  /// `Your own edits stay as they are`
  String get rcxBringChangesHint {
    return Intl.message(
      'Your own edits stay as they are',
      name: 'rcxBringChangesHint',
      desc: 'Subtitle of bring changes over',
      args: [],
    );
  }

  /// `Would pick {pick} instead of {now}`
  String rcxCheckDifferent(String pick, String now) {
    return Intl.message(
      'Would pick $pick instead of $now',
      name: 'rcxCheckDifferent',
      desc: 'Simulation result',
      args: [pick, now],
    );
  }

  /// `Would find no server`
  String get rcxCheckNone {
    return Intl.message(
      'Would find no server',
      name: 'rcxCheckNone',
      desc: 'Simulation result',
      args: [],
    );
  }

  /// `What it picks in {group}`
  String rcxCheckOn(String group) {
    return Intl.message(
      'What it picks in $group',
      name: 'rcxCheckOn',
      desc: 'Section title: simulation of the profile on a proxy group',
      args: [group],
    );
  }

  /// `Would keep {pick}`
  String rcxCheckSame(String pick) {
    return Intl.message(
      'Would keep $pick',
      name: 'rcxCheckSame',
      desc: 'Simulation result',
      args: [pick],
    );
  }

  /// `Add condition`
  String get rcxCondAdd {
    return Intl.message(
      'Add condition',
      name: 'rcxCondAdd',
      desc: 'Row/title',
      args: [],
    );
  }

  /// `All conditions`
  String get rcxCondAll {
    return Intl.message(
      'All conditions',
      name: 'rcxCondAll',
      desc: 'Join choice: all clauses must hold',
      args: [],
    );
  }

  /// `Always`
  String get rcxCondAlways {
    return Intl.message(
      'Always',
      name: 'rcxCondAlways',
      desc: 'Empty network condition means always',
      args: [],
    );
  }

  /// `Any condition`
  String get rcxCondAny {
    return Intl.message(
      'Any condition',
      name: 'rcxCondAny',
      desc: 'Join choice: one clause is enough',
      args: [],
    );
  }

  /// `Any server`
  String get rcxCondAnyServer {
    return Intl.message(
      'Any server',
      name: 'rcxCondAnyServer',
      desc: 'Empty server condition means any server',
      args: [],
    );
  }

  /// `Field`
  String get rcxCondField {
    return Intl.message(
      'Field',
      name: 'rcxCondField',
      desc: 'Row: which attribute a clause tests',
      args: [],
    );
  }

  /// `Ignore case`
  String get rcxCondIgnoreCase {
    return Intl.message(
      'Ignore case',
      name: 'rcxCondIgnoreCase',
      desc: 'Switch for pattern matching',
      args: [],
    );
  }

  /// `Match`
  String get rcxCondMatch {
    return Intl.message(
      'Match',
      name: 'rcxCondMatch',
      desc: 'Section title: how clauses combine',
      args: [],
    );
  }

  /// `None declared`
  String get rcxCondNoNames {
    return Intl.message(
      'None declared',
      name: 'rcxCondNoNames',
      desc: 'Value when the profile declares no tags/checks/diagnostics',
      args: [],
    );
  }

  /// `not`
  String get rcxCondNotPrefix {
    return Intl.message(
      'not',
      name: 'rcxCondNotPrefix',
      desc:
          'Lowercase word placed before a negated clause, e.g. \'not Exit country is RU\'',
      args: [],
    );
  }

  /// `Operator`
  String get rcxCondOp {
    return Intl.message(
      'Operator',
      name: 'rcxCondOp',
      desc: 'Row: comparison operator',
      args: [],
    );
  }

  /// `Pattern`
  String get rcxCondPattern {
    return Intl.message(
      'Pattern',
      name: 'rcxCondPattern',
      desc: 'Row: regular expression',
      args: [],
    );
  }

  /// `As text`
  String get rcxCondText {
    return Intl.message(
      'As text',
      name: 'rcxCondText',
      desc: 'Section title: the condition in the profile language',
      args: [],
    );
  }

  /// `This condition nests groups, so it is edited as text.`
  String get rcxCondTooComplex {
    return Intl.message(
      'This condition nests groups, so it is edited as text.',
      name: 'rcxCondTooComplex',
      desc: 'Shown instead of the clause list',
      args: [],
    );
  }

  /// `Value`
  String get rcxCondValue {
    return Intl.message('Value', name: 'rcxCondValue', desc: 'Row', args: []);
  }

  /// `Values, comma-separated`
  String get rcxCondValues {
    return Intl.message(
      'Values, comma-separated',
      name: 'rcxCondValues',
      desc: 'Row',
      args: [],
    );
  }

  /// `Allow`
  String get rcxConsentAllow {
    return Intl.message(
      'Allow',
      name: 'rcxConsentAllow',
      desc: 'Button: allow the profile to contact the listed hosts',
      args: [],
    );
  }

  /// `“{profile}” wants to check these sites`
  String rcxConsentAsk(String profile) {
    return Intl.message(
      '“$profile” wants to check these sites',
      name: 'rcxConsentAsk',
      desc: 'Consent prompt',
      args: [profile],
    );
  }

  /// `Until you allow it, the group runs the Simple behaviour. The sites are contacted only through your servers or to test the network.`
  String get rcxConsentHint {
    return Intl.message(
      'Until you allow it, the group runs the Simple behaviour. The sites are contacted only through your servers or to test the network.',
      name: 'rcxConsentHint',
      desc: 'Footer of consent section',
      args: [],
    );
  }

  /// `Permission needed`
  String get rcxConsentTitle {
    return Intl.message(
      'Permission needed',
      name: 'rcxConsentTitle',
      desc: 'Section title',
      args: [],
    );
  }

  /// `Sites contacted`
  String get rcxContacts {
    return Intl.message(
      'Sites contacted',
      name: 'rcxContacts',
      desc: 'Section title: hosts the profile makes the app contact',
      args: [],
    );
  }

  /// `Third-party sites belong neither to your provider nor to the built-in behaviours.`
  String get rcxContactsHint {
    return Intl.message(
      'Third-party sites belong neither to your provider nor to the built-in behaviours.',
      name: 'rcxContactsHint',
      desc: 'Footer',
      args: [],
    );
  }

  /// `Delete “{profile}”?`
  String rcxDeleteProfile(String profile) {
    return Intl.message(
      'Delete “$profile”?',
      name: 'rcxDeleteProfile',
      desc: 'Confirmation',
      args: [profile],
    );
  }

  /// `Edit a copy`
  String get rcxDuplicate {
    return Intl.message(
      'Edit a copy',
      name: 'rcxDuplicate',
      desc: 'Menu item',
      args: [],
    );
  }

  /// `Export`
  String get rcxExport {
    return Intl.message(
      'Export',
      name: 'rcxExport',
      desc: 'Menu item / sheet title',
      args: [],
    );
  }

  /// `Working`
  String get rcxFieldAlive {
    return Intl.message(
      'Working',
      name: 'rcxFieldAlive',
      desc: 'Condition field: server is alive',
      args: [],
    );
  }

  /// `In use`
  String get rcxFieldCurrent {
    return Intl.message(
      'In use',
      name: 'rcxFieldCurrent',
      desc: 'Condition field: the server in use now',
      args: [],
    );
  }

  /// `Not working`
  String get rcxFieldDead {
    return Intl.message(
      'Not working',
      name: 'rcxFieldDead',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Network diagnostic`
  String get rcxFieldDiag {
    return Intl.message(
      'Network diagnostic',
      name: 'rcxFieldDiag',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Entry country`
  String get rcxFieldEntry {
    return Intl.message(
      'Entry country',
      name: 'rcxFieldEntry',
      desc: 'Condition field: country of the server address',
      args: [],
    );
  }

  /// `Exit country`
  String get rcxFieldExit {
    return Intl.message(
      'Exit country',
      name: 'rcxFieldExit',
      desc: 'Condition field: verified country traffic exits in',
      args: [],
    );
  }

  /// `Fails check`
  String get rcxFieldFails {
    return Intl.message(
      'Fails check',
      name: 'rcxFieldFails',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Network kind`
  String get rcxFieldKind {
    return Intl.message(
      'Network kind',
      name: 'rcxFieldKind',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Latency, ms`
  String get rcxFieldLatency {
    return Intl.message(
      'Latency, ms',
      name: 'rcxFieldLatency',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Measured`
  String get rcxFieldMeasured {
    return Intl.message(
      'Measured',
      name: 'rcxFieldMeasured',
      desc: 'Condition field: has a latency sample',
      args: [],
    );
  }

  /// `Metered network`
  String get rcxFieldMetered {
    return Intl.message(
      'Metered network',
      name: 'rcxFieldMetered',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Name`
  String get rcxFieldName {
    return Intl.message(
      'Name',
      name: 'rcxFieldName',
      desc: 'Condition field: server name',
      args: [],
    );
  }

  /// `Passes check`
  String get rcxFieldPasses {
    return Intl.message(
      'Passes check',
      name: 'rcxFieldPasses',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Sign-in page`
  String get rcxFieldPortal {
    return Intl.message(
      'Sign-in page',
      name: 'rcxFieldPortal',
      desc: 'Condition field: captive portal network',
      args: [],
    );
  }

  /// `Provider`
  String get rcxFieldProvider {
    return Intl.message(
      'Provider',
      name: 'rcxFieldProvider',
      desc: 'Condition field: proxy provider name',
      args: [],
    );
  }

  /// `Server address`
  String get rcxFieldServer {
    return Intl.message(
      'Server address',
      name: 'rcxFieldServer',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Tag`
  String get rcxFieldTag {
    return Intl.message(
      'Tag',
      name: 'rcxFieldTag',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Connection type`
  String get rcxFieldTransport {
    return Intl.message(
      'Connection type',
      name: 'rcxFieldTransport',
      desc: 'Condition field: wifi, cellular, ethernet',
      args: [],
    );
  }

  /// `Protocol`
  String get rcxFieldType {
    return Intl.message(
      'Protocol',
      name: 'rcxFieldType',
      desc: 'Condition field: proxy type',
      args: [],
    );
  }

  /// `Supports UDP`
  String get rcxFieldUdp {
    return Intl.message(
      'Supports UDP',
      name: 'rcxFieldUdp',
      desc: 'Condition field',
      args: [],
    );
  }

  /// `Earlier versions`
  String get rcxHistoryVersions {
    return Intl.message(
      'Earlier versions',
      name: 'rcxHistoryVersions',
      desc: 'Menu item / sheet title',
      args: [],
    );
  }

  /// `Add to my library`
  String get rcxImportAdd {
    return Intl.message(
      'Add to my library',
      name: 'rcxImportAdd',
      desc: 'Confirm button',
      args: [],
    );
  }

  /// `Start the app's core to check this file.`
  String get rcxImportNeedsCore {
    return Intl.message(
      'Start the app\'s core to check this file.',
      name: 'rcxImportNeedsCore',
      desc: 'Error',
      args: [],
    );
  }

  /// `Import auto routing`
  String get rcxImportTitle {
    return Intl.message(
      'Import auto routing',
      name: 'rcxImportTitle',
      desc: 'Page title',
      args: [],
    );
  }

  /// `Added “{profile}”`
  String rcxImported(String profile) {
    return Intl.message(
      'Added “$profile”',
      name: 'rcxImported',
      desc: 'Toast',
      args: [profile],
    );
  }

  /// `Fallback`
  String get rcxLastResort {
    return Intl.message(
      'Fallback',
      name: 'rcxLastResort',
      desc: 'Switch/label: tier used only when better tiers are empty',
      args: [],
    );
  }

  /// `Complexity`
  String get rcxLevel {
    return Intl.message(
      'Complexity',
      name: 'rcxLevel',
      desc: 'Row: simple or advanced',
      args: [],
    );
  }

  /// `Line {line}: {text}`
  String rcxLine(int line, String text) {
    return Intl.message(
      'Line $line: $text',
      name: 'rcxLine',
      desc: 'Error with line number',
      args: [line, text],
    );
  }

  /// `Check {check} is never used, so it never runs`
  String rcxLintCheckUnused(String check) {
    return Intl.message(
      'Check $check is never used, so it never runs',
      name: 'rcxLintCheckUnused',
      desc: 'Lint warning',
      args: [check],
    );
  }

  /// `Contacts third-party sites: {hosts}`
  String rcxLintConsent(String hosts) {
    return Intl.message(
      'Contacts third-party sites: $hosts',
      name: 'rcxLintConsent',
      desc: 'Lint warning',
      args: [hosts],
    );
  }

  /// `No server of {group} passes the filter`
  String rcxLintPoolEmpty(String group) {
    return Intl.message(
      'No server of $group passes the filter',
      name: 'rcxLintPoolEmpty',
      desc: 'Lint warning',
      args: [group],
    );
  }

  /// `Tag {tag} is never used`
  String rcxLintTagUnused(String tag) {
    return Intl.message(
      'Tag $tag is never used',
      name: 'rcxLintTagUnused',
      desc: 'Lint warning',
      args: [tag],
    );
  }

  /// `No server of {group} is in “{tier}” right now`
  String rcxLintTierEmpty(String tier, String group) {
    return Intl.message(
      'No server of $group is in “$tier” right now',
      name: 'rcxLintTierEmpty',
      desc: 'Lint warning',
      args: [tier, group],
    );
  }

  /// `“{tier}” repeats the condition of “{after}”, so nothing lands in it`
  String rcxLintTierUnreachable(String tier, String after) {
    return Intl.message(
      '“$tier” repeats the condition of “$after”, so nothing lands in it',
      name: 'rcxLintTierUnreachable',
      desc: 'Lint warning',
      args: [tier, after],
    );
  }

  /// `Couldn't bring the changes over`
  String get rcxMergeFailed {
    return Intl.message(
      'Couldn\'t bring the changes over',
      name: 'rcxMergeFailed',
      desc: 'Toast',
      args: [],
    );
  }

  /// `Changes brought over`
  String get rcxMerged {
    return Intl.message(
      'Changes brought over',
      name: 'rcxMerged',
      desc: 'Toast',
      args: [],
    );
  }

  /// `Brought over; you changed these too, so yours were kept: {keys}`
  String rcxMergedConflicts(String keys) {
    return Intl.message(
      'Brought over; you changed these too, so yours were kept: $keys',
      name: 'rcxMergedConflicts',
      desc: 'Toast',
      args: [keys],
    );
  }

  /// `Needs your permission`
  String get rcxNeedsConsent {
    return Intl.message(
      'Needs your permission',
      name: 'rcxNeedsConsent',
      desc: 'Subtitle/reason',
      args: [],
    );
  }

  /// `New behaviour`
  String get rcxNewProfile {
    return Intl.message(
      'New behaviour',
      name: 'rcxNewProfile',
      desc: 'Row / default title',
      args: [],
    );
  }

  /// `fails`
  String get rcxOpFail {
    return Intl.message(
      'fails',
      name: 'rcxOpFail',
      desc: 'Operator: diagnostic fails',
      args: [],
    );
  }

  /// `is one of`
  String get rcxOpIn {
    return Intl.message(
      'is one of',
      name: 'rcxOpIn',
      desc: 'Operator',
      args: [],
    );
  }

  /// `is`
  String get rcxOpIs {
    return Intl.message('is', name: 'rcxOpIs', desc: 'Operator', args: []);
  }

  /// `is not`
  String get rcxOpIsNot {
    return Intl.message(
      'is not',
      name: 'rcxOpIsNot',
      desc: 'Operator',
      args: [],
    );
  }

  /// `matches`
  String get rcxOpMatches {
    return Intl.message(
      'matches',
      name: 'rcxOpMatches',
      desc: 'Operator: regex',
      args: [],
    );
  }

  /// `succeeds`
  String get rcxOpOk {
    return Intl.message(
      'succeeds',
      name: 'rcxOpOk',
      desc: 'Operator: diagnostic succeeds',
      args: [],
    );
  }

  /// `Leave out servers`
  String get rcxPoolExclude {
    return Intl.message(
      'Leave out servers',
      name: 'rcxPoolExclude',
      desc: 'Row: servers excluded from the pool',
      args: [],
    );
  }

  /// `Use only servers`
  String get rcxPoolInclude {
    return Intl.message(
      'Use only servers',
      name: 'rcxPoolInclude',
      desc: 'Row: servers included in the pool',
      args: [],
    );
  }

  /// `Name`
  String get rcxProfileName {
    return Intl.message(
      'Name',
      name: 'rcxProfileName',
      desc: 'Row: profile title',
      args: [],
    );
  }

  /// `The original changed`
  String get rcxSourceChanged {
    return Intl.message(
      'The original changed',
      name: 'rcxSourceChanged',
      desc: 'Section title',
      args: [],
    );
  }

  /// `What changed`
  String get rcxSourceChanges {
    return Intl.message(
      'What changed',
      name: 'rcxSourceChanges',
      desc: 'Row/page title: diff of the source',
      args: [],
    );
  }

  /// `When no server works`
  String get rcxStranded {
    return Intl.message(
      'When no server works',
      name: 'rcxStranded',
      desc: 'Row',
      args: [],
    );
  }

  /// `Direct`
  String get rcxStrandedDirect {
    return Intl.message(
      'Direct',
      name: 'rcxStrandedDirect',
      desc: 'Choice',
      args: [],
    );
  }

  /// `Keep current`
  String get rcxStrandedHold {
    return Intl.message(
      'Keep current',
      name: 'rcxStrandedHold',
      desc: 'Choice',
      args: [],
    );
  }

  /// `Tag name`
  String get rcxTagName {
    return Intl.message(
      'Tag name',
      name: 'rcxTagName',
      desc: 'Input label',
      args: [],
    );
  }

  /// `Latin letters, digits, - and _ only, up to 24`
  String get rcxTagNameInvalid {
    return Intl.message(
      'Latin letters, digits, - and _ only, up to 24',
      name: 'rcxTagNameInvalid',
      desc: 'Validation',
      args: [],
    );
  }

  /// `Tags`
  String get rcxTags {
    return Intl.message(
      'Tags',
      name: 'rcxTags',
      desc: 'Section title',
      args: [],
    );
  }

  /// `A tag names a set of servers once, for use in tiers as tag(name).`
  String get rcxTagsHint {
    return Intl.message(
      'A tag names a set of servers once, for use in tiers as tag(name).',
      name: 'rcxTagsHint',
      desc: 'Footer',
      args: [],
    );
  }

  /// `third party`
  String get rcxThirdParty {
    return Intl.message(
      'third party',
      name: 'rcxThirdParty',
      desc: 'Lowercase marker on a host',
      args: [],
    );
  }

  /// `Label`
  String get rcxTierLabel {
    return Intl.message('Label', name: 'rcxTierLabel', desc: 'Row', args: []);
  }

  /// `check {name}`
  String rcxUseCheck(String name) {
    return Intl.message(
      'check $name',
      name: 'rcxUseCheck',
      desc: 'Lowercase: endpoint used by a check',
      args: [name],
    );
  }

  /// `network diagnostic {name}`
  String rcxUseDiagnostic(String name) {
    return Intl.message(
      'network diagnostic $name',
      name: 'rcxUseDiagnostic',
      desc: 'Lowercase',
      args: [name],
    );
  }

  /// `exit-country check`
  String get rcxUseEcho {
    return Intl.message(
      'exit-country check',
      name: 'rcxUseEcho',
      desc: 'Lowercase',
      args: [],
    );
  }

  /// `Warnings`
  String get rcxWarnings {
    return Intl.message(
      'Warnings',
      name: 'rcxWarnings',
      desc: 'Section title',
      args: [],
    );
  }

  /// `YAML`
  String get rcxYaml {
    return Intl.message(
      'YAML',
      name: 'rcxYaml',
      desc: 'Action / page title',
      args: [],
    );
  }

  /// `Add group`
  String get rcxAddGroup {
    return Intl.message('Add group', name: 'rcxAddGroup', desc: '', args: []);
  }

  /// `Add network kind`
  String get rcxAddKind {
    return Intl.message(
      'Add network kind',
      name: 'rcxAddKind',
      desc: '',
      args: [],
    );
  }

  /// `Every group`
  String get rcxAllGroups {
    return Intl.message(
      'Every group',
      name: 'rcxAllGroups',
      desc: '',
      args: [],
    );
  }

  /// `Everything else`
  String get rcxMainGroup {
    return Intl.message(
      'Everything else',
      name: 'rcxMainGroup',
      desc: '',
      args: [],
    );
  }

  /// `Group`
  String get rcxCheckGroup {
    return Intl.message('Group', name: 'rcxCheckGroup', desc: '', args: []);
  }

  /// `Condition {number}`
  String rcxCondClause(int number) {
    return Intl.message(
      'Condition $number',
      name: 'rcxCondClause',
      desc: '',
      args: [number],
    );
  }

  /// `except {condition}`
  String rcxExcept(String condition) {
    return Intl.message(
      'except $condition',
      name: 'rcxExcept',
      desc: '',
      args: [condition],
    );
  }

  /// `The whole group goes through this member with no server search; pick a load balancer or a nested group to hand it everything.`
  String get rcxFixedHint {
    return Intl.message(
      'The whole group goes through this member with no server search; pick a load balancer or a nested group to hand it everything.',
      name: 'rcxFixedHint',
      desc: '',
      args: [],
    );
  }

  /// `Through {member}`
  String rcxFixedOn(String member) {
    return Intl.message(
      'Through $member',
      name: 'rcxFixedOn',
      desc: '',
      args: [member],
    );
  }

  /// `Behaviours`
  String get rcxGroupProfiles {
    return Intl.message(
      'Behaviours',
      name: 'rcxGroupProfiles',
      desc: '',
      args: [],
    );
  }

  /// `How a group picks its server. Tap one of yours to edit it, any other to edit a copy.`
  String get rcxGroupProfilesHint {
    return Intl.message(
      'How a group picks its server. Tap one of yours to edit it, any other to edit a copy.',
      name: 'rcxGroupProfilesHint',
      desc: '',
      args: [],
    );
  }

  /// `Mode {from} → {to}`
  String rcxJournalMode(String from, String to) {
    return Intl.message(
      'Mode $from → $to',
      name: 'rcxJournalMode',
      desc: '',
      args: [from, to],
    );
  }

  /// `On this network these replace the scenario's groups of the same name; the others work as on every network.`
  String get rcxKindGroupsHint {
    return Intl.message(
      'On this network these replace the scenario\'s groups of the same name; the others work as on every network.',
      name: 'rcxKindGroupsHint',
      desc: '',
      args: [],
    );
  }

  /// `Name`
  String get rcxKindName {
    return Intl.message('Name', name: 'rcxKindName', desc: '', args: []);
  }

  /// `Lowercase Latin letters, digits and dashes, up to 24`
  String get rcxKindNameInvalid {
    return Intl.message(
      'Lowercase Latin letters, digits and dashes, up to 24',
      name: 'rcxKindNameInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Recognized when`
  String get rcxKindWhen {
    return Intl.message(
      'Recognized when',
      name: 'rcxKindWhen',
      desc: '',
      args: [],
    );
  }

  /// `Kinds are tried top to bottom; the network gets the first that holds.`
  String get rcxKindWhenHint {
    return Intl.message(
      'Kinds are tried top to bottom; the network gets the first that holds.',
      name: 'rcxKindWhenHint',
      desc: '',
      args: [],
    );
  }

  /// `This config has no group {group}`
  String rcxLintGroupMissing(String group) {
    return Intl.message(
      'This config has no group $group',
      name: 'rcxLintGroupMissing',
      desc: '',
      args: [group],
    );
  }

  /// `Manage behaviours in Tools → Advanced configuration → Scripted groups.`
  String get rcxManageHint {
    return Intl.message(
      'Manage behaviours in Tools → Advanced configuration → Scripted groups.',
      name: 'rcxManageHint',
      desc: '',
      args: [],
    );
  }

  /// `Give the mode back to the scenario`
  String get rcxModeBackToAuto {
    return Intl.message(
      'Give the mode back to the scenario',
      name: 'rcxModeBackToAuto',
      desc: '',
      args: [],
    );
  }

  /// `The scenario sets the mode on this network`
  String get rcxModeByScenario {
    return Intl.message(
      'The scenario sets the mode on this network',
      name: 'rcxModeByScenario',
      desc: '',
      args: [],
    );
  }

  /// `Mode: {mode}`
  String rcxModeIs(String mode) {
    return Intl.message(
      'Mode: $mode',
      name: 'rcxModeIs',
      desc: '',
      args: [mode],
    );
  }

  /// `Don't change`
  String get rcxModeKeep {
    return Intl.message(
      'Don\'t change',
      name: 'rcxModeKeep',
      desc: '',
      args: [],
    );
  }

  /// `You chose the mode yourself; the scenario waits until you pick By scenario`
  String get rcxModeManualNow {
    return Intl.message(
      'You chose the mode yourself; the scenario waits until you pick By scenario',
      name: 'rcxModeManualNow',
      desc: '',
      args: [],
    );
  }

  /// `The mode is yours on this network`
  String get rcxModeYours {
    return Intl.message(
      'The mode is yours on this network',
      name: 'rcxModeYours',
      desc: '',
      args: [],
    );
  }

  /// `New scenario`
  String get rcxNewScenario {
    return Intl.message(
      'New scenario',
      name: 'rcxNewScenario',
      desc: '',
      args: [],
    );
  }

  /// `On this network`
  String get rcxOnThisNetwork {
    return Intl.message(
      'On this network',
      name: 'rcxOnThisNetwork',
      desc: '',
      args: [],
    );
  }

  /// `As set on the group`
  String get rcxOwnProfile {
    return Intl.message(
      'As set on the group',
      name: 'rcxOwnProfile',
      desc: '',
      args: [],
    );
  }

  /// `Member`
  String get rcxProgramMember {
    return Intl.message('Member', name: 'rcxProgramMember', desc: '', args: []);
  }

  /// `The scenario holds {node}`
  String rcxReasonFixed(String node) {
    return Intl.message(
      'The scenario holds $node',
      name: 'rcxReasonFixed',
      desc: '',
      args: [node],
    );
  }

  /// `{node} is not in this group`
  String rcxReasonFixedMissing(String node) {
    return Intl.message(
      '$node is not in this group',
      name: 'rcxReasonFixedMissing',
      desc: '',
      args: [node],
    );
  }

  /// `Not in use: mode {mode}`
  String rcxReasonIdle(String mode) {
    return Intl.message(
      'Not in use: mode $mode',
      name: 'rcxReasonIdle',
      desc: '',
      args: [mode],
    );
  }

  /// `The scenario moves to {node}`
  String rcxReasonSwitchFixed(String node) {
    return Intl.message(
      'The scenario moves to $node',
      name: 'rcxReasonSwitchFixed',
      desc: '',
      args: [node],
    );
  }

  /// `Scenario`
  String get rcxScenario {
    return Intl.message('Scenario', name: 'rcxScenario', desc: '', args: []);
  }

  /// `The scenario «{scenario}» drives this group now.`
  String rcxScenarioDrives(String scenario) {
    return Intl.message(
      'The scenario «$scenario» drives this group now.',
      name: 'rcxScenarioDrives',
      desc: '',
      args: [scenario],
    );
  }

  /// `Groups`
  String get rcxScenarioGroups {
    return Intl.message(
      'Groups',
      name: 'rcxScenarioGroups',
      desc: '',
      args: [],
    );
  }

  /// `Recognize networks by direct diagnostics, then change the mode and groups on each.`
  String get rcxScenarioKindsHint {
    return Intl.message(
      'Recognize networks by direct diagnostics, then change the mode and groups on each.',
      name: 'rcxScenarioKindsHint',
      desc: '',
      args: [],
    );
  }

  /// `Connection mode`
  String get rcxScenarioMode {
    return Intl.message(
      'Connection mode',
      name: 'rcxScenarioMode',
      desc: '',
      args: [],
    );
  }

  /// `Scenarios`
  String get rcxScenarios {
    return Intl.message('Scenarios', name: 'rcxScenarios', desc: '', args: []);
  }

  /// `Tap a scenario to edit it. Built-in and provider scenarios open as copies.`
  String get rcxScenariosHint {
    return Intl.message(
      'Tap a scenario to edit it. Built-in and provider scenarios open as copies.',
      name: 'rcxScenariosHint',
      desc: '',
      args: [],
    );
  }

  /// `Scripted groups`
  String get rcxSmartGroups {
    return Intl.message(
      'Scripted groups',
      name: 'rcxSmartGroups',
      desc: '',
      args: [],
    );
  }

  /// `Routes`
  String get rcxHubRoutes {
    return Intl.message('Routes', name: 'rcxHubRoutes', desc: '', args: []);
  }

  /// `Scenario library`
  String get rcxHubLibrary {
    return Intl.message(
      'Scenario library',
      name: 'rcxHubLibrary',
      desc: '',
      args: [],
    );
  }

  /// `Use a scenario`
  String get rcxHubAuto {
    return Intl.message(
      'Use a scenario',
      name: 'rcxHubAuto',
      desc: '',
      args: [],
    );
  }

  /// `A scenario can control routes, proxy groups and the tunnel mode for this subscription.`
  String get rcxHubOffHint {
    return Intl.message(
      'A scenario can control routes, proxy groups and the tunnel mode for this subscription.',
      name: 'rcxHubOffHint',
      desc: '',
      args: [],
    );
  }

  /// `Choose a scenario`
  String get rcxHubChange {
    return Intl.message(
      'Choose a scenario',
      name: 'rcxHubChange',
      desc: '',
      args: [],
    );
  }

  /// `No subscription`
  String get rcxHubNoProfile {
    return Intl.message(
      'No subscription',
      name: 'rcxHubNoProfile',
      desc: '',
      args: [],
    );
  }

  /// `Add a subscription first; auto routing works with its groups.`
  String get rcxHubNoProfileHint {
    return Intl.message(
      'Add a subscription first; auto routing works with its groups.',
      name: 'rcxHubNoProfileHint',
      desc: '',
      args: [],
    );
  }

  /// `Start the connection to see auto routing`
  String get rcxHubNeedsCore {
    return Intl.message(
      'Start the connection to see auto routing',
      name: 'rcxHubNeedsCore',
      desc: '',
      args: [],
    );
  }

  /// `This subscription has no active scripted groups.`
  String get rcxHubGroupsEmpty {
    return Intl.message(
      'This subscription has no active scripted groups.',
      name: 'rcxHubGroupsEmpty',
      desc: '',
      args: [],
    );
  }

  /// `Edit a copy?`
  String get rcxHubCopyTitle {
    return Intl.message(
      'Edit a copy?',
      name: 'rcxHubCopyTitle',
      desc: '',
      args: [],
    );
  }

  /// `“{title}” is not yours to change. Your edits go to a copy, and the copy becomes the running scenario.`
  String rcxHubCopyMessage(String title) {
    return Intl.message(
      '“$title” is not yours to change. Your edits go to a copy, and the copy becomes the running scenario.',
      name: 'rcxHubCopyMessage',
      desc: '',
      args: [title],
    );
  }

  /// `Edit a copy`
  String get rcxHubCopyConfirm {
    return Intl.message(
      'Edit a copy',
      name: 'rcxHubCopyConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Groups in this scenario`
  String get rcxHubOtherGroups {
    return Intl.message(
      'Groups in this scenario',
      name: 'rcxHubOtherGroups',
      desc: '',
      args: [],
    );
  }

  /// `What this scenario does with individual subscription groups.`
  String get rcxHubOtherGroupsHint {
    return Intl.message(
      'What this scenario does with individual subscription groups.',
      name: 'rcxHubOtherGroupsHint',
      desc: '',
      args: [],
    );
  }

  /// `Traffic takes the first route it matches, top to bottom; the rest goes through Everything else.`
  String get rcxHubRoutesHint {
    return Intl.message(
      'Traffic takes the first route it matches, top to bottom; the rest goes through Everything else.',
      name: 'rcxHubRoutesHint',
      desc: '',
      args: [],
    );
  }

  /// `Routes apply in rule mode; the connection is in {mode} mode now.`
  String rcxHubRoutesRuleOnly(String mode) {
    return Intl.message(
      'Routes apply in rule mode; the connection is in $mode mode now.',
      name: 'rcxHubRoutesRuleOnly',
      desc: '',
      args: [mode],
    );
  }

  /// `Everything else`
  String get rcxHubEverythingElse {
    return Intl.message(
      'Everything else',
      name: 'rcxHubEverythingElse',
      desc: '',
      args: [],
    );
  }

  /// `Network kinds`
  String get rcxHubNetworks {
    return Intl.message(
      'Network kinds',
      name: 'rcxHubNetworks',
      desc: '',
      args: [],
    );
  }

  /// `What this scenario does`
  String get rcxHubDescriptionHint {
    return Intl.message(
      'What this scenario does',
      name: 'rcxHubDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `In this file`
  String get rcxHubBundle {
    return Intl.message(
      'In this file',
      name: 'rcxHubBundle',
      desc: '',
      args: [],
    );
  }

  /// `New route`
  String get rcxRouteNew {
    return Intl.message('New route', name: 'rcxRouteNew', desc: '', args: []);
  }

  /// `Add route`
  String get rcxRouteAdd {
    return Intl.message('Add route', name: 'rcxRouteAdd', desc: '', args: []);
  }

  /// `Name`
  String get rcxRouteName {
    return Intl.message('Name', name: 'rcxRouteName', desc: '', args: []);
  }

  /// `The name is too long`
  String get rcxRouteNameLong {
    return Intl.message(
      'The name is too long',
      name: 'rcxRouteNameLong',
      desc: '',
      args: [],
    );
  }

  /// `This name is reserved`
  String get rcxRouteNameReserved {
    return Intl.message(
      'This name is reserved',
      name: 'rcxRouteNameReserved',
      desc: '',
      args: [],
    );
  }

  /// `One server`
  String get rcxRouteSendFixed {
    return Intl.message(
      'One server',
      name: 'rcxRouteSendFixed',
      desc: '',
      args: [],
    );
  }

  /// `Picks the best working server by itself.`
  String get rcxRouteSendAutoHint {
    return Intl.message(
      'Picks the best working server by itself.',
      name: 'rcxRouteSendAutoHint',
      desc: '',
      args: [],
    );
  }

  /// `This traffic bypasses the proxy.`
  String get rcxRouteSendDirectHint {
    return Intl.message(
      'This traffic bypasses the proxy.',
      name: 'rcxRouteSendDirectHint',
      desc: '',
      args: [],
    );
  }

  /// `This traffic always goes through the chosen server or group.`
  String get rcxRouteSendFixedHint {
    return Intl.message(
      'This traffic always goes through the chosen server or group.',
      name: 'rcxRouteSendFixedHint',
      desc: '',
      args: [],
    );
  }

  /// `Server`
  String get rcxRouteTarget {
    return Intl.message('Server', name: 'rcxRouteTarget', desc: '', args: []);
  }

  /// `Choose`
  String get rcxRouteChoose {
    return Intl.message('Choose', name: 'rcxRouteChoose', desc: '', args: []);
  }

  /// `The group keeps the behaviour set in its own settings.`
  String get rcxOwnProfileHint {
    return Intl.message(
      'The group keeps the behaviour set in its own settings.',
      name: 'rcxOwnProfileHint',
      desc: '',
      args: [],
    );
  }

  /// `Services`
  String get rcxMatchServices {
    return Intl.message(
      'Services',
      name: 'rcxMatchServices',
      desc: '',
      args: [],
    );
  }

  /// `Custom`
  String get rcxMatchCustom {
    return Intl.message('Custom', name: 'rcxMatchCustom', desc: '', args: []);
  }

  /// `Domains, IP ranges, apps or rule sets this route also takes.`
  String get rcxMatchHint {
    return Intl.message(
      'Domains, IP ranges, apps or rule sets this route also takes.',
      name: 'rcxMatchHint',
      desc: '',
      args: [],
    );
  }

  /// `Add entry`
  String get rcxMatchAdd {
    return Intl.message('Add entry', name: 'rcxMatchAdd', desc: '', args: []);
  }

  /// `No traffic chosen`
  String get rcxMatchNone {
    return Intl.message(
      'No traffic chosen',
      name: 'rcxMatchNone',
      desc: '',
      args: [],
    );
  }

  /// `{name} and {count} more`
  String rcxMatchMore(String name, int count) {
    return Intl.message(
      '$name and $count more',
      name: 'rcxMatchMore',
      desc: '',
      args: [name, count],
    );
  }

  /// `Type`
  String get rcxMatchType {
    return Intl.message('Type', name: 'rcxMatchType', desc: '', args: []);
  }

  /// `Value`
  String get rcxMatchValue {
    return Intl.message('Value', name: 'rcxMatchValue', desc: '', args: []);
  }

  /// `A domain suffix also covers every subdomain.`
  String get rcxMatchTypeHint {
    return Intl.message(
      'A domain suffix also covers every subdomain.',
      name: 'rcxMatchTypeHint',
      desc: '',
      args: [],
    );
  }

  /// `Don’t resolve domains`
  String get rcxMatchNoResolve {
    return Intl.message(
      'Don’t resolve domains',
      name: 'rcxMatchNoResolve',
      desc: '',
      args: [],
    );
  }

  /// `Invalid value`
  String get rcxMatchInvalid {
    return Intl.message(
      'Invalid value',
      name: 'rcxMatchInvalid',
      desc: '',
      args: [],
    );
  }

  /// `Domain`
  String get rcxMatchDomain {
    return Intl.message('Domain', name: 'rcxMatchDomain', desc: '', args: []);
  }

  /// `Domain and subdomains`
  String get rcxMatchSuffix {
    return Intl.message(
      'Domain and subdomains',
      name: 'rcxMatchSuffix',
      desc: '',
      args: [],
    );
  }

  /// `Domain keyword`
  String get rcxMatchKeyword {
    return Intl.message(
      'Domain keyword',
      name: 'rcxMatchKeyword',
      desc: '',
      args: [],
    );
  }

  /// `Site category`
  String get rcxMatchGeosite {
    return Intl.message(
      'Site category',
      name: 'rcxMatchGeosite',
      desc: '',
      args: [],
    );
  }

  /// `IP category`
  String get rcxMatchGeoip {
    return Intl.message(
      'IP category',
      name: 'rcxMatchGeoip',
      desc: '',
      args: [],
    );
  }

  /// `IP range`
  String get rcxMatchCidr {
    return Intl.message('IP range', name: 'rcxMatchCidr', desc: '', args: []);
  }

  /// `App`
  String get rcxMatchProcess {
    return Intl.message('App', name: 'rcxMatchProcess', desc: '', args: []);
  }

  /// `Rule set`
  String get rcxMatchRuleSet {
    return Intl.message(
      'Rule set',
      name: 'rcxMatchRuleSet',
      desc: '',
      args: [],
    );
  }

  /// `Choose countries`
  String get rcxCountryPickMany {
    return Intl.message(
      'Choose countries',
      name: 'rcxCountryPickMany',
      desc: '',
      args: [],
    );
  }

  /// `Choose a country`
  String get rcxCountryPickOne {
    return Intl.message(
      'Choose a country',
      name: 'rcxCountryPickOne',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{{count} server} other{{count} servers}}`
  String rcxCountryServers(int count) {
    return Intl.plural(
      count,
      one: '$count server',
      other: '$count servers',
      name: 'rcxCountryServers',
      desc: '',
      args: [count],
    );
  }

  /// `verified`
  String get rcxCountryVerified {
    return Intl.message(
      'verified',
      name: 'rcxCountryVerified',
      desc: '',
      args: [],
    );
  }

  /// `On your servers`
  String get rcxCountryOnServers {
    return Intl.message(
      'On your servers',
      name: 'rcxCountryOnServers',
      desc: '',
      args: [],
    );
  }

  /// `All countries`
  String get rcxCountryAll {
    return Intl.message(
      'All countries',
      name: 'rcxCountryAll',
      desc: '',
      args: [],
    );
  }

  /// `Server order`
  String get rcxLadderTitle {
    return Intl.message(
      'Server order',
      name: 'rcxLadderTitle',
      desc: '',
      args: [],
    );
  }

  /// `Add a step`
  String get rcxLadderAdd {
    return Intl.message('Add a step', name: 'rcxLadderAdd', desc: '', args: []);
  }

  /// `Step {number}`
  String rcxLadderStep(int number) {
    return Intl.message(
      'Step $number',
      name: 'rcxLadderStep',
      desc: '',
      args: [number],
    );
  }

  /// `if none of them works`
  String get rcxLadderFallThrough {
    return Intl.message(
      'if none of them works',
      name: 'rcxLadderFallThrough',
      desc: '',
      args: [],
    );
  }

  /// `From the behaviour — edit a step to make the order your own`
  String get rcxLadderInherited {
    return Intl.message(
      'From the behaviour — edit a step to make the order your own',
      name: 'rcxLadderInherited',
      desc: '',
      args: [],
    );
  }

  /// `Add steps to prefer some servers over others`
  String get rcxLadderEmptyHint {
    return Intl.message(
      'Add steps to prefer some servers over others',
      name: 'rcxLadderEmptyHint',
      desc: '',
      args: [],
    );
  }

  /// `{text} in name`
  String rcxLadderNameHas(String text) {
    return Intl.message(
      '$text in name',
      name: 'rcxLadderNameHas',
      desc: '',
      args: [text],
    );
  }

  /// `not {what}`
  String rcxLadderNot(String what) {
    return Intl.message(
      'not $what',
      name: 'rcxLadderNot',
      desc: '',
      args: [what],
    );
  }

  /// `from {provider}`
  String rcxLadderProvider(String provider) {
    return Intl.message(
      'from $provider',
      name: 'rcxLadderProvider',
      desc: '',
      args: [provider],
    );
  }

  /// `tag {tag}`
  String rcxLadderTag(String tag) {
    return Intl.message(
      'tag $tag',
      name: 'rcxLadderTag',
      desc: '',
      args: [tag],
    );
  }

  /// `UDP`
  String get rcxLadderUdp {
    return Intl.message('UDP', name: 'rcxLadderUdp', desc: '', args: []);
  }

  /// `under {ms} ms`
  String rcxLadderLatency(int ms) {
    return Intl.message(
      'under $ms ms',
      name: 'rcxLadderLatency',
      desc: '',
      args: [ms],
    );
  }

  /// `Any working server`
  String get rcxLadderAnyWorking {
    return Intl.message(
      'Any working server',
      name: 'rcxLadderAnyWorking',
      desc: '',
      args: [],
    );
  }

  /// `Servers in this step`
  String get rcxLadderServersIn {
    return Intl.message(
      'Servers in this step',
      name: 'rcxLadderServersIn',
      desc: '',
      args: [],
    );
  }

  /// `Name contains`
  String get rcxLadderNameContains {
    return Intl.message(
      'Name contains',
      name: 'rcxLadderNameContains',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get rcxLadderCountry {
    return Intl.message(
      'Country',
      name: 'rcxLadderCountry',
      desc: '',
      args: [],
    );
  }

  /// `All but these countries`
  String get rcxLadderExceptCountries {
    return Intl.message(
      'All but these countries',
      name: 'rcxLadderExceptCountries',
      desc: '',
      args: [],
    );
  }

  /// `Advanced condition…`
  String get rcxLadderAdvanced {
    return Intl.message(
      'Advanced condition…',
      name: 'rcxLadderAdvanced',
      desc: '',
      args: [],
    );
  }

  /// `Other conditions`
  String get rcxLadderOther {
    return Intl.message(
      'Other conditions',
      name: 'rcxLadderOther',
      desc: '',
      args: [],
    );
  }

  /// `Latency under, ms`
  String get rcxLadderLatencyUnder {
    return Intl.message(
      'Latency under, ms',
      name: 'rcxLadderLatencyUnder',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{{count} server fits now} other{{count} servers fit now}}`
  String rcxLadderFits(int count) {
    return Intl.plural(
      count,
      one: '$count server fits now',
      other: '$count servers fit now',
      name: 'rcxLadderFits',
      desc: '',
      args: [count],
    );
  }

  /// `Servers in a last-resort step are used only when no other step has a working server, even a step below it.`
  String get rcxLadderLastResortHint {
    return Intl.message(
      'Servers in a last-resort step are used only when no other step has a working server, even a step below it.',
      name: 'rcxLadderLastResortHint',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get rcxCondCountry {
    return Intl.message('Country', name: 'rcxCondCountry', desc: '', args: []);
  }

  /// `is under`
  String get rcxCondLess {
    return Intl.message('is under', name: 'rcxCondLess', desc: '', args: []);
  }

  /// `is at most`
  String get rcxCondAtMost {
    return Intl.message(
      'is at most',
      name: 'rcxCondAtMost',
      desc: '',
      args: [],
    );
  }

  /// `is over`
  String get rcxCondMore {
    return Intl.message('is over', name: 'rcxCondMore', desc: '', args: []);
  }

  /// `is at least`
  String get rcxCondAtLeast {
    return Intl.message(
      'is at least',
      name: 'rcxCondAtLeast',
      desc: '',
      args: [],
    );
  }

  /// `Stays on {node}; leaves it only when it fails and comes back when it recovers.`
  String rcxModePinnedHint(String node) {
    return Intl.message(
      'Stays on $node; leaves it only when it fails and comes back when it recovers.',
      name: 'rcxModePinnedHint',
      desc: '',
      args: [node],
    );
  }

  /// `Default behaviour`
  String get rcxWouldDo {
    return Intl.message(
      'Default behaviour',
      name: 'rcxWouldDo',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, one{It chooses from the {count} server of this group.} other{It chooses among the {count} servers of this group.}}`
  String rcxWouldServers(int count) {
    return Intl.plural(
      count,
      one: 'It chooses from the $count server of this group.',
      other: 'It chooses among the $count servers of this group.',
      name: 'rcxWouldServers',
      desc: '',
      args: [count],
    );
  }

  /// `Made by a route`
  String get rcxRouteGroup {
    return Intl.message(
      'Made by a route',
      name: 'rcxRouteGroup',
      desc: '',
      args: [],
    );
  }

  /// `A route in the scenario «{scenario}» created this group. Edit or remove it there.`
  String rcxRouteGroupHint(String scenario) {
    return Intl.message(
      'A route in the scenario «$scenario» created this group. Edit or remove it there.',
      name: 'rcxRouteGroupHint',
      desc: '',
      args: [scenario],
    );
  }

  /// `Edit the route`
  String get rcxRouteEdit {
    return Intl.message(
      'Edit the route',
      name: 'rcxRouteEdit',
      desc: '',
      args: [],
    );
  }

  /// `The route «{route}» was skipped: a group with its name already exists.`
  String rcxReasonRouteNameTaken(String route) {
    return Intl.message(
      'The route «$route» was skipped: a group with its name already exists.',
      name: 'rcxReasonRouteNameTaken',
      desc: '',
      args: [route],
    );
  }

  /// `The route «{route}» sends traffic to «{to}», which is not in the profile.`
  String rcxReasonRouteToMissing(String route, String to) {
    return Intl.message(
      'The route «$route» sends traffic to «$to», which is not in the profile.',
      name: 'rcxReasonRouteToMissing',
      desc: '',
      args: [route, to],
    );
  }

  /// `The route «{route}» could not be applied: {error}`
  String rcxReasonRouteInvalid(String route, String error) {
    return Intl.message(
      'The route «$route» could not be applied: $error',
      name: 'rcxReasonRouteInvalid',
      desc: '',
      args: [route, error],
    );
  }

  /// `What this behaviour does`
  String get rcxProfileDescriptionHint {
    return Intl.message(
      'What this behaviour does',
      name: 'rcxProfileDescriptionHint',
      desc: '',
      args: [],
    );
  }

  /// `All services`
  String get rcxMatchAllServices {
    return Intl.message(
      'All services',
      name: 'rcxMatchAllServices',
      desc: 'Route editor chip: expands the service list to show every service',
      args: [],
    );
  }

  /// `Where it goes`
  String get rcxRouteWhere {
    return Intl.message(
      'Where it goes',
      name: 'rcxRouteWhere',
      desc:
          'Route editor section title above the three destination options (best server, one server, direct)',
      args: [],
    );
  }

  /// `Best server`
  String get rcxSendBest {
    return Intl.message(
      'Best server',
      name: 'rcxSendBest',
      desc:
          'Destination option: the app picks the best working server automatically',
      args: [],
    );
  }

  /// `How to pick the server`
  String get rcxHowToChoose {
    return Intl.message(
      'How to pick the server',
      name: 'rcxHowToChoose',
      desc:
          'Row and page title: behaviour, server order and server filters used to pick the best server',
      args: [],
    );
  }

  /// `only {condition}`
  String rcxOnly(String condition) {
    return Intl.message(
      'only $condition',
      name: 'rcxOnly',
      desc:
          'Summary fragment: only servers matching the condition are used. Lowercase, joined with \' · \'',
      args: [condition],
    );
  }

  /// `Direct`
  String get rcxSendDirect {
    return Intl.message(
      'Direct',
      name: 'rcxSendDirect',
      desc:
          'Destination option in the route editor: this traffic bypasses the proxy. An adverb in Russian, next to «Лучший сервер» and «Один сервер»',
      args: [],
    );
  }

  /// `What it would pick now`
  String get rcxStudioPreview {
    return Intl.message(
      'What it would pick now',
      name: 'rcxStudioPreview',
      desc:
          'Section title: live simulation of which server the behaviour picks',
      args: [],
    );
  }

  /// `Choose a group to see which server this behaviour would pick in it.`
  String get rcxStudioPreviewHint {
    return Intl.message(
      'Choose a group to see which server this behaviour would pick in it.',
      name: 'rcxStudioPreviewHint',
      desc: 'Footer when no group is chosen for the simulation',
      args: [],
    );
  }

  /// `All candidates`
  String get rcxStudioRanking {
    return Intl.message(
      'All candidates',
      name: 'rcxStudioRanking',
      desc: 'Page title: every server of the simulation in rank order',
      args: [],
    );
  }

  /// `Character`
  String get rcxStudioCharacter {
    return Intl.message(
      'Character',
      name: 'rcxStudioCharacter',
      desc: 'Section title: switching, checks and no-server behaviour',
      args: [],
    );
  }

  /// `Switching is how readily it moves to a faster server; checks trade accuracy for battery.`
  String get rcxStudioCharacterHint {
    return Intl.message(
      'Switching is how readily it moves to a faster server; checks trade accuracy for battery.',
      name: 'rcxStudioCharacterHint',
      desc: 'Footer under the character section',
      args: [],
    );
  }

  /// `Servers outside these conditions are never picked.`
  String get rcxStudioServersHint {
    return Intl.message(
      'Servers outside these conditions are never picked.',
      name: 'rcxStudioServersHint',
      desc: 'Footer under the server filter rows',
      args: [],
    );
  }

  /// `By scenario`
  String get rcxModeScenario {
    return Intl.message(
      'By scenario',
      name: 'rcxModeScenario',
      desc:
          'Label of the tunnel-mode choice where the running scenario sets the mode (dashboard mode card and mode bar). Short, 1–2 words.',
      args: [],
    );
  }

  /// `From scenario «{scenario}»`
  String rcxFromScenario(String scenario) {
    return Intl.message(
      'From scenario «$scenario»',
      name: 'rcxFromScenario',
      desc: '',
      args: [scenario],
    );
  }

  /// `Yours for this group`
  String get rcxFromYours {
    return Intl.message(
      'Yours for this group',
      name: 'rcxFromYours',
      desc: '',
      args: [],
    );
  }

  /// `Details`
  String get rcxDetails {
    return Intl.message('Details', name: 'rcxDetails', desc: '', args: []);
  }

  /// `Active scripted groups`
  String get rcxActiveScriptedGroups {
    return Intl.message(
      'Active scripted groups',
      name: 'rcxActiveScriptedGroups',
      desc: '',
      args: [],
    );
  }

  /// `Auto-select server`
  String get rcxStrategyAuto {
    return Intl.message(
      'Auto-select server',
      name: 'rcxStrategyAuto',
      desc: '',
      args: [],
    );
  }

  /// `Edit strategy`
  String get rcxStrategyEdit {
    return Intl.message(
      'Edit strategy',
      name: 'rcxStrategyEdit',
      desc: '',
      args: [],
    );
  }

  /// `Strategy unavailable. The group can use its standard behaviour.`
  String get rcxStrategyCoreUnavailable {
    return Intl.message(
      'Strategy unavailable. The group can use its standard behaviour.',
      name: 'rcxStrategyCoreUnavailable',
      desc: '',
      args: [],
    );
  }

  /// `The active profile changed. Reopen the editor to save.`
  String get rcxStrategyProfileChanged {
    return Intl.message(
      'The active profile changed. Reopen the editor to save.',
      name: 'rcxStrategyProfileChanged',
      desc: '',
      args: [],
    );
  }

  /// `Enter one existing server, group or provider name per line in its field.`
  String get rcxStrategyLines {
    return Intl.message(
      'Enter one existing server, group or provider name per line in its field.',
      name: 'rcxStrategyLines',
      desc: '',
      args: [],
    );
  }

  /// `Use all servers in the profile`
  String get rcxStrategyAllServers {
    return Intl.message(
      'Use all servers in the profile',
      name: 'rcxStrategyAllServers',
      desc: '',
      args: [],
    );
  }

  /// `Prefer lower measured latency`
  String get rcxStrategyLowestLatency {
    return Intl.message(
      'Prefer lower measured latency',
      name: 'rcxStrategyLowestLatency',
      desc: '',
      args: [],
    );
  }

  /// `Prefer names containing`
  String get rcxStrategyPreferNames {
    return Intl.message(
      'Prefer names containing',
      name: 'rcxStrategyPreferNames',
      desc: '',
      args: [],
    );
  }

  /// `Keep the working server`
  String get rcxStrategyHold {
    return Intl.message(
      'Keep the working server',
      name: 'rcxStrategyHold',
      desc: '',
      args: [],
    );
  }

  /// `Edit YAML`
  String get rcxStrategyYaml {
    return Intl.message(
      'Edit YAML',
      name: 'rcxStrategyYaml',
      desc: '',
      args: [],
    );
  }

  /// `Could not apply the strategy`
  String get rcxStrategyNotApplied {
    return Intl.message(
      'Could not apply the strategy',
      name: 'rcxStrategyNotApplied',
      desc: '',
      args: [],
    );
  }

  /// `Export config, nodes, subscriptions, rules and database`
  String get backupFullDesc {
    return Intl.message(
      'Export config, nodes, subscriptions, rules and database',
      name: 'backupFullDesc',
      desc: '',
      args: [],
    );
  }

  /// `Import full data from a local file`
  String get restoreFullDesc {
    return Intl.message(
      'Import full data from a local file',
      name: 'restoreFullDesc',
      desc: '',
      args: [],
    );
  }

  /// `Store backups on your own WebDAV server, upload and download manually`
  String get webdavDesc {
    return Intl.message(
      'Store backups on your own WebDAV server, upload and download manually',
      name: 'webdavDesc',
      desc: '',
      args: [],
    );
  }

  /// `Backups`
  String get backupCount {
    return Intl.message('Backups', name: 'backupCount', desc: '', args: []);
  }

  /// `Data Backup Center`
  String get dataBackupCenter {
    return Intl.message(
      'Data Backup Center',
      name: 'dataBackupCenter',
      desc: '',
      args: [],
    );
  }

  /// `Manage your Skyward data`
  String get manageYourData {
    return Intl.message(
      'Manage your Skyward data',
      name: 'manageYourData',
      desc: '',
      args: [],
    );
  }

  /// `Local storage`
  String get localStorage {
    return Intl.message(
      'Local storage',
      name: 'localStorage',
      desc: '',
      args: [],
    );
  }

  /// `Recent backup`
  String get recentBackup {
    return Intl.message(
      'Recent backup',
      name: 'recentBackup',
      desc: '',
      args: [],
    );
  }

  /// `Backup size`
  String get backupSize {
    return Intl.message('Backup size', name: 'backupSize', desc: '', args: []);
  }

  /// `Bind WebDAV`
  String get bindWebDAV {
    return Intl.message('Bind WebDAV', name: 'bindWebDAV', desc: '', args: []);
  }

  /// `Once bound, upload backups and browse remote files to restore.`
  String get webdavBoundDesc {
    return Intl.message(
      'Once bound, upload backups and browse remote files to restore.',
      name: 'webdavBoundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Server address`
  String get serverAddress {
    return Intl.message(
      'Server address',
      name: 'serverAddress',
      desc: '',
      args: [],
    );
  }

  /// `Test connection`
  String get testConnection {
    return Intl.message(
      'Test connection',
      name: 'testConnection',
      desc: '',
      args: [],
    );
  }

  /// `Upload backup`
  String get uploadBackup {
    return Intl.message(
      'Upload backup',
      name: 'uploadBackup',
      desc: '',
      args: [],
    );
  }

  /// `Browse remote backups`
  String get browseRemote {
    return Intl.message(
      'Browse remote backups',
      name: 'browseRemote',
      desc: '',
      args: [],
    );
  }

  /// `Unbind`
  String get unbind {
    return Intl.message('Unbind', name: 'unbind', desc: '', args: []);
  }

  /// `Create full backup`
  String get createFullBackup {
    return Intl.message(
      'Create full backup',
      name: 'createFullBackup',
      desc: '',
      args: [],
    );
  }

  /// `Export config, nodes, subscriptions, rules and database`
  String get createBackupDesc {
    return Intl.message(
      'Export config, nodes, subscriptions, rules and database',
      name: 'createBackupDesc',
      desc: '',
      args: [],
    );
  }

  /// `Save all current Skyward data.`
  String get localBackupDesc {
    return Intl.message(
      'Save all current Skyward data.',
      name: 'localBackupDesc',
      desc: '',
      args: [],
    );
  }

  /// `Restore backup`
  String get restoreBackup {
    return Intl.message(
      'Restore backup',
      name: 'restoreBackup',
      desc: '',
      args: [],
    );
  }

  /// `Import full data from a local file`
  String get restoreBackupDesc {
    return Intl.message(
      'Import full data from a local file',
      name: 'restoreBackupDesc',
      desc: '',
      args: [],
    );
  }

  /// `The following data will be packed and saved.`
  String get backupIntent {
    return Intl.message(
      'The following data will be packed and saved.',
      name: 'backupIntent',
      desc: '',
      args: [],
    );
  }

  /// `App settings`
  String get backupScopeConfig {
    return Intl.message(
      'App settings',
      name: 'backupScopeConfig',
      desc: '',
      args: [],
    );
  }

  /// `Preferences and configuration parameters`
  String get backupScopeConfigDesc {
    return Intl.message(
      'Preferences and configuration parameters',
      name: 'backupScopeConfigDesc',
      desc: '',
      args: [],
    );
  }

  /// `Profiles`
  String get backupScopeProfiles {
    return Intl.message(
      'Profiles',
      name: 'backupScopeProfiles',
      desc: '',
      args: [],
    );
  }

  /// `Profile configuration and related data`
  String get backupScopeProfilesDesc {
    return Intl.message(
      'Profile configuration and related data',
      name: 'backupScopeProfilesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Subscriptions`
  String get backupScopeSubscriptions {
    return Intl.message(
      'Subscriptions',
      name: 'backupScopeSubscriptions',
      desc: '',
      args: [],
    );
  }

  /// `Subscription settings and saved data`
  String get backupScopeSubscriptionsDesc {
    return Intl.message(
      'Subscription settings and saved data',
      name: 'backupScopeSubscriptionsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Rules`
  String get backupScopeRules {
    return Intl.message('Rules', name: 'backupScopeRules', desc: '', args: []);
  }

  /// `Rule sets and custom rules`
  String get backupScopeRulesDesc {
    return Intl.message(
      'Rule sets and custom rules',
      name: 'backupScopeRulesDesc',
      desc: '',
      args: [],
    );
  }

  /// `Core database`
  String get backupScopeDatabase {
    return Intl.message(
      'Core database',
      name: 'backupScopeDatabase',
      desc: '',
      args: [],
    );
  }

  /// `The app's persistent database`
  String get backupScopeDatabaseDesc {
    return Intl.message(
      'The app\'s persistent database',
      name: 'backupScopeDatabaseDesc',
      desc: '',
      args: [],
    );
  }

  /// `Other persistent data`
  String get backupScopeOther {
    return Intl.message(
      'Other persistent data',
      name: 'backupScopeOther',
      desc: '',
      args: [],
    );
  }

  /// `Other data needed to restore the app`
  String get backupScopeOtherDesc {
    return Intl.message(
      'Other data needed to restore the app',
      name: 'backupScopeOtherDesc',
      desc: '',
      args: [],
    );
  }

  /// `Data integrity is checked before the archive is created.`
  String get backupIntegrityNote {
    return Intl.message(
      'Data integrity is checked before the archive is created.',
      name: 'backupIntegrityNote',
      desc: '',
      args: [],
    );
  }

  /// `Start backup`
  String get startBackup {
    return Intl.message(
      'Start backup',
      name: 'startBackup',
      desc: '',
      args: [],
    );
  }

  /// `Backup records`
  String get backupRecords {
    return Intl.message(
      'Backup records',
      name: 'backupRecords',
      desc: '',
      args: [],
    );
  }

  /// `All records`
  String get allRecords {
    return Intl.message('All records', name: 'allRecords', desc: '', args: []);
  }

  /// `No backup records yet`
  String get noBackupRecords {
    return Intl.message(
      'No backup records yet',
      name: 'noBackupRecords',
      desc: '',
      args: [],
    );
  }

  /// `Records appear here once you create a backup.`
  String get noBackupRecordsDesc {
    return Intl.message(
      'Records appear here once you create a backup.',
      name: 'noBackupRecordsDesc',
      desc: '',
      args: [],
    );
  }

  /// `Backup name`
  String get backupName {
    return Intl.message('Backup name', name: 'backupName', desc: '', args: []);
  }

  /// `Backup time`
  String get backupTime {
    return Intl.message('Backup time', name: 'backupTime', desc: '', args: []);
  }

  /// `Backup type`
  String get backupType {
    return Intl.message('Backup type', name: 'backupType', desc: '', args: []);
  }

  /// `Data version`
  String get dataVersion {
    return Intl.message(
      'Data version',
      name: 'dataVersion',
      desc: '',
      args: [],
    );
  }

  /// `Storage location`
  String get storageLocation {
    return Intl.message(
      'Storage location',
      name: 'storageLocation',
      desc: '',
      args: [],
    );
  }

  /// `Delete backup record`
  String get deleteBackup {
    return Intl.message(
      'Delete backup record',
      name: 'deleteBackup',
      desc: '',
      args: [],
    );
  }

  /// `Delete this backup record? The local backup file is not deleted.`
  String get deleteBackupConfirm {
    return Intl.message(
      'Delete this backup record? The local backup file is not deleted.',
      name: 'deleteBackupConfirm',
      desc: '',
      args: [],
    );
  }

  /// `Export / upload`
  String get exportOrUpload {
    return Intl.message(
      'Export / upload',
      name: 'exportOrUpload',
      desc: '',
      args: [],
    );
  }

  /// `This record keeps metadata only; the archive was cleaned up. Restore from the original file.`
  String get recordOnlyMetadata {
    return Intl.message(
      'This record keeps metadata only; the archive was cleaned up. Restore from the original file.',
      name: 'recordOnlyMetadata',
      desc: '',
      args: [],
    );
  }

  /// `Restore settings`
  String get restoreSettings {
    return Intl.message(
      'Restore settings',
      name: 'restoreSettings',
      desc: '',
      args: [],
    );
  }

  /// `Not bound`
  String get webdavNotBound {
    return Intl.message(
      'Not bound',
      name: 'webdavNotBound',
      desc: '',
      args: [],
    );
  }

  /// `Bind your own WebDAV server to upload backups, browse remote files and restore from them.`
  String get webdavNotBoundDesc {
    return Intl.message(
      'Bind your own WebDAV server to upload backups, browse remote files and restore from them.',
      name: 'webdavNotBoundDesc',
      desc: '',
      args: [],
    );
  }

  /// `Connection failed`
  String get webdavConnectFailed {
    return Intl.message(
      'Connection failed',
      name: 'webdavConnectFailed',
      desc: '',
      args: [],
    );
  }

  /// `Cannot reach the server. Check the address and your connection, then retry.`
  String get webdavConnectFailedDesc {
    return Intl.message(
      'Cannot reach the server. Check the address and your connection, then retry.',
      name: 'webdavConnectFailedDesc',
      desc: '',
      args: [],
    );
  }

  /// `Bound. Upload and download backups manually.`
  String get webdavBoundDescShort {
    return Intl.message(
      'Bound. Upload and download backups manually.',
      name: 'webdavBoundDescShort',
      desc: '',
      args: [],
    );
  }

  /// `Download & restore`
  String get downloadRestore {
    return Intl.message(
      'Download & restore',
      name: 'downloadRestore',
      desc: '',
      args: [],
    );
  }

  /// `Backup scope`
  String get backupScopeCurrent {
    return Intl.message(
      'Backup scope',
      name: 'backupScopeCurrent',
      desc: '',
      args: [],
    );
  }

  /// `All data`
  String get backupScopeAll {
    return Intl.message('All data', name: 'backupScopeAll', desc: '', args: []);
  }

  /// `Settings, profiles, subscriptions, rules and database`
  String get backupScopeAllDesc {
    return Intl.message(
      'Settings, profiles, subscriptions, rules and database',
      name: 'backupScopeAllDesc',
      desc: '',
      args: [],
    );
  }

  /// `Confirm restore`
  String get restoreConfirmTitle {
    return Intl.message(
      'Confirm restore',
      name: 'restoreConfirmTitle',
      desc: '',
      args: [],
    );
  }

  /// `Restore overwrites current data and cannot be undone automatically. Make sure you have a backup first.`
  String get restoreConfirmDesc {
    return Intl.message(
      'Restore overwrites current data and cannot be undone automatically. Make sure you have a backup first.',
      name: 'restoreConfirmDesc',
      desc: '',
      args: [],
    );
  }

  /// `Traffic processing`
  String get trafficProcessing {
    return Intl.message(
      'Traffic processing',
      name: 'trafficProcessing',
      desc: '',
      args: [],
    );
  }

  /// `Privacy`
  String get privacy {
    return Intl.message('Privacy', name: 'privacy', desc: '', args: []);
  }

  /// `Advanced`
  String get advanced {
    return Intl.message('Advanced', name: 'advanced', desc: '', args: []);
  }

  /// `Advanced users only`
  String get advancedHint {
    return Intl.message(
      'Advanced users only',
      name: 'advancedHint',
      desc: '',
      args: [],
    );
  }

  /// `Apply & restart VPN`
  String get applyRestartVpn {
    return Intl.message(
      'Apply & restart VPN',
      name: 'applyRestartVpn',
      desc: '',
      args: [],
    );
  }

  /// `Changes require applying and restarting VPN`
  String get restartPending {
    return Intl.message(
      'Changes require applying and restarting VPN',
      name: 'restartPending',
      desc: '',
      args: [],
    );
  }

  /// `Restart VPN`
  String get restartTag {
    return Intl.message('Restart VPN', name: 'restartTag', desc: '', args: []);
  }

  /// `Network stack; usually keep default`
  String get stackModeShortDesc {
    return Intl.message(
      'Network stack; usually keep default',
      name: 'stackModeShortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Controls whether browsers can bypass proxy and expose real IP`
  String get webrtcGuardShortDesc {
    return Intl.message(
      'Controls whether browsers can bypass proxy and expose real IP',
      name: 'webrtcGuardShortDesc',
      desc: '',
      args: [],
    );
  }

  /// `Safest; some calls may fail`
  String get webrtcBlockedSafe {
    return Intl.message(
      'Safest; some calls may fail',
      name: 'webrtcBlockedSafe',
      desc: '',
      args: [],
    );
  }

  /// `Needs UDP-capable node`
  String get webrtcProxyUdp {
    return Intl.message(
      'Needs UDP-capable node',
      name: 'webrtcProxyUdp',
      desc: '',
      args: [],
    );
  }

  /// `Don't intervene; follow rules`
  String get webrtcFollowRules {
    return Intl.message(
      'Don\'t intervene; follow rules',
      name: 'webrtcFollowRules',
      desc: '',
      args: [],
    );
  }

  /// `Suggested 1280–1500`
  String get mtuRangeHint {
    return Intl.message(
      'Suggested 1280–1500',
      name: 'mtuRangeHint',
      desc: '',
      args: [],
    );
  }

  /// `Restore default`
  String get restoreDefault {
    return Intl.message(
      'Restore default',
      name: 'restoreDefault',
      desc: '',
      args: [],
    );
  }

  /// `Enable system proxy first`
  String get bypassDomainRequiresSystemProxy {
    return Intl.message(
      'Enable system proxy first',
      name: 'bypassDomainRequiresSystemProxy',
      desc: '',
      args: [],
    );
  }

  /// `{count, plural, =1{1 setting changed, needs a VPN restart} other{{count} settings changed, need a VPN restart}}`
  String restartPendingCount(int count) {
    return Intl.plural(
      count,
      one: '1 setting changed, needs a VPN restart',
      other: '$count settings changed, need a VPN restart',
      name: 'restartPendingCount',
      desc:
          'Banner above the network settings: how many changed settings now wait on a VPN restart.',
      args: [count],
    );
  }

  /// `Route system HTTP traffic through Skyward`
  String get systemProxyDesc {
    return Intl.message(
      'Route system HTTP traffic through Skyward',
      name: 'systemProxyDesc',
      desc: '',
      args: [],
    );
  }

  /// `Skyward answers DNS for the tunnel`
  String get dnsHijackingDesc {
    return Intl.message(
      'Skyward answers DNS for the tunnel',
      name: 'dnsHijackingDesc',
      desc: '',
      args: [],
    );
  }

  /// `The current value is far above the usual 1500 and can cause dropped connections or stutter.`
  String get mtuFarAboveHint {
    return Intl.message(
      'The current value is far above the usual 1500 and can cause dropped connections or stutter.',
      name: 'mtuFarAboveHint',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'es'),
      Locale.fromSubtags(languageCode: 'fr'),
      Locale.fromSubtags(languageCode: 'ja'),
      Locale.fromSubtags(languageCode: 'ko'),
      Locale.fromSubtags(languageCode: 'ru'),
      Locale.fromSubtags(languageCode: 'zh', countryCode: 'CN'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
