import 'package:flutter/material.dart';
import '../models/article_model.dart';
import '../repositories/article_repository.dart';

class ArticleViewModel extends ChangeNotifier {
  final ArticleRepository _repository = ArticleRepository();
  
  List<Article> _articles = [];
  List<Article> _favorites = [];
  List<Article> _filteredArticles = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Article> get articles => _filteredArticles.isEmpty ? _articles : _filteredArticles;
  List<Article> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> loadArticles() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _articles = await _repository.fetchArticles();
      _filteredArticles = [];
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Không thể tải dữ liệu';
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchArticles(String query) {
    if (query.isEmpty) {
      _filteredArticles = [];
    } else {
      _filteredArticles = _articles
          .where((article) =>
              article.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  void toggleFavorite(Article article) {
    if (_favorites.contains(article)) {
      _favorites.remove(article);
    } else {
      _favorites.add(article);
    }
    notifyListeners();
  }

  bool isFavorite(Article article) {
    return _favorites.contains(article);
  }
}
