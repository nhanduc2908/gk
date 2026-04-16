import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/article_viewmodel.dart';
import '../widgets/article_item.dart';
import '../widgets/responsive_drawer.dart';
import '../widgets/sidebar_widget.dart';
import '../utils/responsive_helper.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isSidebarOpen = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ArticleViewModel>(context, listen: false).loadArticles();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<ArticleViewModel>(context);
    final isDesktop = ResponsiveHelper.isDesktop(context);
    final isTablet = ResponsiveHelper.isTablet(context);

    return Scaffold(
      key: _scaffoldKey,
      appBar: _buildAppBar(context, viewModel, isDesktop),
      drawer: ResponsiveHelper.isMobile(context)
          ? ResponsiveDrawer(
              onCategorySelected: () {
                Navigator.pop(context);
              },
            )
          : null,
      body: Row(
        children: [
          // Sidebar cho Tablet/Desktop
          if (!ResponsiveHelper.isMobile(context) && _isSidebarOpen)
            SidebarWidget(
              onCategorySelected: () {
                setState(() {});
              },
            ),
          // Nội dung chính
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await viewModel.loadArticles();
              },
              child: _buildBody(viewModel),
            ),
          ),
        ],
      ),
      floatingActionButton: (isDesktop || isTablet) && !_isSidebarOpen
          ? FloatingActionButton(
              mini: true,
              child: Icon(Icons.menu),
              onPressed: () {
                setState(() {
                  _isSidebarOpen = true;
                });
              },
            )
          : null,
    );
  }

  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    ArticleViewModel viewModel,
    bool isDesktop,
  ) {
    return AppBar(
      title: Text(
        viewModel.selectedCategory == 'Tất cả'
            ? 'News App'
            : viewModel.selectedCategory,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      centerTitle: false,
      elevation: 0,
      leading: ResponsiveHelper.isMobile(context)
          ? IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                _scaffoldKey.currentState?.openDrawer();
              },
            )
          : (isDesktop && !_isSidebarOpen
              ? IconButton(
                  icon: Icon(Icons.menu),
                  onPressed: () {
                    setState(() {
                      _isSidebarOpen = true;
                    });
                  },
                )
              : (isDesktop && _isSidebarOpen
                  ? IconButton(
                      icon: Icon(Icons.chevron_left),
                      onPressed: () {
                        setState(() {
                          _isSidebarOpen = false;
                        });
                      },
                    )
                  : null)),
      actions: [
        // Nút tìm kiếm
        IconButton(
          icon: Icon(Icons.search),
          onPressed: () {
            _showSearchDialog(context, viewModel);
          },
        ),
        // Nút yêu thích
        Stack(
          children: [
            IconButton(
              icon: Icon(Icons.favorite_border),
              onPressed: () {
                Navigator.pushNamed(context, '/favorites');
              },
            ),
            if (viewModel.favorites.isNotEmpty)
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  padding: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                  child: Text(
                    '${viewModel.favorites.length}',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(width: 8),
      ],
    );
  }

  void _showSearchDialog(BuildContext context, ArticleViewModel viewModel) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String searchQuery = '';
        return AlertDialog(
          title: Text('Tìm kiếm tin tức'),
          content: TextField(
            autofocus: true,
            decoration: InputDecoration(
              hintText: 'Nhập tiêu đề cần tìm...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onChanged: (value) {
              searchQuery = value;
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Hủy'),
            ),
            ElevatedButton(
              onPressed: () {
                viewModel.searchArticles(searchQuery);
                Navigator.pop(context);
              },
              child: Text('Tìm kiếm'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBody(ArticleViewModel viewModel) {
    if (viewModel.isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Đang tải tin tức...', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    if (viewModel.errorMessage.isNotEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red),
            SizedBox(height: 16),
            Text(viewModel.errorMessage, style: TextStyle(fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => viewModel.loadArticles(),
              icon: Icon(Icons.refresh),
              label: Text('Thử lại'),
            ),
          ],
        ),
      );
    }

    if (viewModel.articles.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.newspaper, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Không có bài viết nào',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            SizedBox(height: 8),
            Text(
              'Trong danh mục này',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: ResponsiveHelper.getResponsivePadding(context),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getGridColumnCount(context),
        childAspectRatio: ResponsiveHelper.isMobile(context) ? 0.8 : 0.7,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: viewModel.articles.length,
      itemBuilder: (context, index) {
        return ArticleItem(
          article: viewModel.articles[index],
          onTap: () {
            Navigator.pushNamed(
              context,
              '/detail',
              arguments: viewModel.articles[index],
            );
          },
        );
      },
    );
  }

  int _getGridColumnCount(BuildContext context) {
    if (ResponsiveHelper.isMobile(context)) {
      return 1;
    } else if (ResponsiveHelper.isTablet(context)) {
      return 2;
    } else {
      return 3;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}