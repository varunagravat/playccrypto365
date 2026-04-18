class GameModel {
  final int gameId;
  final String name;
  final String? imageName;
  final int statusId;
  final double minAmount;
  final double maxAmount;
  final String? category;
  final String? provider;

  GameModel({
    required this.gameId,
    required this.name,
    this.imageName,
    required this.statusId,
    required this.minAmount,
    required this.maxAmount,
    this.category,
    this.provider,
  });

  factory GameModel.fromJson(Map<String, dynamic> json) {
    return GameModel(
      gameId: json['game_id'] ?? 0,
      name: json['name'] ?? '',
      imageName: json['imgName'] ?? json['image_name'] ?? json['img'],
      statusId: json['statusId'] ?? json['status_id'] ?? 0,
      minAmount: (json['MinAmount'] ?? json['min_amount'] ?? 0).toDouble(),
      maxAmount: (json['MaxAmount'] ?? json['max_amount'] ?? 0).toDouble(),
      category: json['category'] ?? json['gameType'] ?? json['GameCategory'],
      provider: json['provider'] ?? json['GameProvider'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'game_id': gameId,
      'name': name,
      'imgName': imageName,
      'statusId': statusId,
      'MinAmount': minAmount,
      'MaxAmount': maxAmount,
      'category': category,
      'provider': provider,
    };
  }

  bool get isActive => statusId == 0;

  String get imageUrl {
    if (imageName != null && imageName!.isNotEmpty) {
      return 'https://cdn.coinbet91.com/P65/games/$imageName';
    }
    return '';
  }
}
