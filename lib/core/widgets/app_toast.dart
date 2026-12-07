import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum ToastType { info, success, error }

OverlayEntry? _current;
Timer? _timer;

/// Shows a short floating toast above everything (bottom sheets, dialogs,
/// bottom nav). Replaces the app's old snackbars. A new toast replaces the
/// one on screen.
///
/// [type] is guessed from [message] when omitted: error words show red,
/// success words green, anything else dark.
void showAppToast(
  BuildContext context,
  Object? message, {
  ToastType? type,
  Duration duration = const Duration(milliseconds: 2600),
}) {
  final text = _clean(message);
  if (text.isEmpty) return;
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;

  _dismiss();
  final entry = OverlayEntry(
    builder: (_) => _ToastView(text: text, type: type ?? _guessType(text)),
  );
  _current = entry;
  overlay.insert(entry);
  _timer = Timer(duration, _dismiss);
}

void _dismiss() {
  _timer?.cancel();
  _timer = null;
  _current?.remove();
  _current = null;
}

/// Turns exceptions into readable text: the server's `message` for API
/// errors, a plain sentence for network errors, "Exception: x" → "x".
String _clean(Object? message) {
  return friendlyErrorText(message);
}

/// Readable text for any error (public version of the toast cleaner).
String friendlyErrorText(Object? message) {
  if (message is DioException) return friendlyDioMessage(message);
  var s = (message ?? '').toString().trim();
  for (final prefix in const [
    'Exception: ',
    'ApiException: ',
    'AuthApiException: ',
  ]) {
    if (s.startsWith(prefix)) s = s.substring(prefix.length).trim();
  }
  if (s.startsWith('DioException')) {
    return 'Something went wrong. Please try again.';
  }
  return s;
}

/// Short user-facing text for a failed request.
String friendlyDioMessage(DioException e) {
  final data = e.response?.data;
  if (data is Map) {
    // 422: the field error (e.g. errors.coupon_code) is more useful than
    // Laravel's generic "The given data was invalid.".
    final errors0 = data['errors'];
    if (e.response?.statusCode == 422 && errors0 is Map) {
      for (final v in errors0.values) {
        if (v is List && v.isNotEmpty) return v.first.toString();
        if (v is String && v.isNotEmpty) return v;
      }
    }
    final msg = data['message'] ?? data['error'];
    if (msg is String && msg.trim().isNotEmpty) return msg.trim();
    final errors = data['errors'];
    if (errors is Map && errors.isNotEmpty) {
      final first = errors.values.first;
      if (first is List && first.isNotEmpty) return first.first.toString();
    }
  }
  switch (e.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.sendTimeout:
      return 'No internet connection. Please try again.';
    default:
      break;
  }
  return switch (e.response?.statusCode) {
    401 => 'Please log in to continue',
    404 => 'This item is no longer available',
    422 => 'Please check the details and try again',
    int code when code >= 500 => 'Server is busy. Please try again shortly.',
    _ => 'Something went wrong. Please try again.',
  };
}

ToastType _guessType(String text) {
  final t = text.toLowerCase();
  const errorWords = [
    'error',
    'fail',
    'could not',
    'couldn\'t',
    'cannot',
    'can\'t',
    'invalid',
    'enter ',
    'please',
    'required',
    'not found',
    'wrong',
    'must',
    'first',
    'unable',
    'denied',
    'expired',
    'network',
    'timeout',
    'unauthenticated',
  ];
  const successWords = [
    'added',
    'saved',
    'success',
    'sent',
    'updated',
    'removed',
    'cancelled',
    'copied',
    'submitted',
    'placed',
    'deleted',
    'claimed',
    'done',
  ];
  if (errorWords.any(t.contains)) return ToastType.error;
  if (successWords.any(t.contains)) return ToastType.success;
  return ToastType.info;
}

class _ToastView extends StatefulWidget {
  const _ToastView({required this.text, required this.type});

  final String text;
  final ToastType type;

  @override
  State<_ToastView> createState() => _ToastViewState();
}

class _ToastViewState extends State<_ToastView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  )..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (Color bg, IconData icon) = switch (widget.type) {
      ToastType.error => (const Color(0xFFD32F2F), Icons.error_outline_rounded),
      ToastType.success => (
        const Color(0xFF2E7D32),
        Icons.check_circle_outline_rounded,
      ),
      ToastType.info => (const Color(0xFF1F2933), Icons.info_outline_rounded),
    };
    final media = MediaQuery.of(context);
    // Sit above the keyboard when it is open, otherwise above the bottom nav.
    final bottom = media.viewInsets.bottom > 0
        ? media.viewInsets.bottom + 16
        : media.padding.bottom + 96;

    return Positioned(
      left: 24,
      right: 24,
      bottom: bottom,
      child: IgnorePointer(
        child: FadeTransition(
          opacity: _c,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.4),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: _c, curve: Curves.easeOut)),
            child: Center(
              child: Material(
                color: bg,
                elevation: 6,
                borderRadius: BorderRadius.circular(14),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, color: Colors.white, size: 20),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          widget.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
