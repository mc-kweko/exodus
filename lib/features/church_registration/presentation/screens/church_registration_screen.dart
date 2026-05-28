import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../../core/ui/tw/tw.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../auth/presentation/screens/official_signup_screen.dart';
import '../../data/church_registration_repository.dart';
import '../providers/church_registration_provider.dart';

class ChurchRegistrationScreen extends ConsumerStatefulWidget {
  const ChurchRegistrationScreen({super.key});

  @override
  ConsumerState<ChurchRegistrationScreen> createState() =>
      _ChurchRegistrationScreenState();
}

class FastChurchFormScrollPhysics extends ClampingScrollPhysics {
  const FastChurchFormScrollPhysics({super.parent});

  @override
  FastChurchFormScrollPhysics applyTo(ScrollPhysics? ancestor) {
    return FastChurchFormScrollPhysics(parent: buildParent(ancestor));
  }

  @override
  double get minFlingDistance => 4;

  @override
  double get minFlingVelocity => 30;

  @override
  double get maxFlingVelocity => 15000;

  @override
  double? get dragStartDistanceMotionThreshold => 0.5;
}

class _ChurchRegistrationScreenState
    extends ConsumerState<ChurchRegistrationScreen> {
  final _churchName = TextEditingController();
  final _leadPastorName = TextEditingController();
  final _leadPastorTitle = TextEditingController();
  final _leadPastorNin = TextEditingController();
  final _leadPastorPhone = TextEditingController();
  final _officialEmail = TextEditingController();
  final _district = TextEditingController();
  final _subCounty = TextEditingController();
  final _parish = TextEditingController();
  final _village = TextEditingController();
  final _directions = TextEditingController();
  final _gpsLatitude = TextEditingController();
  final _gpsLongitude = TextEditingController();
  final _serviceTimes = TextEditingController();
  final _programs = TextEditingController();
  final _motherChurchName = TextEditingController();
  final _motherChurchContact = TextEditingController();
  final _legalReferenceNumber = TextEditingController();
  final _ordinationNote = TextEditingController();
  final _bankAccountName = TextEditingController();
  final _bankAccountNumber = TextEditingController();
  final _mobileMoneyProvider = TextEditingController();
  final _mobileMoneyWalletName = TextEditingController();
  final _mobileMoneyWalletNumber = TextEditingController();
  final _notes = TextEditingController();

  final _denominations = const [
    'Catholic',
    'Anglican',
    'Orthodox',
    'Pentecostal / Born Again',
    'Adventist',
    'Baptist',
    'Presbyterian',
    'Independent / Other',
  ];

  final _churchTypes = const [
    'Mainstream Church',
    'Branch Church',
    'Independent Ministry',
    'Fellowship',
    'Faith-Based Organization',
    'Other',
  ];

  final _attachmentSlots = const [
    _AttachmentSlot('ursb_certificate', 'URSB Certificate', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('ngo_bureau_permit', 'NGO / FBO Permit', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('marriage_license', 'Place of Worship Marriage License', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('mother_church_letter', 'Mother-Church Recommendation', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('leadership_id', 'National ID / Passport', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('ordination_certificate', 'Theology / Ordination Certificate', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('lc1_letter', 'LC1 / DCDO Recommendation', [
      'pdf',
      'jpg',
      'jpeg',
      'png',
    ]),
    _AttachmentSlot('church_exterior_photo', 'Church Exterior Photo', [
      'jpg',
      'jpeg',
      'png',
      'webp',
    ], allowMultiple: true),
    _AttachmentSlot('church_interior_photo', 'Church Interior Photo', [
      'jpg',
      'jpeg',
      'png',
      'webp',
    ], allowMultiple: true),
    _AttachmentSlot('church_banner_photo', 'Church Banner / Signboard Photo', [
      'jpg',
      'jpeg',
      'png',
      'webp',
    ], allowMultiple: true),
  ];

  String? _denomination = 'Pentecostal / Born Again';
  String? _churchType = 'Independent Ministry';
  bool _collectDonations = false;
  bool _saving = false;
  int _step = 0;

  final Map<String, List<ChurchRegistrationAttachment>> _attachments = {};

  @override
  void dispose() {
    _churchName.dispose();
    _leadPastorName.dispose();
    _leadPastorTitle.dispose();
    _leadPastorNin.dispose();
    _leadPastorPhone.dispose();
    _officialEmail.dispose();
    _district.dispose();
    _subCounty.dispose();
    _parish.dispose();
    _village.dispose();
    _directions.dispose();
    _gpsLatitude.dispose();
    _gpsLongitude.dispose();
    _serviceTimes.dispose();
    _programs.dispose();
    _motherChurchName.dispose();
    _motherChurchContact.dispose();
    _legalReferenceNumber.dispose();
    _ordinationNote.dispose();
    _bankAccountName.dispose();
    _bankAccountNumber.dispose();
    _mobileMoneyProvider.dispose();
    _mobileMoneyWalletName.dispose();
    _mobileMoneyWalletNumber.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _setAttachments(String slot, List<ChurchRegistrationAttachment> files) {
    setState(() {
      _attachments[slot] = files;
    });
  }

  Future<void> _pickFiles(_AttachmentSlot slot) async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: slot.allowMultiple,
      withData: true,
      type: FileType.custom,
      allowedExtensions: slot.allowedExtensions,
    );
    if (result == null) return;

    final files = result.files
        .map(
          (file) => ChurchRegistrationAttachment(
            name: file.name,
            path: file.path,
            bytes: file.bytes,
            mimeType: _mimeTypeFor(file.extension, file.name),
          ),
        )
        .toList(growable: false);
    _setAttachments(slot.key, files);
  }

  String _mimeTypeFor(String? extension, String fileName) {
    final lower = (extension ?? fileName.split('.').last).toLowerCase();
    switch (lower) {
      case 'pdf':
        return 'application/pdf';
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'webp':
        return 'image/webp';
      default:
        return 'application/octet-stream';
    }
  }

  bool _hasLegalProof() {
    return [
      'ursb_certificate',
      'ngo_bureau_permit',
      'marriage_license',
      'mother_church_letter',
    ].any((slot) => (_attachments[slot] ?? const []).isNotEmpty);
  }

  bool _hasLeadershipProof() {
    return (_attachments['leadership_id'] ?? const []).isNotEmpty;
  }

  bool _hasOperationalProof() {
    return (_attachments['church_exterior_photo'] ?? const []).isNotEmpty &&
        (_attachments['church_interior_photo'] ?? const []).isNotEmpty;
  }

  bool _isReadyForSubmit() {
    return _churchName.text.trim().isNotEmpty &&
        _leadPastorName.text.trim().isNotEmpty &&
        _leadPastorNin.text.trim().isNotEmpty &&
        _leadPastorPhone.text.trim().isNotEmpty &&
        _officialEmail.text.trim().isNotEmpty &&
        _district.text.trim().isNotEmpty &&
        _serviceTimes.text.trim().isNotEmpty &&
        _hasLegalProof() &&
        _hasLeadershipProof() &&
        _hasOperationalProof();
  }

  Map<String, dynamic> _values() {
    double? latitude;
    double? longitude;
    if (_gpsLatitude.text.trim().isNotEmpty) {
      latitude = double.tryParse(_gpsLatitude.text.trim());
    }
    if (_gpsLongitude.text.trim().isNotEmpty) {
      longitude = double.tryParse(_gpsLongitude.text.trim());
    }

    return {
      'church_name': _churchName.text.trim(),
      'denomination': _denomination,
      'church_type': _churchType,
      'lead_pastor_name': _leadPastorName.text.trim(),
      'lead_pastor_title': _leadPastorTitle.text.trim().isEmpty
          ? null
          : _leadPastorTitle.text.trim(),
      'lead_pastor_nin': _leadPastorNin.text.trim(),
      'lead_pastor_phone': _leadPastorPhone.text.trim(),
      'official_email': _officialEmail.text.trim(),
      'ordination_note': _ordinationNote.text.trim().isEmpty
          ? null
          : _ordinationNote.text.trim(),
      'legal_basis': _attachments['ursb_certificate']?.isNotEmpty == true
          ? 'ursb'
          : _attachments['ngo_bureau_permit']?.isNotEmpty == true
              ? 'ngo_bureau'
              : _attachments['mother_church_letter']?.isNotEmpty == true
                  ? 'mother_church'
                  : 'marriage_license',
      'legal_reference_number': _legalReferenceNumber.text.trim().isEmpty
          ? null
          : _legalReferenceNumber.text.trim(),
      'mother_church_name': _motherChurchName.text.trim().isEmpty
          ? null
          : _motherChurchName.text.trim(),
      'mother_church_contact': _motherChurchContact.text.trim().isEmpty
          ? null
          : _motherChurchContact.text.trim(),
      'district': _district.text.trim(),
      'sub_county': _subCounty.text.trim().isEmpty
          ? null
          : _subCounty.text.trim(),
      'parish': _parish.text.trim().isEmpty ? null : _parish.text.trim(),
      'village': _village.text.trim().isEmpty ? null : _village.text.trim(),
      'directions': _directions.text.trim().isEmpty
          ? null
          : _directions.text.trim(),
      'gps_latitude': latitude,
      'gps_longitude': longitude,
      'service_times': _serviceTimes.text.trim(),
      'programs': _programs.text.trim().isEmpty ? null : _programs.text.trim(),
      'collects_donations': _collectDonations,
      'bank_account_name': _bankAccountName.text.trim().isEmpty
          ? null
          : _bankAccountName.text.trim(),
      'bank_account_number': _bankAccountNumber.text.trim().isEmpty
          ? null
          : _bankAccountNumber.text.trim(),
      'mobile_money_provider': _mobileMoneyProvider.text.trim().isEmpty
          ? null
          : _mobileMoneyProvider.text.trim(),
      'mobile_money_wallet_name': _mobileMoneyWalletName.text.trim().isEmpty
          ? null
          : _mobileMoneyWalletName.text.trim(),
      'mobile_money_wallet_number': _mobileMoneyWalletNumber.text.trim().isEmpty
          ? null
          : _mobileMoneyWalletNumber.text.trim(),
      'notes': _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    };
  }

  Future<void> _submit() async {
    if (!_isReadyForSubmit()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete all required church registration details first.'),
        ),
      );
      return;
    }

    if (_collectDonations &&
        _bankAccountName.text.trim().isEmpty &&
        _mobileMoneyWalletName.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add a registered church bank account or mobile money wallet for donations.'),
        ),
      );
      return;
    }

    setState(() => _saving = true);
    try {
      final applicationId = await ref
          .read(churchRegistrationRepositoryProvider)
          .submitApplication(
            values: _values(),
            attachments: _attachments,
          );

      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Application submitted'),
          content: Text(
            'Your church registration has been saved as pending verification.\n\nApplication ID: $applicationId',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Done'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Church registration failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _goNext() {
    if (_step == 0) {
      if (_churchName.text.trim().isEmpty ||
          _leadPastorName.text.trim().isEmpty ||
          _leadPastorNin.text.trim().isEmpty ||
          _leadPastorPhone.text.trim().isEmpty ||
          _officialEmail.text.trim().isEmpty ||
          _district.text.trim().isEmpty ||
          _serviceTimes.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Fill the required phase 1 fields first.')),
        );
        return;
      }
      setState(() => _step = 1);
      return;
    }
    _submit();
  }

  void _goBack() {
    if (_step == 0) {
      Navigator.of(context).pop();
    } else {
      setState(() => _step = 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(currentUserProvider);
    final currentUser = authState.value;

    // ── Guard: must be signed in as an Official Account ──────────────────
    if (authState.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (currentUser == null || currentUser.accountType != AccountType.official) {
      return _OfficialAccountGate(
        onAuthenticated: () => setState(() {}),
      );
    }
    // ─────────────────────────────────────────────────────────────────────

    return Scaffold(
      appBar: AppBar(
        title: const Text('Church Registration'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(36),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(Tw.lg, 0, Tw.lg, Tw.sm),
            child: Row(
              children: [
                const Icon(Icons.verified_user_rounded,
                    size: 14, color: AppThemeColors.primary),
                const SizedBox(width: 6),
                Text(
                  'Signed in as Official — ${currentUser.displayName ?? currentUser.email}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppThemeColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(Tw.lg, Tw.md, Tw.lg, 0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(Tw.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Two-phase church onboarding',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: Tw.xs),
                      Text(
                        'Phase 1 creates a pending profile. Phase 2 uploads legal documents, leadership proof, and physical evidence for verification.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Tw.lg, vertical: Tw.sm),
              child: _PhaseHeader(
                  step: _step,
                  onTap: (index) => setState(() => _step = index)),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: SingleChildScrollView(
                  key: ValueKey(_step),
                  physics: const FastChurchFormScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding:
                      const EdgeInsets.fromLTRB(Tw.lg, 0, Tw.lg, Tw.x2l),
                  child: _step == 0
                      ? _buildPhaseOne(context)
                      : _buildPhaseTwo(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhaseOne(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle(context, 'Phase 1 - Basic registration'),
        const SizedBox(height: Tw.md),
        _textField(_churchName, 'Church name', hint: 'EXODUS Worship Center'),
        const SizedBox(height: Tw.md),
        _dropdownField(
          label: 'Denomination',
          value: _denomination,
          items: _denominations,
          onChanged: (value) => setState(() => _denomination = value),
        ),
        const SizedBox(height: Tw.md),
        _dropdownField(
          label: 'Church type',
          value: _churchType,
          items: _churchTypes,
          onChanged: (value) => setState(() => _churchType = value),
        ),
        const SizedBox(height: Tw.md),
        _textField(_leadPastorName, 'Lead pastor / reverend name'),
        const SizedBox(height: Tw.md),
        _textField(_leadPastorTitle, 'Title', hint: 'Pastor, Reverend, Bishop'),
        const SizedBox(height: Tw.md),
        _textField(_leadPastorNin, 'National ID / Passport number'),
        const SizedBox(height: Tw.md),
        _textField(_leadPastorPhone, 'Verified phone number', hint: '+256 7XX XXX XXX'),
        const SizedBox(height: Tw.md),
        _textField(_officialEmail, 'Official church email', keyboardType: TextInputType.emailAddress),
        const SizedBox(height: Tw.md),
        _textField(_ordinationNote, 'Ordination / theology note', maxLines: 2),
        const SizedBox(height: Tw.md),
        _textField(_district, 'District'),
        const SizedBox(height: Tw.md),
        _textField(_subCounty, 'Sub-county'),
        const SizedBox(height: Tw.md),
        _textField(_parish, 'Parish'),
        const SizedBox(height: Tw.md),
        _textField(_village, 'Village'),
        const SizedBox(height: Tw.md),
        _textField(_directions, 'Directions to the church', maxLines: 2),
        const SizedBox(height: Tw.md),
        Row(
          children: [
            Expanded(
              child: _textField(
                _gpsLatitude,
                'GPS latitude',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ),
            const SizedBox(width: Tw.sm),
            Expanded(
              child: _textField(
                _gpsLongitude,
                'GPS longitude',
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ),
          ],
        ),
        const SizedBox(height: Tw.md),
        _textField(_serviceTimes, 'Service times', maxLines: 2, hint: 'Sunday 8:00 AM; Midweek Wednesday 6:00 PM'),
        const SizedBox(height: Tw.md),
        _textField(_programs, 'Programs', maxLines: 2, hint: 'Youth, women, men, children, fellowship'),
        const SizedBox(height: Tw.md),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          value: _collectDonations,
          onChanged: (value) => setState(() => _collectDonations = value),
          title: const Text('Collect donations through the app'),
          subtitle: const Text('Requires a registered church bank account or merchant wallet.'),
        ),
        if (_collectDonations) ...[
          const SizedBox(height: Tw.md),
          _textField(_bankAccountName, 'Registered bank account name'),
          const SizedBox(height: Tw.md),
          _textField(_bankAccountNumber, 'Bank account number'),
          const SizedBox(height: Tw.md),
          _textField(_mobileMoneyProvider, 'Merchant provider', hint: 'MTN MoMo or Airtel Money'),
          const SizedBox(height: Tw.md),
          _textField(_mobileMoneyWalletName, 'Merchant wallet name'),
          const SizedBox(height: Tw.md),
          _textField(_mobileMoneyWalletNumber, 'Merchant wallet number'),
        ],
        const SizedBox(height: Tw.md),
        _textField(_motherChurchName, 'Mother church / headquarters', hint: 'If this is a branch or fellowship'),
        const SizedBox(height: Tw.md),
        _textField(_motherChurchContact, 'Mother church contact', hint: 'Email, phone, or contact person'),
        const SizedBox(height: Tw.md),
        _textField(_legalReferenceNumber, 'Legal reference number', hint: 'URSB / NGO / license reference'),
        const SizedBox(height: Tw.md),
        _textField(_notes, 'Additional notes', maxLines: 3),
        const SizedBox(height: Tw.xl),
        Row(
          children: [
            Expanded(
              child: FilledButton(
                onPressed: _saving ? null : _goNext,
                child: const Text('Continue to Proofs'),
              ),
            ),
            const SizedBox(width: Tw.sm),
            Expanded(
              child: OutlinedButton(
                onPressed: _saving ? null : _goBack,
                child: const Text('Back to Login'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPhaseTwo(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _sectionTitle(context, 'Phase 2 - Proof and uploads'),
        const SizedBox(height: Tw.md),
        Text(
          'Upload at least one legal proof, the leader ID, and clear exterior/interior church photos before submission.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: Tw.lg),
        ..._attachmentSlots.map(
          (slot) => Padding(
            padding: const EdgeInsets.only(bottom: Tw.md),
            child: _AttachmentPicker(
              slot: slot,
              attachments: _attachments[slot.key] ?? const [],
              onPick: () => _pickFiles(slot),
            ),
          ),
        ),
        const SizedBox(height: Tw.sm),
        if (!_hasLegalProof() || !_hasLeadershipProof() || !_hasOperationalProof())
          Container(
            padding: const EdgeInsets.all(Tw.md),
            decoration: BoxDecoration(
              color: AppThemeColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppThemeColors.borderSoft),
            ),
            child: Text(
              'Required before submission: at least one legal document, the leader ID, and both exterior and interior church photos.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        const SizedBox(height: Tw.xl),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: _saving ? null : _goBack,
                child: const Text('Back'),
              ),
            ),
            const SizedBox(width: Tw.sm),
            Expanded(
              child: FilledButton(
                onPressed: _saving ? null : _submit,
                child: Text(_saving ? 'Submitting...' : 'Submit for Review'),
              ),
            ),
          ],
        ),
        if (_saving) ...[
          const SizedBox(height: Tw.md),
          const LinearProgressIndicator(minHeight: 2),
        ],
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge,
    );
  }

  Widget _textField(
    TextEditingController controller,
    String label, {
    String? hint,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
      ),
    );
  }

  Widget _dropdownField({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(growable: false),
      onChanged: onChanged,
      decoration: InputDecoration(labelText: label),
    );
  }
}

class _PhaseHeader extends StatelessWidget {
  const _PhaseHeader({required this.step, required this.onTap});

  final int step;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _PhaseChip(
            index: 0,
            label: 'Phase 1',
            active: step == 0,
            completed: step > 0,
            onTap: () => onTap(0),
          ),
        ),
        const SizedBox(width: Tw.sm),
        Expanded(
          child: _PhaseChip(
            index: 1,
            label: 'Phase 2',
            active: step == 1,
            completed: false,
            onTap: () => onTap(1),
          ),
        ),
      ],
    );
  }
}

class _PhaseChip extends StatelessWidget {
  const _PhaseChip({
    required this.index,
    required this.label,
    required this.active,
    required this.completed,
    required this.onTap,
  });

  final int index;
  final String label;
  final bool active;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final background = active
        ? AppThemeColors.primary
        : completed
            ? AppThemeColors.primary.withValues(alpha: 0.14)
            : AppThemeColors.surface;
    final foreground = active || completed ? AppThemeColors.primary : AppThemeColors.ink;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: Tw.sm, horizontal: Tw.md),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppThemeColors.borderSoft),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 10,
              backgroundColor: active ? Colors.white : foreground.withValues(alpha: 0.12),
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: active ? AppThemeColors.primary : foreground,
                ),
              ),
            ),
            const SizedBox(width: Tw.sm),
            Text(
              label,
              style: TextStyle(
                color: foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AttachmentSlot {
  const _AttachmentSlot(
    this.key,
    this.label,
    this.allowedExtensions, {
    this.allowMultiple = false,
  });

  final String key;
  final String label;
  final List<String> allowedExtensions;
  final bool allowMultiple;
}

class _AttachmentPicker extends StatelessWidget {
  const _AttachmentPicker({
    required this.slot,
    required this.attachments,
    required this.onPick,
  });

  final _AttachmentSlot slot;
  final List<ChurchRegistrationAttachment> attachments;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Tw.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(slot.label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Tw.xs),
            Text(
              slot.allowMultiple ? 'You can add more than one file.' : 'Add the file once.',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: Tw.md),
            FilledButton.tonalIcon(
              onPressed: onPick,
              icon: const Icon(Icons.upload_file_rounded),
              label: Text(attachments.isEmpty ? 'Choose file' : 'Replace / add file'),
            ),
            if (attachments.isNotEmpty) ...[
              const SizedBox(height: Tw.md),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: attachments
                    .map(
                      (file) => Chip(
                        label: Text(file.name),
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ── Official Account Gate ─────────────────────────────────────────────────────

/// Shown inside ChurchRegistrationScreen when the user is not signed in
/// as an Official Account. Embeds OfficialSignUpScreen inline so the
/// user never leaves the registration flow.
class _OfficialAccountGate extends StatelessWidget {
  const _OfficialAccountGate({required this.onAuthenticated});
  final VoidCallback onAuthenticated;

  @override
  Widget build(BuildContext context) {
    return OfficialSignUpScreen(onAuthenticated: onAuthenticated);
  }
}