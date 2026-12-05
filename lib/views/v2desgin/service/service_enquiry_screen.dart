import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/models/user/user_details_models.dart';
import '../../../core/providers/auth_providers.dart';
import '../../../core/providers/location_user_providers.dart';
import '../../../core/providers/marketplace_providers.dart';
import '../../../core/repositories/marketplace_repository.dart';
import '../../../core/routes/app_router.dart';
import 'service_data.dart';
import 'service_widgets.dart';

import '../../../core/widgets/app_toast.dart';

/// What opened the enquiry form (pre-fills "Select service").
class ServiceEnquiryArgs {
  const ServiceEnquiryArgs({
    this.service = '',
    this.providerId,
    this.referenceType,
    this.referenceId,
    this.title,
  });

  final String service;
  final String? providerId;
  final String? referenceType;
  final String? referenceId;

  /// Item the user looked at, e.g. "Palm crest villa" — sent as context.
  final String? title;
}

/// Figma "Service Enquiry" — used for every Book Now / Get in touch in
/// Our Services.
class ServiceEnquiryScreen extends ConsumerStatefulWidget {
  const ServiceEnquiryScreen({
    super.key,
    this.args = const ServiceEnquiryArgs(),
  });

  final ServiceEnquiryArgs args;

  @override
  ConsumerState<ServiceEnquiryScreen> createState() =>
      _ServiceEnquiryScreenState();
}

class _ServiceEnquiryScreenState extends ConsumerState<ServiceEnquiryScreen> {
  static const _red = Color(0xFFE53935);
  static const _border = Color(0xFF8E9AA6);

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _location = TextEditingController();
  final _message = TextEditingController();
  String? _service;
  String _contact = 'phone';
  bool _submitting = false;
  bool _prefilled = false;

  @override
  void initState() {
    super.initState();
    final s = widget.args.service.trim();
    if (s.isNotEmpty) _service = s;
    final title = widget.args.title?.trim() ?? '';
    if (title.isNotEmpty) _message.text = 'Enquiry about $title';
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _location.dispose();
    _message.dispose();
    super.dispose();
  }

  /// Fills name / phone / area from the logged-in account once.
  void _prefill() {
    if (_prefilled) return;
    final token = ref.read(authStorageProvider).token;
    if (token == null || token.isEmpty) {
      _prefilled = true;
      return;
    }
    final user = ref.watch(userDetailsProvider).valueOrNull;
    final addresses = ref.watch(userAddressesProvider).valueOrNull;
    if (user == null && addresses == null) return;
    _prefilled = user != null && addresses != null;
    if (user != null) {
      if (_name.text.isEmpty) _name.text = user.displayName;
      if (_phone.text.isEmpty) {
        final digits = (user.phone ?? '').replaceAll(RegExp(r'\D'), '');
        _phone.text = digits.length > 10
            ? digits.substring(digits.length - 10)
            : digits;
      }
    }
    if (addresses != null && addresses.isNotEmpty && _location.text.isEmpty) {
      final a = addresses.firstWhere(
        (e) => e.isDefault,
        orElse: () => addresses.first,
      );
      final area = [
        a.areaName,
        a.zoneName,
      ].map((e) => e.trim()).where((e) => e.isNotEmpty).join(', ');
      _location.text = area.isNotEmpty ? area : a.addressLine.trim();
    }
  }

  List<ServiceCategory> get _apiServices =>
      ref.watch(serviceCatalogProvider).valueOrNull?.categories ??
      const <ServiceCategory>[];

  /// Picker options: live services from GET /api/services first.
  List<String> _serviceOptions() {
    final api = _apiServices;
    final names = <String>{
      ...api.map((c) => c.name.trim()).where((n) => n.isNotEmpty),
      if (api.isEmpty) ...ServiceData.categories.map((c) => c.name),
    };
    if (_service != null) names.add(_service!);
    return names.toList();
  }

  static String _norm(String v) =>
      v.toLowerCase().replaceAll('&', 'and').replaceAll(RegExp(r'[^a-z]'), '');

  /// `service_id` for the chosen name (exact, then prefix match so
  /// "Auto & taxi service" → "Auto & Taxi", "Gold loan" → "Gold Loan").
  ServiceCategory? _serviceFor(String? name) {
    if (name == null) return null;
    final n = _norm(name);
    if (n.isEmpty) return null;
    final api =
        ref.read(serviceCatalogProvider).valueOrNull?.categories ??
        const <ServiceCategory>[];
    for (final c in api) {
      if (_norm(c.name) == n || _norm(c.route) == n) return c;
    }
    for (final c in api) {
      final cn = _norm(c.name);
      if (cn.isNotEmpty && (n.startsWith(cn) || cn.startsWith(n))) return c;
    }
    return null;
  }

  Future<void> _pickService() async {
    FocusScope.of(context).unfocus();
    final options = _serviceOptions();
    final picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheet) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheet).height * 0.6,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Choose a service',
                  style: servicePoppins(size: 16, weight: FontWeight.w500),
                ),
              ),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    for (final o in options)
                      ListTile(
                        title: Text(o, style: servicePoppins(size: 14)),
                        trailing: o == _service
                            ? const Icon(
                                Icons.check,
                                color: ServiceColors.primary,
                              )
                            : null,
                        onTap: () => Navigator.pop(sheet, o),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (picked != null) setState(() => _service = picked);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final valid = _formKey.currentState?.validate() ?? false;
    if (_service == null) {
      setState(() {});
      return;
    }
    if (!valid) return;

    // Confirm the details before sending.
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (d) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text('Send enquiry?', style: servicePoppins(size: 17)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final row in [
              ('Service', _service!),
              ('Name', _name.text.trim()),
              ('Phone', _phone.text.trim()),
              ('Location', _location.text.trim()),
              (
                'Contact by',
                _contact == 'whatsapp' ? 'WhatsApp' : 'Phone call',
              ),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${row.$1}: ',
                        style: servicePoppins(
                          size: 13,
                          weight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(text: row.$2, style: servicePoppins(size: 13)),
                    ],
                  ),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(d, false),
            child: const Text('Edit'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(d, true),
            child: const Text('Send'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    setState(() => _submitting = true);
    try {
      final title = widget.args.title?.trim() ?? '';
      var message = _message.text.trim();
      if (title.isNotEmpty && !message.contains(title)) {
        message = message.isEmpty
            ? 'Enquiry about $title'
            : '$message\n($title)';
      }
      final email =
          ref.read(userDetailsProvider).valueOrNull?.email?.trim() ?? '';
      await ref
          .read(marketplaceRepositoryProvider)
          .submitEnquiry(
            ServiceEnquiry(
              name: _name.text.trim(),
              phone: _phone.text.trim(),
              service: _service!,
              location: _location.text.trim(),
              message: message,
              contactMethod: _contact,
              providerId: widget.args.providerId,
              referenceType: widget.args.referenceType,
              referenceId: widget.args.referenceId,
            ),
            serviceId: _serviceFor(_service)?.id,
            email: email,
          );
      if (!mounted) return;
      setState(() => _submitting = false);
      final goHome = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (_) => const EnquirySubmittedDialog(),
      );
      if (!mounted) return;
      if (goHome == true) {
        context.go(AppRouter.serviceHome);
      } else {
        context.pop();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      showAppToast(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    _prefill();
    final bottom = MediaQuery.paddingOf(context).bottom;
    return ServiceScaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.only(top: 18),
              child: ServicePageHeader(title: 'Service Enquiry'),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(26, 4, 26, 24 + bottom),
                  children: [
                    _section('Personal details'),
                    _label('Full Name', required: true),
                    _field(
                      controller: _name,
                      hint: 'Enter your full name',
                      textCapitalization: TextCapitalization.words,
                      validator: (v) => (v ?? '').trim().length < 2
                          ? 'Enter your name'
                          : null,
                    ),
                    _label('Phone number', required: true),
                    _field(
                      controller: _phone,
                      hint: 'Enter your number',
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      prefix: const _IndiaPrefix(),
                      validator: (v) => (v ?? '').trim().length != 10
                          ? 'Enter a 10-digit number'
                          : null,
                    ),
                    const SizedBox(height: 10),
                    _section('Service details'),
                    _label('Select service', required: true),
                    _serviceSelector(),
                    _label('Service location', required: true),
                    _field(
                      controller: _location,
                      hint: 'Enter your area/locality',
                      textCapitalization: TextCapitalization.words,
                      validator: (v) =>
                          (v ?? '').trim().isEmpty ? 'Enter your area' : null,
                    ),
                    _label('What do you need?'),
                    _field(
                      controller: _message,
                      hint: 'Describe your requirement briefly.....',
                      maxLines: 5,
                      radius: 16,
                    ),
                    const SizedBox(height: 20),
                    _section('Preferred contact method'),
                    Row(
                      children: [
                        _radio('Phone call', 'phone'),
                        const SizedBox(width: 12),
                        _radio('WhatsApp', 'whatsapp'),
                      ],
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      height: 46,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: ServiceColors.primary,
                          disabledBackgroundColor: ServiceColors.primary
                              .withValues(alpha: 0.6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Submit Enquiry',
                                style: servicePoppins(
                                  size: 16,
                                  weight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Center(
                      child: Text(
                        'our team will get in touch with you soon',
                        style: servicePoppins(size: 12.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _section(String text) => Padding(
    padding: const EdgeInsets.only(top: 14, bottom: 14),
    child: Text(text, style: servicePoppins(size: 17, weight: FontWeight.w500)),
  );

  Widget _label(String text, {bool required = false}) => Padding(
    padding: const EdgeInsets.only(top: 6, bottom: 10),
    child: Text.rich(
      TextSpan(
        text: text,
        style: servicePoppins(size: 14.5),
        children: [
          if (required)
            TextSpan(
              text: '*',
              style: servicePoppins(size: 14.5, color: _red),
            ),
        ],
      ),
    ),
  );

  OutlineInputBorder _outline(double radius, [Color color = _border]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide(color: color),
      );

  Widget _field({
    required TextEditingController controller,
    required String hint,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    TextCapitalization textCapitalization = TextCapitalization.none,
    Widget? prefix,
    int maxLines = 1,
    double radius = 22,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
        inputFormatters: inputFormatters,
        textCapitalization: textCapitalization,
        maxLines: maxLines,
        minLines: maxLines,
        style: servicePoppins(size: 13.5),
        decoration: InputDecoration(
          isDense: true,
          hintText: hint,
          hintStyle: servicePoppins(
            size: 13,
            weight: FontWeight.w300,
            color: ServiceColors.textSecondary,
          ),
          prefixIcon: prefix,
          prefixIconConstraints: const BoxConstraints(minWidth: 0),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14,
            vertical: maxLines > 1 ? 16 : 11,
          ),
          enabledBorder: _outline(radius),
          border: _outline(radius),
          focusedBorder: _outline(radius, ServiceColors.primary),
          errorBorder: _outline(radius, _red),
          focusedErrorBorder: _outline(radius, _red),
          errorStyle: servicePoppins(size: 11, color: _red),
        ),
      ),
    );
  }

  /// Description from GET /api/services/{id} for the chosen service.
  Widget _serviceDescription() {
    final id = _serviceFor(_service)?.id ?? '';
    if (id.isEmpty) return const SizedBox.shrink();
    final text =
        ref.watch(serviceDetailProvider(id)).valueOrNull?.description ?? '';
    if (text.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(left: 14, right: 14, top: 6),
      child: Text(
        text,
        style: servicePoppins(size: 11, color: ServiceColors.textSecondary),
      ),
    );
  }

  Widget _serviceSelector() {
    final missing = _service == null && _formKey.currentState != null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _pickService,
            child: Container(
              height: 42,
              padding: const EdgeInsets.only(left: 14, right: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: missing ? _red : _border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _service ?? 'Choose a service',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: _service == null
                          ? servicePoppins(
                              size: 13,
                              weight: FontWeight.w300,
                              color: ServiceColors.textSecondary,
                            )
                          : servicePoppins(size: 13.5),
                    ),
                  ),
                  const Icon(Icons.keyboard_arrow_down_rounded, size: 22),
                ],
              ),
            ),
          ),
          if (missing)
            Padding(
              padding: const EdgeInsets.only(left: 14, top: 6),
              child: Text(
                'Choose a service',
                style: servicePoppins(size: 11, color: _red),
              ),
            ),
          if (!missing) _serviceDescription(),
        ],
      ),
    );
  }

  Widget _radio(String label, String value) {
    final selected = _contact == value;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _contact = value),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.black, width: 1.2),
            ),
            child: selected
                ? const DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      shape: BoxShape.circle,
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 8),
          Text(label, style: servicePoppins(size: 13)),
        ],
      ),
    );
  }
}

class _IndiaPrefix extends StatelessWidget {
  const _IndiaPrefix();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, right: 8),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('🇮🇳', style: TextStyle(fontSize: 18)),
          const SizedBox(width: 2),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 20),
          const SizedBox(width: 4),
          Text('+91', style: servicePoppins(size: 13.5)),
        ],
      ),
    );
  }
}

/// Figma "Enquiry Submitted" popup. Pops `true` for Back to home.
class EnquirySubmittedDialog extends StatelessWidget {
  const EnquirySubmittedDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 22),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 26),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            // Blue slab peeking out under the card (Figma).
            Positioned(
              left: 18,
              right: 18,
              bottom: -26,
              height: 60,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: ServiceColors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 40),
              padding: const EdgeInsets.fromLTRB(18, 78, 18, 26),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Enquiry Submitted',
                    textAlign: TextAlign.center,
                    style: servicePoppins(size: 24, weight: FontWeight.w500),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Thank you for reaching out. We've received your enquiry\n"
                    'Our service provider will contact you within 15 - 20 minutes.',
                    textAlign: TextAlign.center,
                    style: servicePoppins(
                      size: 12.5,
                      color: ServiceColors.textSecondary,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 200,
                    height: 44,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: ServiceColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      onPressed: () => Navigator.of(context).pop(true),
                      child: Text(
                        'Back to home',
                        style: servicePoppins(size: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 92,
              height: 92,
              decoration: const BoxDecoration(
                color: ServiceColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 60,
              ),
            ),
            Positioned(
              top: 58,
              right: 16,
              child: GestureDetector(
                onTap: () => Navigator.of(context).pop(false),
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Opens the enquiry form — the one booking entry point for Our Services.
void openServiceEnquiry(BuildContext context, ServiceEnquiryArgs args) {
  context.push(AppRouter.serviceEnquiry, extra: args);
}
