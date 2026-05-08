import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../domain/entities/church.dart';
import '../providers/church_providers.dart';

class PrayerRequestScreen extends ConsumerStatefulWidget {
  const PrayerRequestScreen({super.key, required this.church});
  final Church church;

  @override
  ConsumerState<PrayerRequestScreen> createState() =>
      _PrayerRequestScreenState();
}

class _PrayerRequestScreenState extends ConsumerState<PrayerRequestScreen> {
  final _bodyCtrl = TextEditingController();
  bool _anonymous = false;
  bool _loading = false;

  @override
  void dispose() {
    _bodyCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final body = _bodyCtrl.text.trim();
    if (body.isEmpty) return;
    setState(() => _loading = true);
    try {
      await ref.read(churchRepositoryProvider).submitPrayerRequest(
            churchId: widget.church.id,
            body: body,
            isAnonymous: _anonymous,
          );
      ref.invalidate(prayerRequestsProvider(widget.church.id));
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Prayer request submitted 🙏'),
            backgroundColor: AppThemeColors.primary,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Prayer Request')),
      body: Padding(
        padding: Tw.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Share your prayer request with ${widget.church.name}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: Tw.lg),
            TextField(
              controller: _bodyCtrl,
              maxLines: 6,
              decoration: const InputDecoration(
                hintText: 'Write your prayer request here…',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: Tw.md),
            SwitchListTile(
              value: _anonymous,
              onChanged: (v) => setState(() => _anonymous = v),
              title: const Text('Submit anonymously'),
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: Tw.lg),
            FilledButton(
              onPressed: _loading ? null : _submit,
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
