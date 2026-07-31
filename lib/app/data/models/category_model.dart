class CategoryModel {
  final String id;
  final String name;
  final String iconName;
  final String? iconPath;


  CategoryModel({
    required this.id,
    required this.name,
    required this.iconName,
    this.iconPath,

  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      iconName: json['iconName'] ?? 'restaurant',
      iconPath: json['iconPath'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'iconName': iconName,
      'iconPath': iconPath??'',

    };
  }
}
