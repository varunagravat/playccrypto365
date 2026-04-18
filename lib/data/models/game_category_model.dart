class GameCategoryModel {
  final String id;
  final String name;
  final String? iconUrl;
  final int gameCount;
  final bool isActive;

  GameCategoryModel({
    required this.id,
    required this.name,
    this.iconUrl,
    this.gameCount = 0,
    this.isActive = true,
  });

  factory GameCategoryModel.fromJson(Map<String, dynamic> json) {
    return GameCategoryModel(
      id: (json['id'] ?? json['category_id'] ?? '').toString(),
      name: json['name'] ?? json['category_name'] ?? '',
      iconUrl: json['icon'] ?? json['icon_url'] ?? json['img'],
      gameCount: json['game_count'] ?? 0,
      isActive: json['status'] == 1 || json['is_active'] == true,
    );
  }
}

// Predefined local categories matching the UI screenshots
class AppCategories {
  static const List<Map<String, dynamic>> defaultCategories = [
    {'id': 'exclusive', 'name': 'Exclusive', 'icon': '💎'},
    {'id': 'casino', 'name': 'Casino', 'icon': '♠️'},
    {'id': 'sports', 'name': 'Sports', 'icon': '⚽'},
    {'id': 'poker', 'name': 'Poker', 'icon': '🃏'},
    {'id': 'lottery', 'name': 'Lottery', 'icon': '🎰'},
    {'id': 'livegame', 'name': 'Live Game', 'icon': '🎲'},
  ];
}
