import 'package:flutter/material.dart';

class NewsPageViewSection extends StatelessWidget {
  final PageController controller;
  final Function(int) onPageChanged;
  final List<Widget> articles;

  const NewsPageViewSection({
    super.key,
    required this.controller,
    required this.onPageChanged,
    required this.articles,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: PageView(
        controller: controller,
        onPageChanged: onPageChanged,
        children: articles,
      ),
    );
  }
}