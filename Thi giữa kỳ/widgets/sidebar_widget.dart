import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_viewmodel.dart';

class SidebarWidget extends StatelessWidget {
  final VoidCallback onCategorySelected;

  const SidebarWidget({
    Key? key,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ArticleViewModel>(context);

    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(24),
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
                  radius: 40,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.newspaper, size: 45, color: Colors.blue.shade700),
                ),
                SizedBox(height: 16),
                Text(
                  'News App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Phiên bản 2.0',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          // Menu items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildSidebarItem(
                  context,
                  icon: Icons.dashboard,
                  title: 'Tổng quan',
                  isSelected: viewModel.selectedCategory == 'Tất cả',
                  onTap: () {
                    viewModel.filterByCategory('Tất cả');
                    onCategorySelected();
                  },
                ),
                Divider(height: 1),
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 0, 8),
                  child: Text(
                    'DANH MỤC NỔI BẬT',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                ...viewModel.categories
                    .where((cat) => cat != 'Tất cả')
                    .map((category) => _buildSidebarItem(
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
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 8, 0, 8),
                  child: Text(
                    'TIỆN ÍCH',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                      letterSpacing: 1,
                    ),
                  ),
                ),
                _buildSidebarItem(
                  context,
                  icon: Icons.favorite,
                  title: 'Bài viết yêu thích',
                  isSelected: false,
                  onTap: () {
                    Navigator.pushNamed(context, '/favorites');
                  },
                ),
                _buildSidebarItem(
                  context,
                  icon: Icons.settings,
                  title: 'Cài đặt',
                  isSelected: false,
                  onTap: () {
                    _showSettingsDialog(context);
                  },
                ),
                _buildSidebarItem(
                  context,
                  icon: Icons.info,
                  title: 'Giới thiệu',
                  isSelected: false,
                  onTap: () {
                    _showAboutDialog(context);
                  },
                ),
              ],
            ),
          ),
          // Footer stats
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              children: [
                _buildStatItem(
                  Icons.article,
                  '${viewModel.articles.length}',
                  'BÀI VIẾT',
                ),
                SizedBox(height: 12),
                _buildStatItem(
                  Icons.favorite,
                  '${viewModel.favorites.length}',
                  'YÊU THÍCH',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.withOpacity(0.1) : null,
          border: isSelected
              ? Border(left: BorderSide(color: Colors.blue, width: 3))
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected ? Colors.blue : Colors.grey.shade600,
            ),
            SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: isSelected ? Colors.blue : Colors.grey.shade800,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.arrow_forward_ios, size: 14, color: Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String value, String label) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade600),
        SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
              ),
            ),
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade500),
            ),
          ],
        ),
      ],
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

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Cài đặt'),
          content: Text('Tính năng đang phát triển...'),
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
                'News App v2.0',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                'Ứng dụng đọc tin tức hiện đại\n'
                'Hỗ trợ đa nền tảng\n'
                'Cập nhật liên tục',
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
