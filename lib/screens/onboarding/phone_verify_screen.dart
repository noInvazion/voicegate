import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../widgets/vg_brand.dart';
import '../../widgets/vg_button.dart';

class PhoneVerifyScreen extends StatefulWidget {
  const PhoneVerifyScreen({super.key});
  @override
  State<PhoneVerifyScreen> createState() => _PhoneVerifyScreenState();
}

class _PhoneVerifyScreenState extends State<PhoneVerifyScreen> {
  final _phoneController = TextEditingController();
  final List<TextEditingController> _otpControllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes =
      List.generate(6, (_) => FocusNode());

  bool _otpSent = false;
  String _verificationId = '';

  @override
  void dispose() {
    _phoneController.dispose();
    for (final c in _otpControllers) c.dispose();
    for (final f in _otpFocusNodes) f.dispose();
    super.dispose();
  }

  void _sendOtp() {
    final phone = _phoneController.text.trim();
    if (phone.isEmpty) return;
    context.read<AuthBloc>().add(PhoneSubmitted(phone, isLogin: false));
  }

  void _verifyOtp() {
    final otp = _otpControllers.map((c) => c.text).join();
    if (otp.length < 6) return;
    context.read<AuthBloc>().add(
      OtpSubmitted(otp: otp, verificationId: _verificationId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is OtpSent) {
          setState(() {
            _otpSent = true;
            _verificationId = state.verificationId;
          });
          Future.delayed(
            const Duration(milliseconds: 150),
            () => _otpFocusNodes[0].requestFocus(),
          );
        } else if (state is OtpVerified) {
          if (state.isLogin) {
            Navigator.pushReplacementNamed(context, '/wallet',
                arguments: state.name);
          } else {
            Navigator.pushReplacementNamed(context, '/register',
                arguments: state.phone);
          }
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VGBrandHeader(),
                  const SizedBox(height: 32),
                  VGStepIndicator(currentStep: 1, totalSteps: 3),
                  const SizedBox(height: 28),
                  Text('Verify your number',
                      style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 6),
                  Text('Enter your phone number to get started',
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 32),

                  // Phone field
                  Text('Phone number',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: muted)),
                  const SizedBox(height: 7),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    enabled: !_otpSent,
                    style: TextStyle(
                        fontSize: 15,
                        color: Theme.of(context).colorScheme.onSurface),
                    decoration: InputDecoration(
                      hintText: '+234 801 234 5678',
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      prefixIcon:
                          Icon(Icons.phone_outlined, size: 20, color: muted),
                      suffixIcon: _otpSent
                          ? Icon(Icons.check_circle_outline,
                              size: 20, color: primary)
                          : null,
                    ),
                  ),

                  // Before OTP sent
                  if (!_otpSent) ...[
                    const SizedBox(height: 16),
                    VGButton(
                      label: 'Send OTP',
                      isLoading: state is AuthLoading,
                      onTap: state is AuthLoading ? null : _sendOtp,
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: GestureDetector(
                        onTap: () => Navigator.pushReplacementNamed(
                            context, '/register',
                            arguments: ''),
                        child: Text(
                          'Skip for now →',
                          style: TextStyle(
                            fontSize: 14,
                            color: muted,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],

                  // After OTP sent
                  if (_otpSent) ...[
                    const SizedBox(height: 28),
                    Text(
                      'Enter the 6-digit code sent to your number',
                      style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: muted),
                    ),
                    const SizedBox(height: 12),

                    // OTP boxes
                    Row(
                      children: List.generate(6, (i) {
                        final filled = _otpControllers[i].text.isNotEmpty;
                        return Expanded(
                          child: Container(
                            margin: EdgeInsets.only(right: i < 5 ? 8 : 0),
                            height: 56,
                            decoration: BoxDecoration(
                              color: surface,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: filled ? primary : borderColor,
                                width: filled ? 1.5 : 1,
                              ),
                            ),
                            child: TextField(
                              controller: _otpControllers[i],
                              focusNode: _otpFocusNodes[i],
                              textAlign: TextAlign.center,
                              maxLength: 1,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly
                              ],
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                                color:
                                    Theme.of(context).colorScheme.onSurface,
                              ),
                              decoration: const InputDecoration(
                                counterText: '',
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                filled: false,
                                contentPadding: EdgeInsets.zero,
                              ),
                              onChanged: (val) {
                                setState(() {});
                                if (val.isNotEmpty && i < 5) {
                                  _otpFocusNodes[i + 1].requestFocus();
                                } else if (val.isEmpty && i > 0) {
                                  _otpFocusNodes[i - 1].requestFocus();
                                }
                                final otp = _otpControllers
                                    .map((c) => c.text)
                                    .join();
                                if (otp.length == 6) _verifyOtp();
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),

                    Center(
                      child: GestureDetector(
                        onTap: state is AuthLoading ? null : _sendOtp,
                        child: RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text: "Didn't get it? ",
                                style:
                                    TextStyle(fontSize: 14, color: muted)),
                            TextSpan(
                                text: 'Resend OTP',
                                style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: primary)),
                          ]),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    VGButton(
                      label: 'Verify number',
                      isLoading: state is AuthLoading,
                      onTap: state is AuthLoading ? null : _verifyOtp,
                    ),
                  ],

                  const SizedBox(height: 28),
                  Center(
                    child: GestureDetector(
                      onTap: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: RichText(
                        text: TextSpan(children: [
                          TextSpan(
                              text: 'Already have an account? ',
                              style: TextStyle(fontSize: 14, color: muted)),
                          TextSpan(
                              text: 'Sign in',
                              style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: primary)),
                        ]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}