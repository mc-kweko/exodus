class Church {
  const Church({
    required this.id,
    required this.name,
    this.logoUrl,
    this.bannerUrl,
    this.denomination,
    this.description,
    this.location,
    this.liveStreamUrl,
    this.isVerified = false,
  });

  final String id;
  final String name;
  final String? logoUrl;
  final String? bannerUrl;
  final String? denomination;
  final String? description;
  final String? location;
  final String? liveStreamUrl;
  final bool isVerified;
}
