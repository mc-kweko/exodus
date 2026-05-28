import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../../church_registration/presentation/screens/church_registration_screen.dart';
import '../providers/auth_providers.dart';
import 'auth_widgets.dart';
import 'official_signup_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _showSnack('Please fill in all fields');
      return;
    }
    ref.read(signInProvider.notifier).signIn(email: email, password: password);
  }

  void _showSnack(String msg, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? Colors.red.shade700 : AppThemeColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  void _openOfficialPortal() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OfficialSignUpScreen(
          onAuthenticated: () {
            // Pop the OfficialSignUpScreen, then push ChurchRegistrationScreen
            Navigator.of(context).pop();
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const ChurchRegistrationScreen(),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(signInProvider, (_, next) {
      next.whenOrNull(
        error: (e, _) {
          ref.read(signInProvider.notifier).reset();
          _showSnack(friendlyAuthError(e));
        },
      );
    });

    final isLoading = ref.watch(signInProvider).isLoading;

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
          child: Center(
            child: SingleChildScrollView(
              physics: const FastAuthScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(
                  horizontal: Tw.xl, vertical: Tw.x2l),
              child: Column(
                children: [
                  AuthHeader(
                    title: 'EXODUS',
                    subtitle: 'Uganda Church Connect',
                    icon: Icons.church_rounded,
                    onIconTap: _openOfficialPortal,
                  ),
                  const SizedBox(height: Tw.sm),
                  // Hint label under the icon
                  GestureDetector(
                    onTap: _openOfficialPortal,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Tw.md, vertical: Tw.xs),
                      decoration: BoxDecoration(
                        color:
                            AppThemeColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: AppThemeColors.primary
                                .withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.account_balance_rounded,
                              size: 13, color: AppThemeColors.primary),
                          const SizedBox(width: 5),
                          Text(
                            'Register a Church',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(
                                  color: AppThemeColors.primary,
                                  fontSize: 12,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: Tw.xl),
                  AuthCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Welcome back',
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(color: AppThemeColors.ink),
                        ),
                        const SizedBox(height: Tw.xs),
                        Text(
                          'Sign in to continue',
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                color: AppThemeColors.ink
                                    .withValues(alpha: 0.55),
                              ),
                        ),
                        const SizedBox(height: Tw.xl),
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
                          controller: _passwordController,
                          label: 'Password',
                          hint: '••••••••',
                          icon: Icons.lock_outlined,
                          obscure: _obscurePassword,
                          enabled: !isLoading,
                          onToggleObscure: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                          onSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: Tw.sm),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed:
                                isLoading ? null : _showForgotPassword,
                            style: TextButton.styleFrom(
                              foregroundColor: AppThemeColors.primary,
                              padding: EdgeInsets.zero,
                              minimumSize: Size.zero,
                              tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text('Forgot password?'),
                          ),
                        ),
                        const SizedBox(height: Tw.xl),
                        AuthPrimaryButton(
                          label: 'Sign In',
                          loading: isLoading,
                          onPressed: _submit,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: Tw.lg),
                  AuthSwitchRow(
                    question: "Don't have an account?",
                    action: 'Sign Up',
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (_) => const SignUpScreen()),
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

  void _showForgotPassword() {
    final ctrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetCtx).viewInsets.bottom),
        child: AuthBottomSheet(
          title: 'Reset Password',
          subtitle: "Enter your email and we'll send a reset link.",
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthField(
                controller: ctrl,
                label: 'Email',
                hint: 'you@example.com',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: Tw.lg),
              AuthPrimaryButton(
                label: 'Send Reset Link',
                onPressed: () async {
                  final email = ctrl.text.trim();
                  if (email.isEmpty) return;
                  try {
                    await ref
                        .read(authRepositoryProvider)
                        .resetPassword(email: email);
                    if (context.mounted) {
                      Navigator.pop(sheetCtx);
                      _showSnack('Reset link sent — check your inbox',
                          error: false);
                    }
                  } catch (e) {
                    if (context.mounted) _showSnack(friendlyAuthError(e));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
