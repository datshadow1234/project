import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'data/news.dart';

class NewsDetailScreen extends StatelessWidget {
  final NewsArticle article;
  const NewsDetailScreen({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Color(0xFF003366)),
        title: const Text("Chi tiết tin tức", style: TextStyle(color: Color(0xFF003366), fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Hero(
              tag: article.imageUrl,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: GestureDetector(
                  onTap: () => _showFullImage(context, article.imageUrl),
                  child: Image.network(article.imageUrl, fit: BoxFit.cover, width: double.infinity),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(article.content, style: const TextStyle(fontSize: 16, height: 1.6)),
          ],
        ),
      ),
    );
  }

  void _showFullImage(BuildContext context, String url) {
    Navigator.push(
      context,
      PageRouteBuilder(
        opaque: false,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (context, _, __) => SwipeToDismissImageView(url: url),
      ),
    );
  }
}

class SwipeToDismissImageView extends StatefulWidget {
  final String url;
  const SwipeToDismissImageView({super.key, required this.url});

  @override
  State<SwipeToDismissImageView> createState() => _SwipeToDismissImageViewState();
}

class _SwipeToDismissImageViewState extends State<SwipeToDismissImageView> {
  double _dy = 0.0;
  double _opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _opacity,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        extendBodyBehindAppBar: true,
        body: GestureDetector(
          onVerticalDragUpdate: (details) {
            if (details.delta.dy > 0 || _dy > 0) {
              setState(() {
                _dy += details.delta.dy;
                _opacity = (1.0 - (_dy / 400.0)).clamp(0.0, 1.0);
              });
            }
          },
          onVerticalDragEnd: (details) {
            if (_dy > 100) {
              Navigator.pop(context);
            } else {
              setState(() { _dy = 0.0; _opacity = 1.0; });
            }
          },
          onTap: () => Navigator.pop(context),
          child: Transform.translate(
            offset: Offset(0, _dy),
            child: PhotoView(
              heroAttributes: PhotoViewHeroAttributes(tag: widget.url),
              imageProvider: NetworkImage(widget.url),
              minScale: PhotoViewComputedScale.contained / 1.0,
              maxScale: PhotoViewComputedScale.covered * 1.0,
              backgroundDecoration: const BoxDecoration(color: Colors.transparent),
            ),
          ),
        ),
      ),
    );
  }
}