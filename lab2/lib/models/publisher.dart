class Publisher {
  final String id;
  final String name;
  final String logo;
  final int newsCount;
  final int followersCount;
  final int followingCount;
  final String description;
  final bool isVerified;
  final bool isFollowing;

  Publisher({
    required this.id,
    required this.name,
    required this.logo,
    required this.newsCount,
    required this.followersCount,
    required this.followingCount,
    required this.description,
    this.isVerified = false,
    this.isFollowing = false,
  });
}
