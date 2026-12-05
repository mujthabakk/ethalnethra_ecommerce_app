import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/api/api_endpoints.dart';
import '../../core/providers/auth_providers.dart';
import '../../core/widgets/app_toast.dart';

/// In-app chat with the delivery driver:
/// GET/POST /api/orders/{id}/driver-chat (shop) or
/// /api/kitchen/orders/{id}/driver-chat (kitchen).
class DriverChatScreen extends ConsumerStatefulWidget {
  const DriverChatScreen({
    super.key,
    required this.orderId,
    this.kitchen = false,
    this.driverName = '',
  });

  final String orderId;
  final bool kitchen;
  final String driverName;

  @override
  ConsumerState<DriverChatScreen> createState() => _DriverChatScreenState();
}

class _ChatMessage {
  const _ChatMessage(this.text, this.mine, this.time);
  final String text;
  final bool mine;
  final String time;
}

class _DriverChatScreenState extends ConsumerState<DriverChatScreen> {
  static const _green = Color(0xFF0E5A03);

  final _input = TextEditingController();
  final _scroll = ScrollController();
  List<_ChatMessage> _messages = const [];
  bool _loading = true;
  bool _sending = false;
  Timer? _poll;

  String get _path => widget.kitchen
      ? ApiEndpoints.kitchenOrderDriverChat(widget.orderId)
      : ApiEndpoints.orderDriverChat(widget.orderId);

  @override
  void initState() {
    super.initState();
    _load();
    // Simple refresh while the chat is open.
    _poll = Timer.periodic(
      const Duration(seconds: 8),
      (_) => _load(quiet: true),
    );
  }

  @override
  void dispose() {
    _poll?.cancel();
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  List<_ChatMessage> _parse(dynamic data) {
    dynamic raw = data;
    if (data is Map) {
      raw = data['messages'] ?? data['data'] ?? data['chat'] ?? const [];
    }
    if (raw is! List) return const [];
    return raw
        .whereType<Map>()
        .map((m) {
          final text = '${m['message'] ?? m['text'] ?? m['body'] ?? ''}';
          final sender = '${m['sender'] ?? m['from'] ?? m['sender_type'] ?? ''}'
              .toLowerCase();
          final mine =
              m['is_mine'] == true ||
              m['mine'] == true ||
              sender == 'customer' ||
              sender == 'user' ||
              sender == 'me';
          final time = '${m['time'] ?? m['created_at'] ?? ''}';
          return _ChatMessage(
            text,
            mine,
            time.length > 16 ? time.substring(11, 16) : time,
          );
        })
        .where((m) => m.text.isNotEmpty)
        .toList();
  }

  Future<void> _load({bool quiet = false}) async {
    try {
      final res = await ref.read(dioProvider).get<dynamic>(_path);
      if (!mounted) return;
      final next = _parse(res.data);
      final grew = next.length != _messages.length;
      setState(() {
        _messages = next;
        _loading = false;
      });
      if (grew) _toBottom();
    } on DioException catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      if (!quiet) showAppToast(context, e);
    }
  }

  void _toBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      await ref.read(dioProvider).post<dynamic>(_path, data: {'message': text});
      _input.clear();
      await _load(quiet: true);
    } on DioException catch (e) {
      if (mounted) showAppToast(context, e);
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        title: Text(
          widget.driverName.isEmpty ? 'Delivery partner' : widget.driverName,
          style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _messages.isEmpty
                  ? Center(
                      child: Text(
                        'Send a message to your delivery partner',
                        style: GoogleFonts.poppins(color: Colors.black54),
                      ),
                    )
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.all(16),
                      itemCount: _messages.length,
                      itemBuilder: (context, i) {
                        final m = _messages[i];
                        return Align(
                          alignment: m.mine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 9,
                            ),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.sizeOf(context).width * 0.75,
                            ),
                            decoration: BoxDecoration(
                              color: m.mine ? _green : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  m.text,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13.5,
                                    color: m.mine ? Colors.white : Colors.black,
                                  ),
                                ),
                                if (m.time.isNotEmpty)
                                  Text(
                                    m.time,
                                    style: GoogleFonts.poppins(
                                      fontSize: 10,
                                      color: m.mine
                                          ? Colors.white70
                                          : Colors.black45,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: 'Type a message',
                        filled: true,
                        fillColor: const Color(0xFFF0F2F0),
                        isDense: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    onPressed: _sending ? null : _send,
                    icon: const Icon(Icons.send_rounded, color: _green),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
