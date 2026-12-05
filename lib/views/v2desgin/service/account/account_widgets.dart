import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/api/api_exception.dart';
import '../../../../core/repositories/account_repository.dart';
import '../../../../core/routes/app_router.dart';
import '../service_widgets.dart';

import '../../../../core/widgets/app_toast.dart';

/// Account / support pages (Figma "ethalnethra profile").
/// Colours for the shared profile layout (Services blue, Mart green,
/// Kitchen yellow). Same layout everywhere, only the palette changes.
class ProfileTheme {
  const ProfileTheme({
    required this.accent,
    required this.soft,
    required this.avatarLight,
    required this.editChip,
    this.background,
  });

  /// Icons, invite button, pull-to-refresh.
  final Color accent;

  /// Icon tiles and the Refer & Earn card.
  final Color soft;

  /// Light end of the avatar gradient (dark end is [accent]).
  final Color avatarLight;

  /// "Edit Profile" pill.
  final Color editChip;

  /// Optional page gradient (Kitchen); plain white otherwise.
  final Gradient? background;

  static const services = ProfileTheme(
    accent: Color(0xFF0B6AAE),
    soft: Color(0xFFD8E6F3),
    avatarLight: Color(0xFF6FA8DC),
    editChip: Color(0xFF5E9BD1),
  );

  static const mart = ProfileTheme(
    accent: Color(0xFF3C7A32),
    soft: Color(0xFFDCECD9),
    avatarLight: Color(0xFF8BC37F),
    editChip: Color(0xFF5E9E53),
  );

  static const kitchen = ProfileTheme(
    accent: Color(0xFFB8860B),
    soft: Color(0xFFFDF0C4),
    avatarLight: Color(0xFFF5C842),
    editChip: Color(0xFFD9A21B),
    background: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFFFEFCBF), Color(0xFFFEFEEB), Color(0xFFFEFEFA)],
      stops: [0.0, 0.5, 1.0],
    ),
  );
}

/// Account screen colours. The accent follows the section the user came
/// from (Services blue, Mart green, Kitchen yellow) — see [use].
abstract final class AccountColors {
  static ProfileTheme _theme = ProfileTheme.services;

  /// Switch the account screens to a section's palette.
  static void use(ProfileTheme theme) => _theme = theme;

  /// 'mart', 'kitchen' or 'services' — the section in use.
  static String get section => identical(_theme, ProfileTheme.mart)
      ? 'mart'
      : identical(_theme, ProfileTheme.kitchen)
      ? 'kitchen'
      : 'services';

  static ProfileTheme get theme => _theme;
  static Color get blue => _theme.accent;
  static Color get chip => _theme.soft;
  static Color get editChip => _theme.editChip;
  static Color get light => _theme.avatarLight;
  static const Color backCircle = Color(0xFFEDEDED);
  static const Color divider = Color(0xFFD6D6D6);
  static const Color grey = Color(0xFF6E6E6E);
  static const Color cardGrey = Color(0xFFE7E7E7);
}

/// White page with grey back circle + centred title.
class AccountScaffold extends StatelessWidget {
  const AccountScaffold({
    super.key,
    required this.title,
    required this.body,
    this.bottom,
    this.action,
  });

  final String title;
  final Widget body;
  final Widget? bottom;

  /// Optional button on the right of the title bar (e.g. filter).
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        bottomNavigationBar: bottom,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
                child: SizedBox(
                  width: double
                      .infinity, // full width so back sits at the left edge
                  height: 42,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 50),
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: servicePoppins(
                            size: 16,
                            weight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        child: GestureDetector(
                          onTap: () => context.canPop()
                              ? context.pop()
                              : context.go(AppRouter.serviceHome),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: AccountColors.backCircle,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.arrow_back, size: 20),
                          ),
                        ),
                      ),
                      if (action != null) Positioned(right: 0, child: action!),
                    ],
                  ),
                ),
              ),
              Expanded(child: body),
            ],
          ),
        ),
      ),
    );
  }
}

/// Loading spinner in the account blue.
class AccountLoading extends StatelessWidget {
  const AccountLoading({super.key});

  @override
  Widget build(BuildContext context) =>
      Center(child: CircularProgressIndicator(color: AccountColors.blue));
}

/// Error state: 401 shows a Log in button, anything else a Retry.
class AccountError extends StatelessWidget {
  const AccountError({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  bool get _needsLogin =>
      error is ApiException && (error as ApiException).statusCode == 401 ||
      error.toString().toLowerCase().contains('log in') ||
      error.toString().contains('401');

  @override
  Widget build(BuildContext context) {
    final login = _needsLogin;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              login ? Icons.lock_outline : Icons.cloud_off_outlined,
              size: 44,
              color: AccountColors.blue,
            ),
            const SizedBox(height: 12),
            Text(
              login
                  ? 'Please log in to continue'
                  : 'Something went wrong. Please try again.',
              textAlign: TextAlign.center,
              style: servicePoppins(size: 14, color: AccountColors.grey),
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AccountColors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              onPressed: login
                  ? () => context.push(AppRouter.v2Login)
                  : onRetry,
              child: Text(
                login ? 'Log in' : 'Retry',
                style: servicePoppins(size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Centered grey empty message.
class AccountEmpty extends StatelessWidget {
  const AccountEmpty({super.key, required this.text, this.icon});

  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 44, color: AccountColors.chip),
              const SizedBox(height: 12),
            ],
            Text(
              text,
              textAlign: TextAlign.center,
              style: servicePoppins(size: 14, color: AccountColors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

/// Kept for existing callers; shows the app-wide toast.
void showAccountSnack(BuildContext context, String text) =>
    showAppToast(context, text);

String _digits(String v) => v.replaceAll(RegExp(r'[^\d+]'), '');

Future<void> callNumber(BuildContext context, String phone) async {
  if (phone.trim().isEmpty) {
    showAccountSnack(context, 'Phone number is not available yet');
    return;
  }
  final ok = await launchUrl(Uri(scheme: 'tel', path: _digits(phone)));
  if (!ok && context.mounted) showAccountSnack(context, 'Call $phone');
}

Future<void> emailTo(
  BuildContext context,
  String email, {
  String? subject,
}) async {
  if (email.trim().isEmpty) {
    showAccountSnack(context, 'Email is not available yet');
    return;
  }
  final ok = await launchUrl(
    Uri(
      scheme: 'mailto',
      path: email.trim(),
      query: subject == null ? null : 'subject=${Uri.encodeComponent(subject)}',
    ),
  );
  if (!ok && context.mounted) showAccountSnack(context, 'Email $email');
}

Future<void> openWhatsApp(BuildContext context, String phone) async {
  final digits = phone.replaceAll(RegExp(r'\D'), '');
  if (digits.isEmpty) {
    showAccountSnack(context, 'Chat is not available yet');
    return;
  }
  final ok = await launchUrl(
    Uri.parse('https://wa.me/$digits'),
    mode: LaunchMode.externalApplication,
  );
  if (!ok && context.mounted) showAccountSnack(context, 'WhatsApp $phone');
}

/// Copies the referral invite from GET /api/user/referral.
Future<void> shareReferral(BuildContext context, Referral? referral) async {
  final r = referral;
  if (r == null || (r.code.isEmpty && r.shareLink.isEmpty)) {
    return copyInvite(context);
  }
  final link = r.shareLink.isNotEmpty ? r.shareLink : 'https://ethalnethra.com';
  await Clipboard.setData(
    ClipboardData(
      text: 'Join me on Ethalnethra and use my code ${r.code}. $link',
    ),
  );
  if (context.mounted) {
    showAccountSnack(
      context,
      'Invite copied (code ${r.code}). Paste it to your friends.',
    );
  }
}

/// Copies an invite message (no share plugin in the project).
Future<void> copyInvite(BuildContext context, {String code = ''}) async {
  final text = code.isEmpty
      ? 'Join me on Ethalnethra — groceries, food and home services in one '
            'app. https://ethalnethra.com'
      : 'Join me on Ethalnethra and use my code $code. '
            'https://ethalnethra.com';
  await Clipboard.setData(ClipboardData(text: text));
  if (context.mounted) {
    showAccountSnack(context, 'Invite link copied. Paste it to your friends.');
  }
}

const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// "2026-11-27" → "Sat, 27 Nov 2026"; unparseable input is returned as-is.
String formatDay(String raw, {bool weekday = true}) {
  final d = DateTime.tryParse(raw.trim());
  if (d == null) return raw;
  final day = '${d.day} ${_months[d.month - 1]} ${d.year}';
  return weekday ? '${_weekdays[d.weekday - 1]}, $day' : day;
}

/// "2026-11-20" → "20 November 2026"-style month name for headings.
String formatMonthYear(String raw) {
  const full = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  final d = DateTime.tryParse(raw.trim());
  if (d == null) return raw;
  return '${full[d.month - 1]} ${d.year}';
}

/// Light-blue rounded icon tile used in menus.
class AccountIconTile extends StatelessWidget {
  const AccountIconTile({
    super.key,
    required this.icon,
    this.size = 40,
    this.filled = false,
  });

  final IconData icon;
  final double size;

  /// Solid blue with white icon (Saved Addresses / Notifications today).
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: filled ? AccountColors.blue : AccountColors.chip,
        borderRadius: BorderRadius.circular(size * 0.16),
      ),
      child: Icon(
        icon,
        size: size * 0.5,
        color: filled ? Colors.white : AccountColors.blue,
      ),
    );
  }
}
