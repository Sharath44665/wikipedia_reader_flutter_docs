import 'package:flutter/material.dart';
import 'package:wikipedia_reader/article_widget.dart';
import 'package:wikipedia_reader/summary.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({
    super.key,
    required this.summary,
    required this.nextArticleCallBack,
  });

  final Summary summary;
  final VoidCallback nextArticleCallBack;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          ArticleWidget(summary: summary),
          ElevatedButton(
            onPressed: nextArticleCallBack,
            child: Text("Next Random Article"),
          ),
        ],
      ),
    );
  }
}
