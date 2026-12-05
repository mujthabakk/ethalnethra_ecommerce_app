import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/providers/auth_providers.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/utils/google_auth.dart';
import '../../../core/utils/phone_utils.dart';
import '../../../core/utils/session_refresh.dart';
import 'v2_auth_colors.dart';
import 'v2_auth_shell.dart';
import 'v2_auth_widgets.dart';

import '../../../core/widgets/app_toast.dart';

/// V2 Create Account — Figma exact (centered title + glass fields).
class V2SignupScreen extends ConsumerStatefulWidget {
  const V2SignupScreen({super.key, this.returnBack = false});

  /// `true` when Login was opened from inside the app: after sign-up close
  /// Sign Up and Login and return there instead of going Home.
  final bool returnBack;

  @override
  ConsumerState<V2SignupScreen> createState() => _V2SignupScreenState();
}

class _V2SignupScreenState extends ConsumerState<V2SignupScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _confirm = TextEditingController();
  var _obscurePass = true;
  var _obscureConfirm = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _pass.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Widget _eye({required bool obscure, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Icon(
          obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          size: 20,
          color: V2AuthUiColors.darkGreen,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return V2AuthShell(
      showBack: true,
      title: 'Create Account',
      subtitle: 'Fill your information below to get started',
      cardPadding: const EdgeInsets.fromLTRB(16, 18, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          V2GlassField(
            label: 'Name',
            hint: 'Enter your name',
            controller: _name,
            prefixIcon: Icons.person_outline_rounded,
          ),
          const SizedBox(height: 14),
          V2GlassField(
            label: 'E mail',
            hint: 'Enter your email',
            controller: _email,
            prefixIcon: Icons.mail_outline_rounded,
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          V2GlassField(
            label: 'Phone',
            hint: '10-digit mobile number',
            controller: _phone,
            prefixIcon: Icons.phone_outlined,
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 14),
          V2GlassField(
            label: 'Password',
            hint: 'Enter your password',
            controller: _pass,
            prefixIcon: Icons.lock_outline_rounded,
            obscure: _obscurePass,
            suffix: _eye(
              obscure: _obscurePass,
              onTap: () => setState(() => _obscurePass = !_obscurePass),
            ),
          ),
          const SizedBox(height: 14),
          V2GlassField(
            label: 'Confirm Password',
            hint: 'Confirm your password',
            controller: _confirm,
            prefixIcon: Icons.lock_outline_rounded,
            obscure: _obscureConfirm,
            suffix: _eye(
              obscure: _obscureConfirm,
              onTap: () => setState(() => _obscureConfirm = !_obscureConfirm),
            ),
          ),
          const SizedBox(height: 22),
          V2GradientCtaButton(
            label: 'Sign Up',
            onTap: () async {
              final name = _name.text.trim();
              final email = _email.text.trim();
              final phone = normalizeIndianPhone(_phone.text);
              if (name.isEmpty || !email.contains('@') || phone.length < 10) {
                showAppToast(context, 'Enter name, email, and phone');
                return;
              }
              if (_pass.text.length < 6 || _pass.text != _confirm.text) {
                showAppToast(context, 'Passwords must match');
                return;
              }
              try {
                await ref
                    .read(authRepositoryProvider)
                    .signup(
                      name: name,
                      email: email,
                      phone: phone,
                      password: _pass.text,
                    );
              } catch (e) {
                if (!context.mounted) return;
                showAppToast(context, e);
                return;
              }
              if (!context.mounted) return;
              refreshSessionProviders(ref);
              if (widget.returnBack) {
                final router = GoRouter.of(context);
                router.pop();
                if (router.canPop()) router.pop();
                return;
              }
              context.go(AppRouter.v2Home);
            },
          ),
          const SizedBox(height: 16),
          V2SocialRow(
            onGoogle: () async {
              if (!await signInWithGoogle(context, ref) || !context.mounted) {
                return;
              }
              refreshSessionProviders(ref);
              if (widget.returnBack) {
                final router = GoRouter.of(context);
                router.pop();
                if (router.canPop()) router.pop();
                return;
              }
              context.go(AppRouter.v2Home);
            },
            onApple: () => showAppToast(
              context,
              'Apple sign-in is coming soon. Please use phone or email.',
            ),
          ),
          const SizedBox(height: 16),
          V2AuthFooterLink(
            prefix: 'Already have an account? ',
            action: 'Login',
            // Back to the Login screen that opened Sign Up (keeps the
            // return-to-previous-screen behaviour).
            onTap: () => context.canPop()
                ? context.pop()
                : context.go(AppRouter.v2Login),
          ),
        ],
      ),
    );
  }
}
