import '../models/article_model.dart';
import '../mock_data.dart';

class ArticleRepository {
  Future<List<Article>> fetchArticles() async {
    await Future.delayed(Duration(seconds: 1));
    
    try {
      final mockData = MockData.getMockArticles();
      return mockData.map((json) => Article.fromMock(json)).toList();
    } catch (e) {
      throw Exception('Lỗi khi tải dữ liệu: $e');
    }
  }
}