import 'package:flutter/foundation.dart';
import '../data/models/game_model.dart';
import '../data/models/game_category_model.dart';
import '../data/services/api_service.dart';

enum GameLoadStatus { initial, loading, loaded, error }

class GameViewModel extends ChangeNotifier {
  final ApiService _apiService;

  GameViewModel(this._apiService);

  GameLoadStatus _status = GameLoadStatus.initial;
  List<GameModel> _allGames = [];
  List<GameModel> _filteredGames = [];
  String _searchQuery = '';
  String _selectedCategory = 'exclusive';
  String? _errorMessage;

  GameLoadStatus get status => _status;
  List<GameModel> get games => _filteredGames;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == GameLoadStatus.loading;
  bool get hasError => _status == GameLoadStatus.error;

  final List<Map<String, dynamic>> categories = [
    {'id': 'exclusive', 'name': 'Exclusive', 'emoji': '💎'},
    {'id': 'casino', 'name': 'Casino', 'emoji': '♠️'},
    {'id': 'sports', 'name': 'Sports', 'emoji': '⚽'},
    {'id': 'poker', 'name': 'Poker', 'emoji': '🃏'},
    {'id': 'lottery', 'name': 'Lottery', 'emoji': '🎰'},
    {'id': 'live', 'name': 'Live', 'emoji': '📺'},
  ];

  Future<void> loadGames() async {
    _status = GameLoadStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final games = await _apiService.getAllGames();
      _allGames = games;
      _applyFilters();
      _status = GameLoadStatus.loaded;
    } catch (e) {
      _errorMessage = e.toString();
      _status = GameLoadStatus.error;
      // Load mock data on failure for demo purposes
      _loadMockData();
    }
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void setCategory(String categoryId) {
    _selectedCategory = categoryId;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    var filtered = List<GameModel>.from(_allGames);

    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered
          .where((game) =>
              game.name.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }

    _filteredGames = filtered;
  }

  void _loadMockData() {
    _allGames = [
      GameModel(
        gameId: 1,
        name: 'Crazy Time',
        statusId: 0,
        minAmount: 0,
        maxAmount: 0,
        category: 'live',
        imageName: 'evo_crazy_time.jpg',
      ),
      GameModel(
        gameId: 2,
        name: 'Teen Patti',
        statusId: 0,
        minAmount: 10,
        maxAmount: 50000,
        category: 'casino',
        imageName: 'teen_patti.jpg',
      ),
      GameModel(
        gameId: 3,
        name: 'Aviator',
        statusId: 0,
        minAmount: 5,
        maxAmount: 100000,
        category: 'exclusive',
      ),
      GameModel(
        gameId: 4,
        name: 'Dragon Tiger',
        statusId: 0,
        minAmount: 10,
        maxAmount: 25000,
        category: 'casino',
      ),
      GameModel(
        gameId: 5,
        name: 'Andar Bahar',
        statusId: 0,
        minAmount: 5,
        maxAmount: 10000,
        category: 'casino',
      ),
      GameModel(
        gameId: 6,
        name: 'Lightning Roulette',
        statusId: 0,
        minAmount: 10,
        maxAmount: 200000,
        category: 'live',
      ),
    ];
    _applyFilters();
    _status = GameLoadStatus.loaded;
  }
}
