class PrayerRequest {
  const PrayerRequest({
    required this.id,
    required this.churchId,
    required this.userId,
    required this.body,
    required this.createdAt,
    this.displayName,
    this.isAnonymous = false,
  });

  final String id;
  final String churchId;
  final String userId;
  final String body;
  final DateTime createdAt;
  final String? displayName;
  final bool isAnonymous;
}
