import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../routes/app_router.dart';

bool _showing = false;

/// "Session expired" popup shown when the API rejects the saved token.
/// The session is already cleared; the button opens the login page.
/// Shows only once even if several requests fail together.
void showSessionExpiredPopup() {
  if (_showing) return;
  final context = AppRouter.rootNavigatorKey.currentContext;
  if (context == null) return;
  // Not on the login/onboarding screens themselves.
  final path = AppRouter.router.routeInformationProvider.value.uri.path;
  if (path.startsWith('/v2-login') ||
      path.startsWith('/v2-signup') ||
      path.startsWith('/v2-otp') ||
      path.startsWith('/v2-onboarding')) {
    return;
  }
  _showing = true;
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (d) => PopScope(
      canPop: false,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        icon: const Icon(
          Icons.lock_clock_outlined,
          size: 40,
          color: Color(0xFF0E5A03),
        ),
        title: Text(
          'Session expired',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        content: Text(
          'You have been logged out. Please log in again to continue.',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(fontSize: 13.5, color: Colors.black54),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0E5A03),
              foregroundColor: Colors.white,
              minimumSize: const Size(160, 46),
              textStyle: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              Navigator.of(d).pop();
              AppRouter.router.go(AppRouter.v2Login);
            },
            child: const Text('Log in'),
          ),
        ],
      ),
    ),
  ).whenComplete(() => _showing = false);
}
