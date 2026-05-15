import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../widgets/vg_brand.dart';
import '../../widgets/vg_button.dart';
import '../../widgets/vg_field.dart';

class RegisterScreen extends StatefulWidget {
  final String? phone;
  const RegisterScreen({super.key, this.phone});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController  = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(RegisterSubmitted(
        firstName: _firstNameController.text.trim(),
        lastName:  _lastNameController.text.trim(),
        phone:     widget.phone ?? '',
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.pushReplacementNamed(context, '/voice-enroll');
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Theme.of(context).colorScheme.error));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VGBrandHeader(),
                  const SizedBox(height: 32),
                  VGStepIndicator(currentStep: 2, totalSteps: 3),
                  const SizedBox(height: 28),
                  Text('Create account', style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: 6),
                  Text('Just your name — takes 10 seconds', style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 28),
                  Row(children: [
                    Expanded(child: VGField(label: 'First name', hint: 'Tomiwa', controller: _firstNameController, prefixIcon: Icon(Icons.person_outline, size: 20, color: muted), validator: (v) => v == null || v.isEmpty ? 'Required' : null)),
                    const SizedBox(width: 12),
                    Expanded(child: VGField(label: 'Last name', hint: 'Adebayo', controller: _lastNameController, validator: (v) => v == null || v.isEmpty ? 'Required' : null)),
                  ]),
                  if (widget.phone != null && widget.phone!.isNotEmpty) ...[
                    Text('Phone number', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: muted)),
                    const SizedBox(height: 7),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF0D1F14) : const Color(0xFFF0FDF4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: isDark ? const Color(0xFF14532D) : const Color(0xFFBBF7D0)),
                      ),
                      child: Row(children: [
                        Icon(Icons.check_circle_outline, size: 18, color: primary),
                        const SizedBox(width: 10),
                        Text(widget.phone!, style: TextStyle(fontSize: 15, color: Theme.of(context).colorScheme.onSurface)),
                        const Spacer(),
                        Text('Verified', style: TextStyle(fontSize: 12, color: primary, fontWeight: FontWeight.w500)),
                      ]),
                    ),
                    const SizedBox(height: 22),
                  ],
                  RichText(text: TextSpan(children: [
                    TextSpan(text: 'By registering you agree to our ', style: TextStyle(fontSize: 12, color: muted)),
                    TextSpan(text: 'Terms of Service', style: TextStyle(fontSize: 12, color: primary)),
                    TextSpan(text: ' and ', style: TextStyle(fontSize: 12, color: muted)),
                    TextSpan(text: 'Privacy Policy', style: TextStyle(fontSize: 12, color: primary)),
                  ])),
                  const SizedBox(height: 22),
                  BlocBuilder<AuthBloc, AuthState>(
                    builder: (context, state) => VGButton(label: 'Continue to voice setup →', isLoading: state is AuthLoading, onTap: _submit),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: GestureDetector(
                      onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                      child: RichText(text: TextSpan(children: [
                        TextSpan(text: 'Already have an account? ', style: TextStyle(fontSize: 14, color: muted)),
                        TextSpan(text: 'Sign in', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: primary)),
                      ])),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
