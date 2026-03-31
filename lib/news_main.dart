import 'dart:async';
import 'package:flutter/material.dart';
import 'package:project/screen1.dart';
import 'package:project/video.dart';
import 'NewsDetailScreen.dart';
import 'NewsPageIndicator.dart';
import 'NewsPageViewSection.dart';
import 'NewsSearchBar.dart';
import 'data/news.dart';
import 'storage_service.dart';

class NewsMainScreen extends StatefulWidget {
  const NewsMainScreen({super.key});

  @override
  State<NewsMainScreen> createState() => _NewsMainScreenState();
}

class _NewsMainScreenState extends State<NewsMainScreen> with TickerProviderStateMixin {
  late PageController _pageController;
  late TabController _tabController;
  late TextEditingController _searchController;
  int _currentPageIndex = 0;
  int _currentBottomIndex = 0;

  Timer? _timer;
  List<NewsArticle> _displayedArticles = [];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.85);
    _searchController = TextEditingController();
    _displayedArticles = List.from(allNewsData);
    _tabController = TabController(length: allNewsData.length, vsync: this);
    _startAutoPlay();
  }

  void _handleLiveSearch(String query) {
    setState(() {
      _displayedArticles = query.trim().isEmpty
          ? List.from(allNewsData)
          : allNewsData.where((a) => a.title.toLowerCase().contains(query.toLowerCase())).toList();

      _currentPageIndex = 0;
      if (_pageController.hasClients) _pageController.jumpToPage(0);
      _tabController.dispose();
      _tabController = TabController(length: _displayedArticles.isEmpty ? 1 : _displayedArticles.length, vsync: this);
    });
    _startAutoPlay();
  }

  void _startAutoPlay() {
    _timer?.cancel();
    if (_displayedArticles.length <= 1) return;
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_currentPageIndex < _displayedArticles.length - 1) {
        _currentPageIndex++;
      } else {
        _currentPageIndex = 0;
      }
      if (_pageController.hasClients) {
        _pageController.animateToPage(_currentPageIndex, duration: const Duration(milliseconds: 600), curve: Curves.easeOutQuart);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _currentBottomIndex == 0 ? _buildAppBar() : null,

      body: IndexedStack(
        index: _currentBottomIndex,
        children: [
          _buildNewsHome(),
          const CalculatorScreen1(),
          const WatchScreen(),
        ],
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1)],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
          child: BottomNavigationBar(
            currentIndex: _currentBottomIndex,
            onTap: (index) => setState(() => _currentBottomIndex = index),
            type: BottomNavigationBarType.fixed,
            selectedItemColor: const Color(0xFF003366),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Trang chủ'),
              BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Máy tính'),
              BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Video'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1)],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
        child: BottomNavigationBar(
          currentIndex: _currentBottomIndex,
          onTap: (index) => setState(() => _currentBottomIndex = index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF003366),
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Trang chủ'),
            BottomNavigationBarItem(icon: Icon(Icons.calculate), label: 'Máy tính'),
            BottomNavigationBarItem(icon: Icon(Icons.bookmark), label: 'Video'),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('Tin tức', style: TextStyle(color: Color(0xFF003366), fontWeight: FontWeight.bold)),
      backgroundColor: Colors.white,
      elevation: 0,
    );
  }

  Widget _buildNewsHome() {
    return SingleChildScrollView(
      child: Column(
        children: [
          NewsSearchBar(
            controller: _searchController,
            onChanged: _handleLiveSearch,
            onSubmitted: (v) => FocusScope.of(context).unfocus(),
          ),
          const SizedBox(height: 10),
          if (_displayedArticles.isEmpty)
            const SizedBox(height: 260, child: Center(child: Text("Không tìm thấy tin tức")))
          else ...[
            NewsPageViewSection(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() => _currentPageIndex = index);
                if (_tabController.length > index) _tabController.index = index;
              },
              articles: _displayedArticles.map((article) {
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => NewsDetailScreen(article: article))),
                  child: article.widget,
                );
              }).toList(),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: NewsPageIndicator(
                tabController: _tabController,
                currentPageIndex: _currentPageIndex,
                onUpdateCurrentPageIndex: (i) => _pageController.jumpToPage(i),
                isVisible: true,
              ),
            ),
          ],
        ],
      ),
    );
  }
}