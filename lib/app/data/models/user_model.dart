class UserModel {
  final String id;
  final String username;
  final String phone;
  final String avatarUrl;
  final String address;
  final String? linkedBranchId;

  UserModel({
    required this.id,
    required this.username,
    required this.phone,
    required this.avatarUrl,
    required this.address,
    this.linkedBranchId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      username: json['username'] ?? '',
      phone: json['phone'] ?? '',
      avatarUrl: json['avatarUrl'] ?? '',
      address: json['address'] ?? '',
      linkedBranchId: json['linkedBranchId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'username': username,
      'phone': phone,
      'avatarUrl': avatarUrl,
      'address': address,
      'linkedBranchId': linkedBranchId,
    };
  }
}
