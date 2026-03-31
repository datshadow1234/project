import 'package:flutter/material.dart';

class NewsPageIndicator extends StatelessWidget {
  final TabController tabController;
  final int currentPageIndex;
  final Function(int) onUpdateCurrentPageIndex;
  final bool isVisible;

  const NewsPageIndicator({
    super.key,
    required this.tabController,
    required this.currentPageIndex,
    required this.onUpdateCurrentPageIndex,
    this.isVisible = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: currentPageIndex == 0
              ? null
              : () => onUpdateCurrentPageIndex(currentPageIndex - 1),
          icon: const Icon(Icons.arrow_left_rounded, size: 35),
          color: const Color(0xFF003366),
        ),

        TabPageSelector(
          controller: tabController,
          color: Colors.grey[300],
          selectedColor: const Color(0xFF003366),
          indicatorSize: 10,
        ),
        IconButton(
          onPressed: currentPageIndex == 2
              ? null
              : () => onUpdateCurrentPageIndex(currentPageIndex + 1),
          icon: const Icon(Icons.arrow_right_rounded, size: 35),
          color: const Color(0xFF003366),
        ),
      ],
    );
  }
}