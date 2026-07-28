import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:wikipedia_reader/article_view.dart';
import 'package:wikipedia_reader/summary.dart';

void main() {
  // var ls = getFileExtension("demo.txt");
  // print(ls);
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = ArticleViewModel(ArticleModel());
    viewModel.fetchArticle();

    return MaterialApp(debugShowCheckedModeBanner: false, home: ArticleView());
  }
}

class ArticleViewModel extends ChangeNotifier {
  final ArticleModel model;
  Summary? summary;
  Exception? error;
  bool isLoading = false;

  ArticleViewModel(this.model) {
    fetchArticle();
  }

  Future<void> fetchArticle() async {
    isLoading = true;
    notifyListeners();
    try {
      summary = await model.getRandomArticleSummary();
      print('Article loaded: ${summary!.titles.normalized}');
      error = null; // Clear any previous errors.
    } on HttpException catch (e) {
      print('Error loading article: ${e.message}');
      error = e;
      summary = null;
    }
    isLoading = false;
    notifyListeners();
  }
}

class ArticleModel {
  Future<Summary> getRandomArticleSummary() async {
    final uri = Uri.https(
      "en.wikipedia.org",
      '/api/rest_v1/page/random/summary',
    );

    final response = await get(uri);
    if (response.statusCode != 200) {
      throw const HttpException("Failed to update resources");
    }

    return Summary.fromJson(jsonDecode(response.body) as Map<String, Object?>);
  }
}
