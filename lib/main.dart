import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'core/api/dio_client.dart' show onSessionExpired;
import 'core/utils/session_expired.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show ProviderScope;
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_router.dart';
import 'core/api/dio_client.dart';
import 'core/repositories/auth_repository.dart';
import 'core/storage/auth_storage.dart';
import 'core/services/push_notification_service.dart';
import 'core/widgets/force_update_wrapper.dart';

/// App entry. Old screens are unchanged; open route is controlled in
/// [AppRouter] (`kUseV2DesignEntry` → onboarding → login → home).
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  // Logged in from a previous launch: refresh the saved profile in the
  // background (never blocks start-up; a revoked token clears the session).
  final storage = AuthStorage();
  if (storage.isLoggedIn) {
    AuthRepository(createDio(storage), storage).refreshProfile();
  }
  // Poppins SemiBold (w600) and other weights are used across the app.
  GoogleFonts.config.allowRuntimeFetching = true;
  try {
    await GoogleFonts.pendingFonts([
      GoogleFonts.poppins(),
      GoogleFonts.poppins(fontWeight: FontWeight.w500),
      GoogleFonts.poppins(fontWeight: FontWeight.w600),
      GoogleFonts.poppins(fontWeight: FontWeight.w700),
    ]);
  } catch (_) {
    // App still runs; fonts load on first TextStyle build when online.
  }

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Token rejected by the API → popup that sends the user to login.
  onSessionExpired = showSessionExpiredPopup;

  // Firebase push: permission, device token → backend, foreground banners.
  // Never blocks start-up; a no-op until the Firebase config files exist.
  PushNotificationService.instance.init();

  runApp(const ProviderScope(child: ForceUpdateWrapper(child: MyApp())));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Ethalnethra',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      // Default Material text falls back to Poppins via [AppTheme].
      builder: (context, child) {
        return DefaultTextStyle(
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black87),
          child: child ?? const SizedBox.shrink(),
        );
      },
      routerConfig: AppRouter.router,
    );
  }
}
