import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/providers/location_user_providers.dart';
import '../../../../core/repositories/account_repository.dart';
import '../../../../core/repositories/content_repository.dart';
import '../../../../core/routes/app_router.dart';
import '../service_widgets.dart';
import 'account_widgets.dart';

/// Black pill accordion (FAQ / privacy sections).
class _Accordion extends StatefulWidget {
  const _Accordion({required this.title, required this.body});

  final String title;
  final String body;

  @override
  State<_Accordion> createState() => _AccordionState();
}

class _AccordionState extends State<_Accordion> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () => setState(() => _open = !_open),
            child: Container(
              constraints: const BoxConstraints(minHeight: 34),
              padding: const EdgeInsets.fromLTRB(14, 8, 12, 8),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: servicePoppins(
                        size: 10.5,
                        weight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _open ? 0.5 : 0,
                    duration: const Duration(milliseconds: 180),
                    child: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 180),
            crossFadeState: _open
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: const SizedBox(width: double.infinity),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
              child: Text(
                widget.body,
                style: servicePoppins(size: 12.5, height: 1.55),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── Help & Support ─────────────────────────

class ServiceHelpScreen extends ConsumerStatefulWidget {
  const ServiceHelpScreen({super.key});

  @override
  ConsumerState<ServiceHelpScreen> createState() => _ServiceHelpScreenState();
}

class _ServiceHelpScreenState extends ConsumerState<ServiceHelpScreen> {
  final _search = TextEditingController();
  String _query = '';
  bool _allFaqs = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(helpCenterProvider);
    return AccountScaffold(
      title: 'Help & Support',
      body: async.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(helpCenterProvider),
        ),
        data: (help) {
          final q = _query.trim().toLowerCase();
          final faqs = help.faqs
              .where(
                (f) =>
                    q.isEmpty ||
                    f.question.toLowerCase().contains(q) ||
                    f.answer.toLowerCase().contains(q),
              )
              .toList();
          final shown = _allFaqs || q.isNotEmpty ? faqs : faqs.take(3).toList();

          return ListView(
            physics: const BouncingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              24,
              10,
              24,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              _banner(),
              const SizedBox(height: 18),
              Container(
                height: 38,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6E6E6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, size: 18),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _search,
                        onChanged: (v) => setState(() => _query = v),
                        style: servicePoppins(size: 12.5),
                        decoration: InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Search for help...',
                          hintStyle: servicePoppins(
                            size: 12,
                            weight: FontWeight.w300,
                            color: AccountColors.grey,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (q.isEmpty) ...[
                const SizedBox(height: 22),
                _titleRow(
                  'Popular Topics',
                  'View all',
                  () => setState(() => _allFaqs = true),
                ),
                const SizedBox(height: 12),
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 156 / 58,
                  children: [
                    for (final t in _topics())
                      _Topic(
                        icon: _topicIcon(t.key, t.icon),
                        title: t.title,
                        subtitle: t.subtitle,
                        onTap: () => _openTopic(t.key),
                      ),
                  ],
                ),
                const SizedBox(height: 26),
                Text(
                  'Need More Help?',
                  style: servicePoppins(size: 14, weight: FontWeight.w500),
                ),
                const SizedBox(height: 6),
                Text(
                  'Get in touch with our support team.',
                  style: servicePoppins(size: 12, weight: FontWeight.w300),
                ),
                const SizedBox(height: 18),
                _contactCard(help.support),
              ],
              const SizedBox(height: 26),
              _titleRow(
                'Frequently Asked Questions',
                _allFaqs || faqs.length <= 3 || q.isNotEmpty
                    ? null
                    : 'View all',
                () => setState(() => _allFaqs = true),
              ),
              const SizedBox(height: 12),
              if (shown.isEmpty)
                Text(
                  q.isEmpty
                      ? 'No questions published yet'
                      : 'No answers match "$_query"',
                  style: servicePoppins(size: 12.5, color: AccountColors.grey),
                ),
              for (final f in shown)
                _Accordion(title: f.question, body: f.answer),
            ],
          );
        },
      ),
    );
  }

  /// GET /api/help/topics, falling back to the 4 design topics.
  List<HelpTopic> _topics() {
    final api =
        ref.watch(helpTopicsProvider).valueOrNull ?? const <HelpTopic>[];
    if (api.isNotEmpty) return api;
    return const [
      HelpTopic(
        key: 'services',
        title: 'My bookings',
        subtitle: 'Track, cancel or modify your bookings',
      ),
      HelpTopic(
        key: 'rewards',
        title: 'Rewards & Points',
        subtitle: 'Learn about rewards and redeem points',
      ),
      HelpTopic(
        key: 'payments',
        title: 'Payments & Offers',
        subtitle: 'Payment methods, offers and more',
      ),
      HelpTopic(
        key: 'account',
        title: 'Account & Profile',
        subtitle: 'Manage your profile and preferences',
      ),
    ];
  }

  IconData _topicIcon(String key, String icon) {
    switch (icon.isNotEmpty ? icon : key) {
      case 'local_shipping':
      case 'orders':
        return Icons.local_shipping_outlined;
      case 'payments':
        return Icons.credit_card;
      case 'handyman':
      case 'services':
        return Icons.work_outline;
      case 'stars':
      case 'rewards':
        return Icons.emoji_events_outlined;
      case 'verified_user':
      case 'account':
        return Icons.person_outline;
    }
    return Icons.help_outline;
  }

  void _openTopic(String key) {
    switch (key) {
      case 'orders':
        context.push(AppRouter.v2OrderTracking);
      case 'services':
        context.push(AppRouter.serviceBookings);
      case 'rewards':
        context.push(AppRouter.serviceRewards);
      case 'account':
        context.push(AppRouter.serviceProfile);
      default:
        setState(() {
          _search.text = key == 'payments' ? 'pay' : key;
          _query = _search.text;
        });
    }
  }

  Widget _banner() {
    return Container(
      height: 128,
      padding: const EdgeInsets.fromLTRB(20, 16, 10, 16),
      decoration: BoxDecoration(
        color: const Color(0xFFD3E9FC),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How can we\nhelp  you today ?',
                  style: servicePoppins(
                    size: 17,
                    weight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Find answers, get support\nor reach out to us',
                  style: servicePoppins(size: 11, color: AccountColors.grey),
                ),
              ],
            ),
          ),
          Icon(
            Icons.headset_mic_rounded,
            size: 84,
            color: Colors.blueGrey.shade300,
          ),
        ],
      ),
    );
  }

  Widget _titleRow(String title, String? action, VoidCallback onAction) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: servicePoppins(size: 14, weight: FontWeight.w500),
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(
              action,
              style: servicePoppins(size: 12.5, color: AccountColors.blue),
            ),
          ),
      ],
    );
  }

  Widget _contactCard(SupportContacts s) {
    Widget item(IconData icon, String title, String sub, VoidCallback onTap) {
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Column(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 24),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: servicePoppins(size: 12.5, weight: FontWeight.w500),
              ),
              const SizedBox(height: 4),
              Text(
                sub,
                textAlign: TextAlign.center,
                style: servicePoppins(size: 9, color: AccountColors.grey),
              ),
            ],
          ),
        ),
      );
    }

    Widget divider() =>
        Container(width: 1, height: 70, color: const Color(0xFF6E6E6E));

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AccountColors.chip,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF6FA8DC)),
      ),
      child: Row(
        children: [
          item(
            Icons.chat_bubble_outline,
            'Live Chat',
            'Chat with us\ninstantly',
            () => openWhatsApp(
              context,
              s.whatsapp.isNotEmpty ? s.whatsapp : s.phone,
            ),
          ),
          divider(),
          item(
            Icons.mail_outline,
            'Email Us',
            "We'll reply\nsoon",
            () => emailTo(context, s.email, subject: 'Ethalnethra support'),
          ),
          divider(),
          item(
            Icons.call_outlined,
            'Call Us',
            '24/7\nsupport',
            () => callNumber(context, s.phone),
          ),
        ],
      ),
    );
  }
}

class _Topic extends StatelessWidget {
  const _Topic({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 6, 4, 6),
        decoration: BoxDecoration(
          color: AccountColors.chip,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0xFF6FA8DC)),
        ),
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: const BoxDecoration(
                color: AccountColors.blue,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: servicePoppins(size: 10, weight: FontWeight.w500),
                  ),
                  Text(
                    subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: servicePoppins(
                      size: 8,
                      color: AccountColors.grey,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
  }
}

// ────────────────────────── Privacy Policy ──────────────────────────

class ServicePrivacyScreen extends ConsumerWidget {
  const ServicePrivacyScreen({super.key});

  List<({String title, String content})> _sections(PrivacyPolicy p) {
    if (p.sections.isNotEmpty) {
      return [
        for (var i = 0; i < p.sections.length; i++)
          (
            title: RegExp(r'^\d').hasMatch(p.sections[i].title)
                ? p.sections[i].title
                : '${i + 1}.${p.sections[i].title}',
            content: p.sections[i].content,
          ),
      ];
    }
    // Server sends one text block: split paragraphs, keep Contact last.
    final paragraphs = p.content
        .split(RegExp(r'\n\s*\n'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final out = <({String title, String content})>[];
    if (paragraphs.isNotEmpty) {
      out.add((
        title: '1.Our Privacy Policy',
        content: paragraphs.join('\n\n'),
      ));
    }
    if (p.contactEmail.isNotEmpty) {
      out.add((
        title: '${out.length + 1}.Contact Us',
        content: 'Questions about your data? Email ${p.contactEmail}',
      ));
    }
    return out;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(privacyPolicyProvider);
    return AccountScaffold(
      title: 'Privacy Policy',
      body: async.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(privacyPolicyProvider),
        ),
        data: (p) {
          final sections = _sections(p);
          final heading = p.title.toLowerCase().contains('ethalnethra')
              ? p.title
              : 'Ethalnethra ${p.title}';
          final fullText = [
            heading,
            if (p.lastUpdated.isNotEmpty) 'Last updated: ${p.lastUpdated}',
            for (final s in sections) '${s.title}\n${s.content}',
          ].join('\n\n');

          return ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              22,
              16,
              22,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Text(
                  heading,
                  style: servicePoppins(
                    size: 22,
                    weight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Text(
                      'Last updated: ${p.lastUpdated.isEmpty ? '—' : formatMonthYear(p.lastUpdated)}',
                      style: servicePoppins(size: 13),
                    ),
                    Container(
                      width: 1,
                      height: 26,
                      margin: const EdgeInsets.symmetric(horizontal: 14),
                      color: const Color(0xFF6E6E6E),
                    ),
                    GestureDetector(
                      onTap: () => showDialog<void>(
                        context: context,
                        builder: (d) => AlertDialog(
                          title: Text(
                            "What's new?",
                            style: servicePoppins(size: 17),
                          ),
                          content: Text(
                            [
                              if (p.version.isNotEmpty) 'Version ${p.version}',
                              if (p.lastUpdated.isNotEmpty)
                                'Updated on ${formatDay(p.lastUpdated, weekday: false)}',
                            ].join('\n'),
                            style: servicePoppins(size: 13.5),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(d),
                              child: const Text('OK'),
                            ),
                          ],
                        ),
                      ),
                      child: Text(
                        "What's new?",
                        style: servicePoppins(
                          size: 13,
                          color: AccountColors.blue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: GestureDetector(
                  onTap: () async {
                    await Clipboard.setData(ClipboardData(text: fullText));
                    if (context.mounted) {
                      showAccountSnack(
                        context,
                        'Policy copied. Paste it into any app to print.',
                      );
                    }
                  },
                  child: Row(
                    children: [
                      const Icon(Icons.print_outlined, size: 24),
                      const SizedBox(width: 14),
                      Text(
                        'Print',
                        style: servicePoppins(
                          size: 13,
                          color: AccountColors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.fromLTRB(6, 12, 14, 12),
                decoration: BoxDecoration(
                  color: AccountColors.chip,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: const Color(0xFF6FA8DC)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: AccountColors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shield,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Your privacy is important to us. This Privacy Policy '
                        'explains what personal data Ethalnethra collects, how '
                        'we use it, and the choices you have.',
                        style: servicePoppins(
                          size: 10.5,
                          color: const Color(0xFF4A4A4A),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              if (sections.isEmpty)
                Text(
                  'The privacy policy has not been published yet.',
                  style: servicePoppins(size: 13, color: AccountColors.grey),
                ),
              for (final s in sections)
                _Accordion(title: s.title, body: s.content),
            ],
          );
        },
      ),
    );
  }
}

// ───────────────────────────── About App ─────────────────────────────

final _packageInfoProvider = FutureProvider<PackageInfo>((ref) {
  return PackageInfo.fromPlatform();
});

/// True when [server] is a higher dotted version than [installed].
bool _isNewer(String server, String installed) {
  List<int> parts(String v) =>
      v.split(RegExp(r'[.+-]')).map((e) => int.tryParse(e) ?? 0).toList();
  final a = parts(server);
  final b = parts(installed);
  for (var i = 0; i < 3; i++) {
    final x = i < a.length ? a[i] : 0;
    final y = i < b.length ? b[i] : 0;
    if (x != y) return x > y;
  }
  return false;
}

class ServiceAboutScreen extends ConsumerWidget {
  const ServiceAboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final about = ref.watch(aboutProvider);
    final installed =
        ref.watch(_packageInfoProvider).valueOrNull?.version ?? '';
    final support = ref.watch(helpCenterProvider).valueOrNull?.support;

    return AccountScaffold(
      title: 'About App',
      body: about.when(
        loading: () => const AccountLoading(),
        error: (e, _) => AccountError(
          error: e,
          onRetry: () => ref.invalidate(aboutProvider),
        ),
        data: (map) {
          final appName = '${map['app_name'] ?? ''}'.trim();
          final description = '${map['description'] ?? ''}'.trim();
          // latest_version (28 Nov) with fallback to the older `version`.
          final serverVersion =
              '${map['latest_version'] ?? map['version'] ?? ''}'.trim();
          final minVersion = '${map['min_version'] ?? ''}'.trim();
          final storeUrl =
              '${(Theme.of(context).platform == TargetPlatform.iOS ? map['ios_store_url'] : map['android_store_url']) ?? ''}'
                  .trim();
          final version = installed.isNotEmpty
              ? installed
              : '${map['version'] ?? ''}'.trim();

          return ListView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              24,
              24,
              24,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              Text(
                'About ${appName.isEmpty ? 'Ethalnethra' : appName}',
                style: servicePoppins(size: 14, weight: FontWeight.w600),
              ),
              const SizedBox(height: 14),
              Text(
                description.isEmpty
                    ? 'Ethalnethra is your one-stop platform for everyday '
                          'services.'
                    : description,
                style: servicePoppins(
                  size: 14,
                  color: const Color(0xFF5A5A5A),
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 30),
              Text(
                'App Details',
                style: servicePoppins(size: 14, weight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFBDBDBD)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.language, size: 26),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'App Version',
                            style: servicePoppins(
                              size: 12,
                              color: AccountColors.grey,
                            ),
                          ),
                          Text(
                            version.isEmpty ? '—' : version,
                            style: servicePoppins(
                              size: 14,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () async {
                        final newer =
                            serverVersion.isNotEmpty &&
                            installed.isNotEmpty &&
                            _isNewer(serverVersion, installed);
                        if (!newer) {
                          showAccountSnack(
                            context,
                            'You are on the latest version',
                          );
                          return;
                        }
                        final required =
                            minVersion.isNotEmpty &&
                            _isNewer(minVersion, installed);
                        if (storeUrl.isEmpty) {
                          showAccountSnack(
                            context,
                            'Version $serverVersion is available. Update from the store.',
                          );
                          return;
                        }
                        final go = await showDialog<bool>(
                          context: context,
                          builder: (d) => AlertDialog(
                            title: Text(
                              required ? 'Update required' : 'Update available',
                              style: servicePoppins(size: 17),
                            ),
                            content: Text(
                              'Version $serverVersion is available.',
                              style: servicePoppins(size: 13.5),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(d, false),
                                child: const Text('Later'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(d, true),
                                child: const Text('Update'),
                              ),
                            ],
                          ),
                        );
                        if (go == true) {
                          await launchUrl(
                            Uri.parse(storeUrl),
                            mode: LaunchMode.externalApplication,
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AccountColors.blue,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Check for updates',
                              style: servicePoppins(
                                size: 11.5,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              Text(
                'More Information',
                style: servicePoppins(size: 14, weight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFBDBDBD)),
                ),
                child: Column(
                  children: [
                    _infoRow(
                      Icons.privacy_tip_outlined,
                      'Privacy Policy',
                      () => context.push(AppRouter.servicePrivacy),
                    ),
                    const Divider(height: 1, color: AccountColors.divider),
                    _infoRow(
                      Icons.help_outline,
                      'Help & Support',
                      () => context.push(AppRouter.serviceHelp),
                    ),
                    const Divider(height: 1, color: AccountColors.divider),
                    _infoRow(
                      Icons.call_outlined,
                      'Call Us',
                      () => callNumber(context, support?.phone ?? ''),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          children: [
            Icon(icon, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: servicePoppins(size: 12, weight: FontWeight.w500),
              ),
            ),
            const Icon(Icons.chevron_right, size: 20),
          ],
        ),
      ),
    );
  }
}
