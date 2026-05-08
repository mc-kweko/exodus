class ChurchEvent {
  const ChurchEvent({
    required this.id,
    required this.churchId,
    required this.title,
    required this.startsAt,
    this.endsAt,
    this.description,
    this.location,
  });

  final String id;
  final String churchId;
  final String title;
  final DateTime startsAt;
  final DateTime? endsAt;
  final String? description;
  final String? location;
}
