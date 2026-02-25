import 'package:flutter/material.dart';
import 'package:news_c17/model/article.dart';
import 'package:news_c17/ui/providers/theme_provider.dart';
import 'package:news_c17/ui/utils/app_colors.dart';
import 'package:news_c17/ui/utils/extension/int_extensions.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class NewsDetailsSheet extends StatelessWidget {
  final Article article;

  const NewsDetailsSheet({
    super.key,
    required this.article,
    required this.themeProvider,
  });

  final ThemeProvider themeProvider;

  static void show(BuildContext context, Article article) {
    var themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: themeProvider.isLightMode
          ? AppColors.white
          : AppColors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) =>
          NewsDetailsSheet(article: article, themeProvider: themeProvider),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              article.urlToImage ?? "",
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.broken_image),
            ),
          ),
          10.verticalSpace(),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                article.description ?? "No Content Available",
                style: TextStyle(
                  fontSize: 16,
                  color: themeProvider.isLightMode
                      ? AppColors.black
                      : AppColors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () async {
              final Uri url = Uri.parse(article.url ?? "");
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                throw Exception('Could not launch $url');
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: themeProvider.isLightMode
                  ? AppColors.black
                  : AppColors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              "View Full Article",
              style: TextStyle(
                color: themeProvider.isLightMode
                    ? AppColors.white
                    : AppColors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
