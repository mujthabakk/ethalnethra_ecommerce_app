import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/providers/location_user_providers.dart';
import '../../core/providers/marketplace_providers.dart';
import '../../core/repositories/marketplace_repository.dart';
import 'service/service_data.dart';
import 'service/service_widgets.dart';

import '../../core/widgets/app_toast.dart';

class V2HelpScreen extends ConsumerWidget {
  const V2HelpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faqs = ref.watch(helpFaqsProvider);
    return _page(
      context,
      title: 'Help & Support',
      body: faqs.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (items) {
          if (items.isEmpty) {
            return const Center(child: Text('No help topics yet'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final item in items)
                ExpansionTile(
                  title: Text(
                    item.question,
                    style: GoogleFonts.poppins(fontSize: 14),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                      child: Text(
                        item.answer,
                        style: GoogleFonts.poppins(fontSize: 13),
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class V2AboutScreen extends ConsumerWidget {
  const V2AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final about = ref.watch(aboutProvider);
    return _page(
      context,
      title: 'About the app',
      body: about.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (map) {
          if (map.isEmpty)
            return const Center(child: Text('About is not published yet'));
          final lines =
              [
                    map['app_name'],
                    map['version'] == null ? null : 'Version ${map['version']}',
                    map['description'],
                    map['company'],
                    map['headquarters'],
                    map['website'],
                  ]
                  .whereType<Object>()
                  .map((e) => e.toString())
                  .where((e) => e.isNotEmpty);
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              for (final line in lines) ...[
                Text(
                  line,
                  style: GoogleFonts.poppins(fontSize: 14, height: 1.4),
                ),
                const SizedBox(height: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class V2RewardsScreen extends ConsumerWidget {
  const V2RewardsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(rewardWalletProvider);
    return _page(
      context,
      title: 'Your rewards',
      body: wallet.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(e.toString())),
        data: (map) {
          final coins = map['reward_coins']?.toString() ?? '0';
          final rupees = map['rupee_value']?.toString() ?? '0';
          final tx = map['transactions'];
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                '$coins coins',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Worth Rs $rupees',
                style: GoogleFonts.poppins(fontSize: 14),
              ),
              const SizedBox(height: 16),
              if (tx is List)
                for (final item in tx.whereType<Map>())
                  Material(
                    type: MaterialType.transparency,
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text((item['remarks'] ?? '').toString()),
                      subtitle: Text((item['date'] ?? '').toString()),
                      trailing: Text('${item['coins'] ?? ''}'),
                    ),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class ServiceBookingsScreen extends ConsumerWidget {
  const ServiceBookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(serviceBookingsProvider);
    return ServiceScaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ServicePageHeader(title: 'My bookings'),
            Expanded(
              child: bookings.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text(e.toString())),
                data: (items) {
                  if (items.isEmpty) {
                    return const Center(child: Text('No bookings yet'));
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) => _bookingTile(items[i]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingTile(ServiceBooking item) {
    return ServiceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.providerName, style: servicePoppins(size: 15)),
          Text(
            '${item.date}  ${item.timeSlot}',
            style: servicePoppins(size: 12),
          ),
          Text(
            'Rs ${item.amount}  ${item.status}',
            style: servicePoppins(size: 12),
          ),
          if (item.addressLine.isNotEmpty)
            Text(item.addressLine, style: servicePoppins(size: 12)),
        ],
      ),
    );
  }
}

class ServiceChatScreen extends ConsumerStatefulWidget {
  const ServiceChatScreen({super.key, required this.provider});

  final ServiceProvider provider;

  @override
  ConsumerState<ServiceChatScreen> createState() => _ServiceChatScreenState();
}

class _ServiceChatScreenState extends ConsumerState<ServiceChatScreen> {
  final _text = TextEditingController();
  List<ChatMessage> _messages = const [];
  var _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final items = await ref
          .read(marketplaceRepositoryProvider)
          .fetchChat(widget.provider.id);
      if (mounted) setState(() => _messages = items);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _send() async {
    final text = _text.text.trim();
    if (text.isEmpty || widget.provider.id.isEmpty) return;
    _text.clear();
    try {
      await ref
          .read(marketplaceRepositoryProvider)
          .sendChat(widget.provider.id, text);
      await _load();
    } catch (e) {
      if (!mounted) return;
      showAppToast(context, e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ServiceScaffold(
      body: SafeArea(
        child: Column(
          children: [
            ServicePageHeader(title: widget.provider.name),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: [
                        for (final m in _messages)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              '${m.from}: ${m.text}',
                              style: servicePoppins(size: 14),
                            ),
                          ),
                      ],
                    ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _text,
                      decoration: const InputDecoration(hintText: 'Message'),
                    ),
                  ),
                  IconButton(onPressed: _send, icon: const Icon(Icons.send)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _page(
  BuildContext context, {
  required String title,
  required Widget body,
}) {
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      title: Text(
        title,
        style: GoogleFonts.poppins(fontSize: 16, color: Colors.black),
      ),
      leading: IconButton(
        onPressed: () => context.pop(),
        icon: const Icon(Icons.arrow_back),
      ),
    ),
    body: body,
  );
}
