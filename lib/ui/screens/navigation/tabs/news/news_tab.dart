import 'package:flutter/material.dart';
import 'package:news_c17/apis/api_manager.dart';
import 'package:news_c17/model/category.dart';
import 'package:news_c17/model/source.dart';
import 'package:news_c17/ui/screens/navigation/tabs/news/news_list.dart';
import 'package:news_c17/ui/widgets/app_error_widget.dart';

class NewsTab extends StatelessWidget {
  final AppCategory category;
  final bool isSearching;
  final String searchQuery;

  const NewsTab(
    this.category, {
    super.key,
    this.isSearching = false,
    this.searchQuery = "",
  });

  @override
  Widget build(BuildContext context) {
    // 1. حالة البحث: إذا كان المستخدم يكتب نصاً في خانة البحث
    if (isSearching && searchQuery.isNotEmpty) {
      return FutureBuilder(
        future: ApiManager.loadSources(category.name),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return AppErrorWidget(message: snapshot.error.toString());
          } else if (snapshot.hasData) {
            // نمرر أول مصدر متاح لتقوم NewsList بالبحث داخله محلياً
            return NewsList(
              source: snapshot.data![0],
              searchQuery: searchQuery,
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      );
    }

    return FutureBuilder(
      future: ApiManager.loadSources(category.name),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return AppErrorWidget(message: snapshot.error.toString());
        } else if (snapshot.hasData) {
          return buildTabsList(snapshot.data!);
        } else {
          return const Center(child: CircularProgressIndicator());
        }
      },
    );
  }

  Widget buildTabsList(List<Source> sources) {
    return DefaultTabController(
      length: sources.length,
      child: Column(
        children: [
          // إخفاء الـ TabBar  عند البحث
          if (!isSearching)
            TabBar(
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              tabs: sources
                  .map((source) => Tab(child: Text(source.name ?? "")))
                  .toList(),
            ),
          Expanded(
            child: TabBarView(
              // تعطيل التمرير في وضع البحث لمنع التداخل
              physics: isSearching
                  ? const NeverScrollableScrollPhysics()
                  : null,
              children: sources
                  .map((source) => NewsList(source: source))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
