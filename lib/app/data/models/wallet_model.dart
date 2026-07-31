class WalletModel {
  final String id;
  final String walletName;
  final String pointNumber;
  final String logoUrl;
  final String hexColor;

  WalletModel({
    required this.id,
    required this.walletName,
    required this.pointNumber,
    required this.logoUrl,
    required this.hexColor,
  });

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] ?? '',
      walletName: json['walletName'] ?? '',
      pointNumber: json['pointNumber'] ?? '',
      logoUrl: json['logoUrl'] ?? '',
      hexColor: json['hexColor'] ?? '#228C5B',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walletName': walletName,
      'pointNumber': pointNumber,
      'logoUrl': logoUrl,
      'hexColor': hexColor,
    };
  }
}
