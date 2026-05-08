import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/supabase/supabase_client_provider.dart';
import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../domain/entities/church.dart';

class DonateScreen extends ConsumerStatefulWidget {
  const DonateScreen({super.key, required this.church});
  final Church church;

  @override
  ConsumerState<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends ConsumerState<DonateScreen> {
  final _amountCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  String _provider = 'MTN MoMo';
  String _type = 'Tithe';
  bool _loading = false;

  static const _providers = ['MTN MoMo', 'Airtel Money'];
  static const _types = ['Tithe', 'Offering', 'Building Fund', 'Missions', 'Other'];

  @override
  void dispose() {
    _amountCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final amountText = _amountCtrl.text.trim();
    final phone = _phoneCtrl.text.trim();
    final amount = num.tryParse(amountText);
    final client = ref.read(supabaseClientProvider);
    final user = client?.auth.currentUser;

    if (amount == null || amount <= 0 || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid amount and phone number')),
      );
      return;
    }

    if (client == null || user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sign in again before giving')),
      );
      return;
    }

    setState(() => _loading = true);
    try {
      final reference = 'DON-${DateTime.now().millisecondsSinceEpoch}';
      await client.from('donations').insert({
        'church_id': widget.church.id,
        'user_id': user.id,
        'amount': amount,
        'currency': 'UGX',
        'provider': _provider,
        'phone_number': '+256$phone',
        'giving_type': _type,
        'reference': reference,
        'status': 'pending',
      });

      if (!mounted) return;
      setState(() => _loading = false);
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Donation Recorded'),
          content: Text(
            'Your $_provider giving request for UGX $amount has been saved.\n'
            'Reference: $reference\n'
            'A backend payment processor can now take over this intent.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not record donation: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Give to ${widget.church.name}')),
      body: SingleChildScrollView(
        padding: Tw.page,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(Tw.lg),
                child: Row(
                  children: [
                    const Icon(Icons.volunteer_activism_rounded,
                        color: AppThemeColors.accentGold, size: 32),
                    const SizedBox(width: Tw.md),
                    Expanded(
                      child: Text(
                        '"Each of you should give what you have decided in your heart to give." — 2 Cor 9:7',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Tw.lg),
            DropdownButtonFormField<String>(
              initialValue: _type,
              items: _types
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) => setState(() => _type = v!),
              decoration: const InputDecoration(labelText: 'Giving Type'),
            ),
            const SizedBox(height: Tw.md),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Amount (UGX)',
                prefixText: 'UGX ',
              ),
            ),
            const SizedBox(height: Tw.md),
            DropdownButtonFormField<String>(
              initialValue: _provider,
              items: _providers
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => _provider = v!),
              decoration: const InputDecoration(labelText: 'Mobile Money Provider'),
            ),
            const SizedBox(height: Tw.md),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Phone Number',
                hintText: _provider == 'MTN MoMo' ? '07XX XXX XXX' : '075X XXX XXX',
                prefixText: '+256 ',
              ),
            ),
            const SizedBox(height: Tw.x2l),
            FilledButton.icon(
              onPressed: _loading ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: AppThemeColors.accentGold,
                foregroundColor: AppThemeColors.ink,
                padding: const EdgeInsets.symmetric(vertical: Tw.md),
              ),
              icon: _loading
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppThemeColors.ink),
                    )
                  : const Icon(Icons.send_rounded),
              label: Text(_loading ? 'Processing…' : 'Send $_type'),
            ),
          ],
        ),
      ),
    );
  }
}
