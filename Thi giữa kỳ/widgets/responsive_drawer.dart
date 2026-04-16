import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_viewmodel.dart';
import '../views/favorite_screen.dart';

class ResponsiveDrawer extends StatelessWidget {
  final VoidCallback onCategorySelected;

  const ResponsiveDrawer({
    Key? key,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ArticleViewModel>(context);

    return Drawer(
      child: Column(
        children: [
          // Header với gradient
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade700, Colors.blue.shade900],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.newspaper, size: 40, color: Colors.blue.shade700),
                ),
                SizedBox(height: 12),
                Text(
                  'News App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Cập nhật tin tức mỗi ngày',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  context,
                  icon: Icons.home,
                  title: 'Trang chủ',
                  isSelected: viewModel.selectedCategory == 'Tất cả',
                  onTap: () {
                    viewModel.filterByCategory('Tất cả');
                    onCategorySelected();
                  },
                ),
                Divider(height: 1),
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 12, 0, 8),
                  child: Text(
                    'DANH MỤC',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
                ...viewModel.categories
                    .where((cat) => cat != 'Tất cả')
                    .map((category) => _buildDrawerItem(
                          context,
                          icon: _getCategoryIcon(category),
                          title: category,
                          isSelected: viewModel.selectedCategory == category,
                          onTap: () {
                            viewModel.filterByCategory(category);
                            onCategorySelected();
                          },
                        )),
                Divider(height: 20),
                _buildDrawerItem(
                  context,
                  icon: Icons.favorite,
                  title: 'Yêu thích',
                  isSelected: false,
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => FavoriteScreen()),
                    );
                  },
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.info,
                  title: 'Giới thiệu',
                  isSelected: false,
                  onTap: () {
                    Navigator.pop(context);
                    _showAboutDialog(context);
                  },
                ),
              ],
            ),
          ),
          // Footer
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Row(
              children: [
                Icon(Icons.phone, size: 16, color: Colors.grey),
                SizedBox(width: 8),
                Text(
                  'Liên hệ: support@newsapp.com',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: isSelected ? Colors.blue : Colors.grey.shade700,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: isSelected ? Colors.blue : Colors.grey.shade800,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      trailing: isSelected ? Icon(Icons.check, color: Colors.blue) : null,
      tileColor: isSelected ? Colors.blue.withOpacity(0.1) : null,
      onTap: onTap,
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Công nghệ':
        return Icons.computer;
      case 'Lập trình':
        return Icons.code;
      case 'Khoa học':
        return Icons.science;
      case 'Thể thao':
        return Icons.sports_soccer;
      case 'Giáo dục':
        return Icons.school;
      case 'Kinh tế':
        return Icons.attach_money;
      case 'Giải trí':
        return Icons.movie;
      case 'Sức khỏe':
        return Icons.health_and_safety;
      case 'Du lịch':
        return Icons.flight;
      default:
        return Icons.category;
    }
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Giới thiệu'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.newspaper, size: 50, color: Colors.blue),
              SizedBox(height: 10),
              Text(
                'News App',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                'Phiên bản 2.0.0',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 10),
              Text(
                'Ứng dụng đọc tin tức với nhiều tính năng:\n'
                '• Xem tin tức theo danh mục\n'
                '• Tìm kiếm bài viết\n'
                '• Lưu bài viết yêu thích\n'
                '• Giao diện responsive\n'
                '• Hỗ trợ mobile, tablet, desktop',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Đóng'),
            ),
          ],
        );
      },
    );
  }
}