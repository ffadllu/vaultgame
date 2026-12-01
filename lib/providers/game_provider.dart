import 'package:flutter/foundation.dart';

import '../data/dummy_games.dart';
import '../models/game.dart';

/// State Management: Provider (ChangeNotifier).
class GameProvider extends ChangeNotifier {
  List<Game> _games = <Game>[];
  final Set<String> _favoriteIds = <String>{};

  String _query = '';
  String _selectedGenre = 'All';
  bool _wishlistOnly = false;

  static const List<String> genres = <String>[
    'All',
    'Action',
    'RPG',
    'Indie',
    'Co-op',
    'Racing',
    'Strategy',
  ];

  // ---------- GETTER ----------
  String get query => _query;
  String get selectedGenre => _selectedGenre;
  bool get wishlistOnly => _wishlistOnly;
  int get wishlistCount => _favoriteIds.length;
  bool get hasActiveFilter =>
      _query.isNotEmpty || _selectedGenre != 'All' || _wishlistOnly;

  List<Game> get allGames => List<Game>.unmodifiable(_games);

  Game get featuredGame => _games.firstWhere(
        (game) => game.isFeatured,
        orElse: () => _games.first,
      );

  /// 5 game rating tertinggi untuk section "Trending".
  List<Game> get trendingGames {
    final sorted = List<Game>.from(_games)
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(5).toList();
  }

  /// Hasil gabungan pencarian + filter genre + filter wishlist.
  List<Game> get visibleGames {
    final keyword = _query.trim().toLowerCase();
    return _games.where((game) {
      final matchQuery = keyword.isEmpty ||
          game.title.toLowerCase().contains(keyword) ||
          game.genre.toLowerCase().contains(keyword) ||
          game.platform.toLowerCase().contains(keyword);
      final matchGenre = _selectedGenre == 'All' || game.genre == _selectedGenre;
      final matchWishlist = !_wishlistOnly || _favoriteIds.contains(game.id);
      return matchQuery && matchGenre && matchWishlist;
    }).toList();
  }

  bool isFavorite(String id) => _favoriteIds.contains(id);

  // ---------- ACTIONS ----------
  void loadGames() {
    _games = List<Game>.from(dummyGames);
    // contoh wishlist awal
    _favoriteIds.addAll(<String>['g2', 'g6']);
    notifyListeners();
  }

  void search(String value) {
    if (_query == value) return;
    _query = value;
    notifyListeners();
  }

  void selectGenre(String genre) {
    _selectedGenre = genre;
    notifyListeners();
  }

  void toggleWishlistOnly() {
    _wishlistOnly = !_wishlistOnly;
    notifyListeners();
  }


  bool toggleFavorite(String id) {
    final added = !_favoriteIds.contains(id);
    if (added) {
      _favoriteIds.add(id);
    } else {
      _favoriteIds.remove(id);
    }
    notifyListeners();
    return added;
  }

  void resetFilters() {
    _query = '';
    _selectedGenre = 'All';
    _wishlistOnly = false;
    notifyListeners();
  }
}