class Commodity {
  final String id;
  final String name;
  final String category;
  final String? imageUrl;

  Commodity({
    required this.id,
    required this.name,
    required this.category,
    this.imageUrl,
  });

  // TODO: Add fromJson and toJson methods for serialization
  // TODO: Add copyWith method
  // TODO: Add equality checks
}

