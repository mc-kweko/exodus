import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../providers/auth_providers.dart';
import 'auth_widgets.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty) {
      _showSnack('Please fill in all required fields');
      return;
    }
    if (password != confirm) {
      _showSnack('Passwords do not match');
      return;
    }
    if (password.length < 6) {
      _showSnack('Password must be at least 6 characters');
      return;
    }

    ref.read(signUpProvider.notifier).signUp(
          email: email,
          password: password,
          displayName: name,
          phoneNumber: phone.isNotEmpty ? phone : null,
        );
  }

  void _showSnack(String msg, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? Colors.red.shade700 : AppThemeColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(signUpProvider, (_, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            ref.read(signUpProvider.notifier).reset();
            _showSnack(
              'Account created! Check your email to confirm.',
              error: false,
            );
            Navigator.of(context).pop();
          }
        },
        error: (e, _) {
          ref.read(signUpProvider.notifier).reset();
          _showSnack(friendlyAuthError(e));
        },
      );
    });

    final isLoading = ref.watch(signUpProvider).isLoading;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF8F5EF), Color(0xFFEDE5D6), Color(0xFFE9F4EC)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const FastAuthScrollPhysics(
              parent: AlwaysScrollableScrollPhysics(),
            ),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(
                horizontal: Tw.xl, vertical: Tw.lg),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20),
                      color: AppThemeColors.ink,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(
                              color: AppThemeColors.borderSoft),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Tw.lg),
                AuthHeader(
                  title: 'Join EXODUS',
                  subtitle: 'Create your account',
                  icon: Icons.person_add_rounded,
                ),
                const SizedBox(height: Tw.xl),
                AuthCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AuthField(
                        controller: _nameController,
                        label: 'Full Name',
                        hint: 'Your name',
                        icon: Icons.person_outlined,
                        enabled: !isLoading,
                      ),
                      const SizedBox(height: Tw.md),
                      AuthField(
                        controller: _emailController,
                        label: 'Email',
                        hint: 'you@example.com',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        enabled: !isLoading,
                      ),
                      const SizedBox(height: Tw.md),
                      AuthField(
                        controller: _phoneController,
                        label: 'Phone (optional)',
                        hint: '+256 7XX XXX XXX',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        enabled: !isLoading,
                      ),
                      const SizedBox(height: Tw.md),
                      AuthField(
                        controller: _passwordController,
                        label: 'Password',
                        hint: 'At least 6 characters',
                        icon: Icons.lock_outlined,
                        obscure: _obscurePassword,
                        enabled: !isLoading,
                        onToggleObscure: () => setState(
                            () => _obscurePassword = !_obscurePassword),
                      ),
                      const SizedBox(height: Tw.md),
                      AuthField(
                        controller: _confirmController,
                        label: 'Confirm Password',
                        hint: 'Re-enter password',
                        icon: Icons.lock_outlined,
                        obscure: _obscureConfirm,
                        enabled: !isLoading,
                        onToggleObscure: () =>
                            setState(() => _obscureConfirm = !_obscureConfirm),
                        onSubmitted: (_) => _submit(),
                      ),
                      const SizedBox(height: Tw.xl),
                      AuthPrimaryButton(
                        label: 'Create Account',
                        loading: isLoading,
                        onPressed: _submit,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: Tw.lg),
                AuthSwitchRow(
                  question: 'Already have an account?',
                  action: 'Sign In',
                  onTap: () => Navigator.of(context).pop(),
                ),
                const SizedBox(height: Tw.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
