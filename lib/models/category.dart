/// Category model
class Category {
  final String id;
  final String name;
  final String icon;
  final String? image;
  final int? count;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    this.image,
    this.count,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'image': image,
    };
  }
}
