import 'package:flutter/material.dart';
import 'package:wikipedia_reader/article_page.dart';
import 'package:wikipedia_reader/main.dart';

class ArticleView extends StatefulWidget {
  const ArticleView({super.key});

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  final ArticleViewModel viewModel = ArticleViewModel(ArticleModel());

  @override
  void initState() {
    super.initState();
    viewModel.fetchArticle();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Wiki Flutter")),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) {
          return switch ((
            viewModel.isLoading,
            viewModel.summary,
            viewModel.error,
          )) {
            (true, _, _) => const CircularProgressIndicator(),
            (_, _, final Exception e) => Text("Error $e"),
            (_, final summary?, _) => ArticlePage(
              summary: summary,
              nextArticleCallBack: viewModel.fetchArticle,
            ),
            _ => const Text("Something went wrong!"),
          };
        },
      ),
    );
  }
}
