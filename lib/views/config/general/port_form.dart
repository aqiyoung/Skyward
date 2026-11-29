part of '../general.dart';

const _minPort = 1024;
const _maxPort = 49151;

class _PortField {
  final TextEditingController controller;
  final String Function(AppLocalizations appLocalizations) label;
  final bool allowDisabled;

  const _PortField({
    required this.controller,
    required this.label,
    this.allowDisabled = true,
  });
}

class _PortForm extends ConsumerStatefulWidget {
  const _PortForm();

  @override
  ConsumerState<_PortForm> createState() => _PortFormState();
}

class _PortFormState extends ConsumerState<_PortForm> {
  late final TextEditingController _mixedPortController;
  late final TextEditingController _portController;
  late final TextEditingController _socksPortController;
  late final TextEditingController _redirPortController;
  late final TextEditingController _tProxyPortController;
  late final List<_PortField> _fields;
  bool _userEdited = false;

  void _fillFromRuntime(Map<String, dynamic> runtime) {
    final patch = ref.read(patchClashConfigProvider);
    int effective(int patchValue, String key, int fallback) =>
        patchValue > 0 ? patchValue : (runtime[key] as num?)?.toInt() ?? fallback;
    _mixedPortController.text = effective(patch.mixedPort, 'mixed-port', defaultMixedPort).toString();
    _portController.text = effective(patch.port, 'port', 0).toString();
    _socksPortController.text = effective(patch.socksPort, 'socks-port', 0).toString();
    _redirPortController.text = effective(patch.redirPort, 'redir-port', 0).toString();
    _tProxyPortController.text = effective(patch.tproxyPort, 'tproxy-port', 0).toString();
  }

  @override
  void initState() {
    super.initState();
    final patch = ref.read(patchClashConfigProvider);
    // The patch layer defaults most ports to 0 (meaning "no override"). Show
    // the ports the Core is actually running with from the subscription
    // script, so the form reflects reality rather than the empty patch.
    final runtime = ref.read(runtimeConfigProvider).value ?? const {};
    int effective(int patchValue, String key, int fallback) =>
        patchValue > 0 ? patchValue : (runtime[key] as num?)?.toInt() ?? fallback;
    final mixed = effective(patch.mixedPort, 'mixed-port', defaultMixedPort);
    final http = effective(patch.port, 'port', 0);
    final socks = effective(patch.socksPort, 'socks-port', 0);
    final redir = effective(patch.redirPort, 'redir-port', 0);
    final tproxy = effective(patch.tproxyPort, 'tproxy-port', 0);
    _mixedPortController = TextEditingController(text: mixed.toString());
    _portController = TextEditingController(text: http.toString());
    _socksPortController = TextEditingController(text: socks.toString());
    _redirPortController = TextEditingController(text: redir.toString());
    _tProxyPortController = TextEditingController(text: tproxy.toString());
    _fields = [
      _PortField(
        controller: _mixedPortController,
        label: (appLocalizations) => appLocalizations.mixedPort,
        allowDisabled: false,
      ),
      _PortField(
        controller: _portController,
        label: (appLocalizations) => appLocalizations.port,
      ),
      _PortField(
        controller: _socksPortController,
        label: (appLocalizations) => appLocalizations.socksPort,
      ),
      _PortField(
        controller: _redirPortController,
        label: (appLocalizations) => appLocalizations.redirPort,
      ),
      _PortField(
        controller: _tProxyPortController,
        label: (appLocalizations) => appLocalizations.tproxyPort,
      ),
    ];
    // If the runtime config is still loading, fill the fields once it arrives
    // — unless the reader has already started editing.
    if (!ref.read(runtimeConfigProvider).hasValue) {
      ref.listenManual(runtimeConfigProvider, (_, next) {
        if (!mounted || _userEdited) return;
        final value = next.value;
        if (value != null) setState(() => _fillFromRuntime(value));
      });
    }
  }

  Future<void> _handleReset() async {
    final res = await dialogs.showMessage(
      message: TextSpan(text: context.appLocalizations.resetTip),
      destructive: true,
      confirmText: context.appLocalizations.reset,
    );
    if (res != true) {
      return;
    }
    // Clearing the overrides makes the page fall back to the Core's real
    // ports again on next open.
    ref
        .read(patchClashConfigProvider.notifier)
        .update(
          (state) => state.copyWith(
            mixedPort: 7890,
            port: 0,
            socksPort: 0,
            redirPort: 0,
            tproxyPort: 0,
          ),
        );
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  Map<_PortField, String> _issues(AppLocalizations appLocalizations) {
    return {
      for (final field in _fields)
        field: ?validatePort(field, field.controller.text, appLocalizations),
    };
  }

  void _handleUpdate() {
    if (_issues(context.appLocalizations).isNotEmpty) {
      return;
    }
    ref
        .read(patchClashConfigProvider.notifier)
        .update(
          (state) => state.copyWith(
            mixedPort: int.parse(_mixedPortController.text),
            port: int.parse(_portController.text),
            socksPort: int.parse(_socksPortController.text),
            redirPort: int.parse(_redirPortController.text),
            tproxyPort: int.parse(_tProxyPortController.text),
          ),
        );
    Navigator.of(context).pop();
  }

  @visibleForTesting
  String? validatePort(
    _PortField field,
    String? value,
    AppLocalizations appLocalizations,
  ) {
    final label = field.label(appLocalizations);
    if (value == null || value.isEmpty) {
      return appLocalizations.emptyTip(label);
    }
    final port = int.tryParse(value);
    if (port == null) {
      return appLocalizations.numberTip(label);
    }
    if (field.allowDisabled && port == 0) {
      return null;
    }
    if (port < _minPort || port > _maxPort) {
      return appLocalizations.portTip(label);
    }
    final others = _fields
        .where((item) => item != field)
        .map((item) => int.tryParse(item.controller.text.trim()));
    if (others.contains(port)) {
      return appLocalizations.portConflictTip;
    }
    return null;
  }

  @override
  void dispose() {
    _mixedPortController.dispose();
    _portController.dispose();
    _socksPortController.dispose();
    _redirPortController.dispose();
    _tProxyPortController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = context.appLocalizations;
    final issues = _issues(appLocalizations);
    return FormPage(
      title: appLocalizations.port,
      onSave: _handleUpdate,
      error: issues.values.firstOrNull,
      children: [
        generateSection(
          items: [
            for (final field in _fields)
              FormRow(
                title: field.label(appLocalizations),
                invalid: issues.containsKey(field),
                trailing: FormRowTextField(
                  controller: field.controller,
                  hintText: appLocalizations.required,
                  keyboardType: TextInputType.number,
                  textInputAction: field == _fields.last
                      ? TextInputAction.done
                      : TextInputAction.next,
                  inputFormatters: TextInputLimits.digitsOnly(
                    TextInputLimits.port,
                  ),
                  onChanged: (_) {
                    _userEdited = true;
                    setState(() {});
                  },
                  onFieldSubmitted: (_) => _handleUpdate(),
                ),
              ),
          ],
        ),
        generateSection(
          items: [
            FormRow(title: appLocalizations.reset, onPressed: _handleReset),
          ],
        ),
      ],
    );
  }
}
