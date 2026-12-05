import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../providers/auth_providers.dart';
import '../widgets/app_toast.dart';

/// OAuth **web** client ID of Google project `ethalnethra-e6e8d`. Used as
/// `serverClientId` so the ID token is issued for the backend to verify.
/// (The client secret belongs only on the server — never in the app.)
const kGoogleWebClientId =
    '102037219892-n25o2kq6sa4dace0knvfb9koc08v07dq.apps.googleusercontent.com';

bool _initialized = false;

/// "Continue with Google": Google account picker, then
/// POST /api/auth/social-login {provider: google, provider_id, email, name,
/// id_token}. Returns true when the user is logged in.
Future<bool> signInWithGoogle(BuildContext context, WidgetRef ref) async {
  final google = GoogleSignIn.instance;
  try {
    if (!_initialized) {
      await google.initialize(serverClientId: kGoogleWebClientId);
      _initialized = true;
    }
    final account = await google.authenticate();
    final idToken = account.authentication.idToken ?? '';
    await ref
        .read(authRepositoryProvider)
        .socialLogin(
          provider: 'google',
          providerId: account.id,
          email: account.email,
          name: account.displayName ?? account.email.split('@').first,
          idToken: idToken,
        );
    return true;
  } on GoogleSignInException catch (e) {
    debugPrint('Google sign-in error: ${e.code} ${e.description}');
    final desc = (e.description ?? '').toLowerCase();
    // On Android a missing OAuth client / unregistered SHA-1 comes back as
    // "canceled" with "[16] Account reauth failed" (the picker flashes and
    // closes). Only a real user cancel stays silent.
    final misconfigured =
        e.code == GoogleSignInExceptionCode.clientConfigurationError ||
        e.code == GoogleSignInExceptionCode.providerConfigurationError ||
        desc.contains('[16]') ||
        desc.contains('reauth') ||
        desc.contains('developer console') ||
        desc.contains('no credential');
    if (e.code == GoogleSignInExceptionCode.canceled && !misconfigured) {
      return false;
    }
    if (context.mounted) {
      showAppToast(
        context,
        misconfigured
            ? 'Google sign-in is not set up for this app yet'
            : 'Google sign-in failed. Please try again.',
        type: ToastType.error,
      );
    }
    return false;
  } catch (e) {
    if (context.mounted) showAppToast(context, e);
    return false;
  }
}
