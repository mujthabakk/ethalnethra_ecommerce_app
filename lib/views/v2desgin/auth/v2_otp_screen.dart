import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/providers/auth_providers.dart';
import '../../../core/providers/location_user_providers.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/utils/phone_utils.dart';
import '../../../core/utils/session_refresh.dart';
import 'v2_auth_colors.dart';
import 'v2_auth_shell.dart';
import 'v2_auth_widgets.dart';

import '../../../core/widgets/app_toast.dart';

/// Number of digits in the OTP sent by `POST /api/auth/send-otp`.
const int kOtpLength = 6;

/// V2 OTP — Figma style glass boxes, one per OTP digit.
class V2OtpScreen extends ConsumerStatefulWidget {
  const V2OtpScreen({
    super.key,
    this.phoneDisplay = '',
    this.returnBack = false,
  });

  final String phoneDisplay;

  /// `true` when login was opened from inside the app: after verifying, go
  /// back to that screen instead of Home.
  final bool returnBack;

  @override
  ConsumerState<V2OtpScreen> createState() => _V2OtpScreenState();
}

class _V2OtpScreenState extends ConsumerState<V2OtpScreen> {
  final _ctrls = List.generate(kOtpLength, (_) => TextEditingController());
  final _focus = List.generate(kOtpLength, (_) => FocusNode());
  var _verifying = false;

  @override
  void dispose() {
    for (final c in _ctrls) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  String get _phone => normalizeIndianPhone(widget.phoneDisplay);

  Future<void> _resend() async {
    if (_phone.length < 10) return;
    final ok = await ref
        .read(resendOtpNotifierProvider.notifier)
        .resend(_phone);
    if (!mounted) return;
    final message = ok
        ? 'OTP sent again'
        : (ref.read(resendOtpNotifierProvider).errorMessage ??
              'Could not resend OTP');
    showAppToast(context, message);
  }

  Future<void> _verify() async {
    if (_verifying) return;
    final otp = _ctrls.map((c) => c.text).join();
    if (_phone.length < 10 || otp.length < kOtpLength) {
      showAppToast(context, 'Enter the $kOtpLength digit code');
      return;
    }
    setState(() => _verifying = true);
    final ok = await ref
        .read(verifyOtpNotifierProvider.notifier)
        .verify(phone: _phone, otp: otp);
    if (!mounted) return;
    setState(() => _verifying = false);
    if (!ok) {
      final err = ref.read(verifyOtpNotifierProvider).errorMessage;
      showAppToast(context, err ?? 'Could not verify OTP');
      return;
    }
    final pending = ref.read(pendingSignupProvider);
    if (pending != null) {
      try {
        await ref
            .read(userProfileRepositoryProvider)
            .updateUserDetails(
              name: pending.name,
              email: pending.email,
              phone: _phone,
            );
        ref.read(pendingSignupProvider.notifier).state = null;
        await ref.read(authRepositoryProvider).refreshProfile();
      } catch (e) {
        if (!mounted) return;
        showAppToast(context, e);
      }
    }
    if (!mounted) return;
    refreshSessionProviders(ref);
    if (widget.returnBack) {
      // Close OTP and Login, back to the screen that asked for login.
      final router = GoRouter.of(context);
      router.pop();
      if (router.canPop()) router.pop();
      return;
    }
    context.go(AppRouter.v2Home);
  }

  void _onChanged(int i, String v) {
    if (v.length == 2) {
      // Typed over a filled box: keep the new digit and move on.
      final last = v.substring(1);
      _ctrls[i].value = TextEditingValue(
        text: last,
        selection: const TextSelection.collapsed(offset: 1),
      );
      if (i < kOtpLength - 1) _focus[i + 1].requestFocus();
    } else if (v.length > 2) {
      // Pasted or autofilled code: spread the digits over the boxes.
      final digits = digitsOnly(v);
      for (var k = 0; k < kOtpLength; k++) {
        _ctrls[k].text = k < digits.length ? digits[k] : '';
      }
      final next = digits.length.clamp(0, kOtpLength - 1);
      _focus[next].requestFocus();
    } else if (v.length == 1 && i < kOtpLength - 1) {
      _focus[i + 1].requestFocus();
    } else if (v.isEmpty && i > 0) {
      _focus[i - 1].requestFocus();
    }
    final otp = _ctrls.map((c) => c.text).join();
    if (otp.length == kOtpLength) {
      FocusScope.of(context).unfocus();
      _verify();
    }
  }

  @override
  Widget build(BuildContext context) {
    return V2AuthShell(
      showBack: true,
      title: 'Enter verification Code',
      subtitle:
          'Please enter the $kOtpLength digit code we just sent to +91 ${widget.phoneDisplay}',
      cardPadding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
      child: Column(
        children: [
          // Not a LayoutBuilder: the auth shell wraps the card in
          // IntrinsicHeight, which cannot lay out a LayoutBuilder.
          // Card width = screen - shell padding (2 x 28) - card padding
          // (2 x 20), with a small margin.
          Builder(
            builder: (context) {
              final cardWidth = MediaQuery.sizeOf(context).width - 56 - 40 - 8;
              final box = ((cardWidth - 8 * (kOtpLength - 1)) / kOtpLength)
                  .clamp(34.0, 52.0);
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(kOtpLength, (i) {
                  return SizedBox(
                    width: box,
                    height: box + 6,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.white.withValues(alpha: 0.28),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.85),
                              width: 1,
                            ),
                          ),
                          child: TextField(
                            controller: _ctrls[i],
                            focusNode: _focus[i],
                            textAlign: TextAlign.center,
                            keyboardType: TextInputType.number,
                            autofillHints: i == 0
                                ? const [AutofillHints.oneTimeCode]
                                : null,
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: V2AuthUiColors.black,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            onChanged: (v) => _onChanged(i, v),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
          const SizedBox(height: 22),
          Text(
            "Didn't receive code ?",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: V2AuthUiColors.darkGreen,
            ),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: _resend,
            child: Text(
              'Resend it',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: V2AuthUiColors.resendBrown,
                decoration: TextDecoration.underline,
                decorationColor: V2AuthUiColors.resendBrown,
              ),
            ),
          ),
          const SizedBox(height: 28),
          V2GradientCtaButton(
            label: _verifying ? 'Verifying...' : 'Login',
            onTap: _verify,
          ),
          const SizedBox(height: 14),
          Text(
            'Your OTP will be read automatically',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: V2AuthUiColors.darkGreen,
            ),
          ),
        ],
      ),
    );
  }
}
