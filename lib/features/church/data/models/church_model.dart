import '../../domain/entities/church.dart';

class ChurchModel extends Church {
  const ChurchModel({
    required super.id,
    required super.name,
    super.logoUrl,
    super.bannerUrl,
    super.denomination,
    super.description,
    super.location,
    super.liveStreamUrl,
    super.isVerified,
  });

  factory ChurchModel.fromJson(Map<String, dynamic> json) => ChurchModel(
        id: json['id'] as String,
        name: json['name'] as String,
        logoUrl: json['logo_url'] as String?,
        bannerUrl: json['banner_url'] as String?,
        denomination: json['denomination'] as String?,
        description: json['description'] as String?,
        // DB uses location_address; fall back to location if present
        location: (json['location_address'] ?? json['location']) as String?,
        liveStreamUrl: json['live_stream_url'] as String?,
        // DB uses status enum ('verified') instead of is_verified bool
        isVerified: json['is_verified'] as bool? ??
            (json['status'] as String?) == 'verified',
      );
}
