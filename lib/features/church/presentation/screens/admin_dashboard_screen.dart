import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../domain/entities/church.dart';
import '../providers/church_providers.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key, required this.church});
  final Church church;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin — ${church.name}')),
      body: ListView(
        padding: Tw.page,
        children: [
          _AdminTile(
            icon: Icons.campaign_rounded,
            label: 'Post Announcement',
            onTap: () => _showAnnouncementSheet(context, ref),
          ),
          _AdminTile(
            icon: Icons.event_rounded,
            label: 'Add Event',
            onTap: () => _showEventSheet(context, ref),
          ),
          _AdminTile(
            icon: Icons.mic_rounded,
            label: 'Upload Sermon',
            onTap: () => _showSermonSheet(context, ref),
          ),
          _AdminTile(
            icon: Icons.live_tv_rounded,
            label: 'Update Live Stream URL',
            onTap: () => _showLiveStreamSheet(context, ref),
          ),
        ],
      ),
    );
  }

  void _showAnnouncementSheet(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    _showFormSheet(
      context,
      title: 'New Announcement',
      fields: [
        _field(titleCtrl, 'Title'),
        const SizedBox(height: Tw.md),
        _field(bodyCtrl, 'Message', maxLines: 4),
      ],
      onSubmit: () async {
        await ref.read(churchRepositoryProvider).postAnnouncement(
              churchId: church.id,
              title: titleCtrl.text.trim(),
              body: bodyCtrl.text.trim(),
            );
        ref.invalidate(announcementsProvider(church.id));
      },
    );
  }

  void _showEventSheet(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final locationCtrl = TextEditingController();
    DateTime? pickedDate;

    _showFormSheet(
      context,
      title: 'New Event',
      fields: [
        _field(titleCtrl, 'Event Title'),
        const SizedBox(height: Tw.md),
        _field(descCtrl, 'Description', maxLines: 3),
        const SizedBox(height: Tw.md),
        _field(locationCtrl, 'Location'),
        const SizedBox(height: Tw.md),
        StatefulBuilder(builder: (ctx, setSt) {
          return OutlinedButton.icon(
            onPressed: () async {
              final d = await showDatePicker(
                context: ctx,
                initialDate: DateTime.now().add(const Duration(days: 1)),
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 365)),
              );
              if (d != null) setSt(() => pickedDate = d);
            },
            icon: const Icon(Icons.calendar_today_rounded),
            label: Text(pickedDate == null
                ? 'Pick Date'
                : '${pickedDate!.day}/${pickedDate!.month}/${pickedDate!.year}'),
          );
        }),
      ],
      onSubmit: () async {
        await ref.read(churchRepositoryProvider).postEvent(
              churchId: church.id,
              title: titleCtrl.text.trim(),
              startsAt: pickedDate ?? DateTime.now().add(const Duration(days: 1)),
              description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
              location: locationCtrl.text.trim().isEmpty ? null : locationCtrl.text.trim(),
            );
        ref.invalidate(eventsProvider(church.id));
      },
    );
  }

  void _showSermonSheet(BuildContext context, WidgetRef ref) {
    final titleCtrl = TextEditingController();
    final preacherCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final videoCtrl = TextEditingController();

    _showFormSheet(
      context,
      title: 'Upload Sermon',
      fields: [
        _field(titleCtrl, 'Sermon Title'),
        const SizedBox(height: Tw.md),
        _field(preacherCtrl, 'Preacher'),
        const SizedBox(height: Tw.md),
        _field(descCtrl, 'Description', maxLines: 3),
        const SizedBox(height: Tw.md),
        _field(videoCtrl, 'Video URL (YouTube / Vimeo)'),
      ],
      onSubmit: () async {
        await ref.read(churchRepositoryProvider).postSermon(
              churchId: church.id,
              title: titleCtrl.text.trim(),
              preacher: preacherCtrl.text.trim(),
              description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
              videoUrl: videoCtrl.text.trim().isEmpty ? null : videoCtrl.text.trim(),
            );
        ref.invalidate(sermonsProvider(church.id));
      },
    );
  }

  void _showLiveStreamSheet(BuildContext context, WidgetRef ref) {
    final urlCtrl = TextEditingController(text: church.liveStreamUrl ?? '');
    _showFormSheet(
      context,
      title: 'Live Stream URL',
      fields: [_field(urlCtrl, 'Stream URL (YouTube Live, etc.)')],
      onSubmit: () async {
        await ref.read(churchRepositoryProvider).updateLiveStreamUrl(
              churchId: church.id,
              url: urlCtrl.text.trim(),
            );
      },
    );
  }

  void _showFormSheet(
    BuildContext context, {
    required String title,
    required List<Widget> fields,
    required Future<void> Function() onSubmit,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(sheetCtx).viewInsets.bottom),
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: Tw.page,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w600)),
              const SizedBox(height: Tw.lg),
              ...fields,
              const SizedBox(height: Tw.lg),
              FilledButton(
                onPressed: () async {
                  try {
                    await onSubmit();
                    if (sheetCtx.mounted) Navigator.of(sheetCtx).pop();
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Saved ✓'),
                          backgroundColor: AppThemeColors.primary,
                        ),
                      );
                    }
                  } catch (e) {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('$e')),
                      );
                    }
                  }
                },
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController ctrl, String label, {int maxLines = 1}) {
    return TextField(
      controller: ctrl,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label),
    );
  }
}

class _AdminTile extends StatelessWidget {
  const _AdminTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: Tw.sm),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppThemeColors.primary.withValues(alpha: 0.1),
          child: Icon(icon, color: AppThemeColors.primary),
        ),
        title: Text(label),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
