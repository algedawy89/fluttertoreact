enum BannerType { image, video, text }

class BannerModel {
  final String id;
  final String title;
  final String subtitle;
  final BannerType type;
  final String mediaUrl;
  final bool isClickable;
  final String? targetBranchId;
  final String? actionText;

  BannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.mediaUrl,
    this.isClickable = true,
    this.targetBranchId,
    this.actionText,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    BannerType bType = BannerType.image;
    if (json['type'] == 'video') bType = BannerType.video;
    if (json['type'] == 'text') bType = BannerType.text;

    return BannerModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      type: bType,
      mediaUrl: json['mediaUrl'] ?? '',
      isClickable: json['isClickable'] ?? true,
      targetBranchId: json['targetBranchId'],
      actionText: json['actionText'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'type': type.name,
      'mediaUrl': mediaUrl,
      'isClickable': isClickable,
      'targetBranchId': targetBranchId,
      'actionText': actionText,
    };
  }
}
