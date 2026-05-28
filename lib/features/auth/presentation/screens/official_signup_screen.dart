import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../providers/auth_providers.dart';
import 'auth_widgets.dart';

/// Shown when a church official taps the church icon on the login screen.
/// After successful sign-up (or if already signed in as official) the caller
/// pushes the church registration form.
class OfficialSignUpScreen extends ConsumerStatefulWidget {
  /// Called after the official is authenticated and ready to register a church.
  final VoidCallback onAuthenticated;

  const OfficialSignUpScreen({super.key, required this.onAuthenticated});

  @override
  ConsumerState<OfficialSignUpScreen> createState() =>
      _OfficialSignUpScreenState();
}

class _OfficialSignUpScreenState extends ConsumerState<OfficialSignUpScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
          child: Column(
            children: [
              // Back button
              Padding(
                padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.md, Tw.lg, 0),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          size: 20),
                      color: AppThemeColors.ink,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side:
                              const BorderSide(color: AppThemeColors.borderSoft),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: Tw.md),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Tw.xl),
                child: AuthHeader(
                  title: 'Official Account',
                  subtitle: 'Church Registration Portal',
                  icon: Icons.account_balance_rounded,
                ),
              ),

              const SizedBox(height: Tw.md),

              // Info banner
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Tw.xl),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Tw.lg, vertical: Tw.sm),
                  decoration: BoxDecoration(
                    color: AppThemeColors.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: AppThemeColors.primary.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          size: 16, color: AppThemeColors.primary),
                      const SizedBox(width: Tw.sm),
                      Expanded(
                        child: Text(
                          'An Official Account is required to register a church on EXODUS.',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppThemeColors.primary,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: Tw.md),

              // Tab bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Tw.xl),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppThemeColors.surface,
                    borderRadius: BorderRadius.circular(12),
                    border:
                        Border.all(color: AppThemeColors.borderSoft),
                  ),
                  child: TabBar(
                    controller: _tabs,
                    indicator: BoxDecoration(
                      color: AppThemeColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.white,
                    unselectedLabelColor:
                        AppThemeColors.ink.withValues(alpha: 0.6),
                    labelStyle: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13),
                    dividerColor: Colors.transparent,
                    tabs: const [
                      Tab(text: 'Create Account'),
                      Tab(text: 'Sign In'),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: Tw.sm),

              Expanded(
                child: TabBarView(
                  controller: _tabs,
                  children: [
                    _OfficialSignUpForm(
                        onAuthenticated: widget.onAuthenticated),
                    _OfficialSignInForm(
                        onAuthenticated: widget.onAuthenticated),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Sign-up form ────────────────────────────────────────────────────────────

class _OfficialSignUpForm extends ConsumerStatefulWidget {
  final VoidCallback onAuthenticated;
  const _OfficialSignUpForm({required this.onAuthenticated});

  @override
  ConsumerState<_OfficialSignUpForm> createState() =>
      _OfficialSignUpFormState();
}

class _OfficialSignUpFormState extends ConsumerState<_OfficialSignUpForm> {
  final _nameCtrl = TextEditingController();
  final _orgCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _orgCtrl.dispose();
    _titleCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameCtrl.text.trim();
    final org = _orgCtrl.text.trim();
    final title = _titleCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;
    final confirm = _confirmCtrl.text;

    if (name.isEmpty ||
        org.isEmpty ||
        title.isEmpty ||
        phone.isEmpty ||
        email.isEmpty ||
        pass.isEmpty ||
        confirm.isEmpty) {
      _snack('Please fill in all fields');
      return;
    }
    if (pass != confirm) {
      _snack('Passwords do not match');
      return;
    }
    if (pass.length < 6) {
      _snack('Password must be at least 6 characters');
      return;
    }

    ref.read(officialSignUpProvider.notifier).signUp(
          email: email,
          password: pass,
          displayName: name,
          phoneNumber: phone,
          organization: org,
          title: title,
        );
  }

  void _snack(String msg, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? Colors.red.shade700 : AppThemeColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(officialSignUpProvider, (_, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            ref.read(officialSignUpProvider.notifier).reset();
            _snack(
              'Official account created! Check your email to confirm, then sign in.',
              error: false,
            );
          }
        },
        error: (e, _) {
          ref.read(officialSignUpProvider.notifier).reset();
          _snack(friendlyAuthError(e));
        },
      );
    });

    final isLoading = ref.watch(officialSignUpProvider).isLoading;

    return SingleChildScrollView(
      physics: const FastAuthScrollPhysics(
          parent: AlwaysScrollableScrollPhysics()),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(Tw.xl, Tw.sm, Tw.xl, Tw.x2l),
      child: AuthCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _sectionLabel(context, 'Personal Details'),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _nameCtrl,
              label: 'Full Name',
              hint: 'Your legal name',
              icon: Icons.person_outlined,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _titleCtrl,
              label: 'Title / Role',
              hint: 'e.g. Pastor, Bishop, Reverend',
              icon: Icons.badge_outlined,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _phoneCtrl,
              label: 'Phone Number',
              hint: '+256 7XX XXX XXX',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.lg),
            _sectionLabel(context, 'Church / Organisation'),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _orgCtrl,
              label: 'Church / Organisation Name',
              hint: 'e.g. EXODUS Worship Center',
              icon: Icons.account_balance_outlined,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.lg),
            _sectionLabel(context, 'Account Credentials'),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _emailCtrl,
              label: 'Official Email',
              hint: 'church@example.com',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _passCtrl,
              label: 'Password',
              hint: 'At least 6 characters',
              icon: Icons.lock_outlined,
              obscure: _obscurePass,
              enabled: !isLoading,
              onToggleObscure: () =>
                  setState(() => _obscurePass = !_obscurePass),
            ),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _confirmCtrl,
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
              label: 'Create Official Account',
              loading: isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(BuildContext context, String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppThemeColors.primary,
            letterSpacing: 0.4,
          ),
    );
  }
}

// ── Sign-in form ────────────────────────────────────────────────────────────

class _OfficialSignInForm extends ConsumerStatefulWidget {
  final VoidCallback onAuthenticated;
  const _OfficialSignInForm({required this.onAuthenticated});

  @override
  ConsumerState<_OfficialSignInForm> createState() =>
      _OfficialSignInFormState();
}

class _OfficialSignInFormState extends ConsumerState<_OfficialSignInForm> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text;
    if (email.isEmpty || pass.isEmpty) {
      _snack('Please fill in all fields');
      return;
    }
    ref.read(signInProvider.notifier).signIn(email: email, password: pass);
  }

  void _snack(String msg, {bool error = true}) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg),
      backgroundColor: error ? Colors.red.shade700 : AppThemeColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ));
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(signInProvider, (_, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            // Verify this is an official account
            if (!user.isOfficial) {
              ref.read(signInProvider.notifier).reset();
              // Sign them out — wrong account type
              ref.read(authRepositoryProvider).signOut();
              _snack(
                'This account is not an Official Account. '
                'Please create an Official Account to register a church.',
              );
              return;
            }
            ref.read(signInProvider.notifier).reset();
            widget.onAuthenticated();
          }
        },
        error: (e, _) {
          ref.read(signInProvider.notifier).reset();
          _snack(friendlyAuthError(e));
        },
      );
    });

    final isLoading = ref.watch(signInProvider).isLoading;

    return SingleChildScrollView(
      physics: const FastAuthScrollPhysics(
          parent: AlwaysScrollableScrollPhysics()),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.fromLTRB(Tw.xl, Tw.sm, Tw.xl, Tw.x2l),
      child: AuthCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Sign in to your Official Account',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: Tw.xs),
            Text(
              'Use the credentials you registered with.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppThemeColors.ink.withValues(alpha: 0.55),
                  ),
            ),
            const SizedBox(height: Tw.xl),
            AuthField(
              controller: _emailCtrl,
              label: 'Official Email',
              hint: 'church@example.com',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              enabled: !isLoading,
            ),
            const SizedBox(height: Tw.md),
            AuthField(
              controller: _passCtrl,
              label: 'Password',
              hint: '••••••••',
              icon: Icons.lock_outlined,
              obscure: _obscure,
              enabled: !isLoading,
              onToggleObscure: () => setState(() => _obscure = !_obscure),
              onSubmitted: (_) => _submit(),
            ),
            const SizedBox(height: Tw.xl),
            AuthPrimaryButton(
              label: 'Sign In & Continue',
              loading: isLoading,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
