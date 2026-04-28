class Food {
  final int id;
  final String name;
  final String category;
  final String createdAt;

  Food({
    required this.id,
    required this.name,
    required this.category,
    required this.createdAt,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      category: json['category'] ?? json['league'] ?? '',
      createdAt: json['created_at'],
    );
  }
}