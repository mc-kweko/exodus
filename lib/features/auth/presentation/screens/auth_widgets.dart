import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';

String friendlyAuthError(Object e) {
  // In debug mode, always show the real error so issues are visible.
  if (kDebugMode) return e.toString();

  if (e is SocketException) return 'No internet connection.';
  if (e is TimeoutException) return 'The request timed out. Please try again.';
  if (e is StateError) {
    final stateMsg = e.message.toString().trim();
    if (stateMsg.toLowerCase().contains('supabase is not configured')) {
      return 'App configuration is missing. Please update the app build.';
    }
    if (stateMsg.isNotEmpty) return stateMsg;
  }
  if (e is AuthException) {
    final authMsg = e.message.toLowerCase();
    if (authMsg.contains('invalid login credentials') ||
        authMsg.contains('invalid_credentials')) {
      return 'Incorrect email or password.';
    }
    if (authMsg.contains('email not confirmed')) {
      return 'Please confirm your email first.';
    }
    if (authMsg.contains('too many requests') || authMsg.contains('rate')) {
      return 'Too many attempts. Please wait a moment.';
    }
    return e.message.trim().isEmpty
        ? 'Sign in failed. Please try again.'
        : e.message.trim();
  }
  if (e is PostgrestException) {
    if (e.message.trim().isNotEmpty) return e.message.trim();
  }

  final rawMessage = e.toString();
  final msg = rawMessage.toLowerCase();
  if (msg.contains('invalid login credentials') || msg.contains('invalid_credentials')) {
    return 'Incorrect email or password.';
  }
  if (msg.contains('email not confirmed')) return 'Please confirm your email first.';
  if (msg.contains('please confirm your email first')) {
    return 'Please confirm your email first.';
  }
  if (msg.contains('connection refused') || msg.contains('failed host lookup')) {
    return 'No internet connection.';
  }
  if (msg.contains('supabase is not configured')) {
    return 'App configuration is missing. Please update the app build.';
  }
  if (msg.contains('no address associated with hostname')) {
    return 'Network or DNS issue detected. Check your internet and try again.';
  }
  if (msg.contains('sign in failed')) {
    return 'Check your email and password, then try again.';
  }
  if (msg.contains('too many requests') || msg.contains('rate')) {
    return 'Too many attempts. Please wait a moment.';
  }
  if (msg.contains('user already registered') || msg.contains('already registered')) {
    return 'An account with this email already exists.';
  }

  final normalized = rawMessage
      .replaceFirst(RegExp(r'^(Exception|Error|AuthException|PostgrestException):\s*'), '')
      .trim();
  if (normalized.isNotEmpty && normalized != rawMessage.trim()) {
    return normalized;
  }

  final embeddedMessage = RegExp(r'message:\s*([^,\)]+)', caseSensitive: false)
      .firstMatch(rawMessage)
      ?.group(1)
      ?.trim();
  if (embeddedMessage != null && embeddedMessage.isNotEmpty) {
    return embeddedMessage;
  }

  final cleaned = rawMessage
      .replaceFirst(RegExp(r'^.*Exception:\s*'), '')
      .trim();
  if (cleaned.isNotEmpty) return cleaned;

  return 'Sign in failed. Please try again.';
}

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback? onIconTap;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.onIconTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            color: AppThemeColors.primary,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppThemeColors.primary.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onIconTap,
            child: Icon(icon, color: Colors.white, size: 36),
          ),
        ),
        const SizedBox(height: Tw.md),
        Text(
          title,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: AppThemeColors.ink,
                fontSize: 34,
                height: 1,
              ),
        ),
        const SizedBox(height: Tw.xs),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 24, height: 1.5, color: AppThemeColors.accentGold),
            const SizedBox(width: Tw.sm),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppThemeColors.ink.withValues(alpha: 0.6),
                    letterSpacing: 0.4,
                  ),
            ),
            const SizedBox(width: Tw.sm),
            Container(width: 24, height: 1.5, color: AppThemeColors.accentGold),
          ],
        ),
      ],
    );
  }
}

class AuthCard extends StatelessWidget {
  final Widget child;
  const AuthCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(Tw.xl),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppThemeColors.ink.withValues(alpha: 0.06),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}

class AuthField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final bool obscure;
  final bool enabled;
  final TextInputType? keyboardType;
  final VoidCallback? onToggleObscure;
  final ValueChanged<String>? onSubmitted;

  const AuthField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.obscure = false,
    this.enabled = true,
    this.keyboardType,
    this.onToggleObscure,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      enabled: enabled,
      keyboardType: keyboardType,
      textInputAction:
          onSubmitted != null ? TextInputAction.done : TextInputAction.next,
      onSubmitted: onSubmitted,
      style: Theme.of(context)
          .textTheme
          .bodyLarge
          ?.copyWith(color: AppThemeColors.ink),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(
          icon,
          size: 20,
          color: AppThemeColors.primary.withValues(alpha: 0.7),
        ),
        suffixIcon: onToggleObscure != null
            ? IconButton(
                icon: Icon(
                  obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 20,
                  color: AppThemeColors.ink.withValues(alpha: 0.4),
                ),
                onPressed: onToggleObscure,
              )
            : null,
        filled: true,
        fillColor: AppThemeColors.background,
        labelStyle:
            TextStyle(color: AppThemeColors.ink.withValues(alpha: 0.55)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppThemeColors.borderSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppThemeColors.borderSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: AppThemeColors.primary, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Tw.lg,
          vertical: Tw.md,
        ),
      ),
    );
  }
}

class AuthPrimaryButton extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback? onPressed;

  const AuthPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 52,
      child: FilledButton(
        onPressed: loading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: AppThemeColors.primary,
          disabledBackgroundColor:
              AppThemeColors.primary.withValues(alpha: 0.6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 15,
                    ),
              ),
      ),
    );
  }
}

class AuthSwitchRow extends StatelessWidget {
  final String question;
  final String action;
  final VoidCallback onTap;

  const AuthSwitchRow({
    super.key,
    required this.question,
    required this.action,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          question,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppThemeColors.ink.withValues(alpha: 0.6),
              ),
        ),
        TextButton(
          onPressed: onTap,
          style: TextButton.styleFrom(
            foregroundColor: AppThemeColors.primary,
            padding: const EdgeInsets.symmetric(horizontal: Tw.sm),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            action,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}

class AuthBottomSheet extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget child;

  const AuthBottomSheet({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(Tw.xl, Tw.lg, Tw.xl, Tw.x2l),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppThemeColors.borderSoft,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: Tw.lg),
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: Tw.xs),
          Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppThemeColors.ink.withValues(alpha: 0.55),
                ),
          ),
          const SizedBox(height: Tw.xl),
          child,
        ],
      ),
    );
  }
}

class FastAuthScrollPhysics extends ClampingScrollPhysics {
  const FastAuthScrollPhysics({super.parent});

  @override
  FastAuthScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return FastAuthScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double get minFlingDistance => 4;

  @override
  double get minFlingVelocity => 30;

  @override
  double get maxFlingVelocity => 14000;

  @override
  double? get dragStartDistanceMotionThreshold => 0.5;
}
