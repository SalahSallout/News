import 'package:flutter/material.dart';
import 'package:news_c17/apis/api_manager.dart';
import 'package:news_c17/model/article.dart';
import 'package:news_c17/model/source.dart';
import 'package:news_c17/ui/widgets/app_error_widget.dart';

import 'news_widget.dart';

class NewsList extends StatelessWidget {
  final Source? source;
  final String? searchQuery;

  const NewsList({super.key, this.source, this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: ApiManager.loadArticles(source?.id ?? ""),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return AppErrorWidget(message: snapshot.error.toString());
        } else if (snapshot.hasData) {
          List<Article> articles = snapshot.data!;

          if (searchQuery != null && searchQuery!.isNotEmpty) {
            articles = articles.where((article) {
              final title = article.title?.toLowerCase() ?? "";
              final query = searchQuery!.toLowerCase();
              return title.contains(query);
            }).toList();
          }
          return ListView.builder(
            itemCount: articles.length,
            itemBuilder: (context, index) {
              return NewsWidget(article: articles[index]);
            },
          );
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }
}
