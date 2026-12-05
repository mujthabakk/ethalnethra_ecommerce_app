import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/auth_providers.dart';
import '../providers/location_user_providers.dart';
import 'app_network_image.dart';

/// The signed-in user's profile picture for home-screen headers.
///
/// Only real data: `avatar_url` from the API; when there is none, the
/// user's initials; guests get a plain person icon. Never a sample photo.
class UserAvatar extends ConsumerWidget {
  const UserAvatar({
    super.key,
    this.size = 46,
    this.color = const Color(0xFF2F6FB5),
  });

  final double size;

  /// Background for the initials / person icon.
  final Color color;

  static String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final storage = ref.watch(authStorageProvider);
    final loggedIn = storage.isLoggedIn;
    final url = loggedIn
        ? (ref.watch(avatarUrlProvider).valueOrNull ?? '').trim()
        : '';
    final initials = loggedIn ? _initials(storage.user?.name ?? '') : '';

    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: color,
      child: initials.isEmpty
          ? Icon(Icons.person, color: Colors.white, size: size * 0.55)
          : Text(
              initials,
              style: GoogleFonts.poppins(
                fontSize: size * 0.36,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
    );

    Widget child = fallback;
    if (url.isNotEmpty) {
      child = url.startsWith('http')
          ? Image.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback,
            )
          : AppImage(path: url, width: size, height: size, fit: BoxFit.cover);
    }
    return ClipOval(
      child: SizedBox(width: size, height: size, child: child),
    );
  }
}
