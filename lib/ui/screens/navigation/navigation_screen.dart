import 'package:flutter/material.dart';
import 'package:news_c17/model/category.dart';
import 'package:news_c17/ui/providers/theme_provider.dart';
import 'package:news_c17/ui/screens/navigation/tabs/news/news_tab.dart';
import 'package:news_c17/ui/utils/app_colors.dart';
import 'package:news_c17/ui/widgets/app_drawer.dart';
import 'package:provider/provider.dart';

class NewsScreen extends StatefulWidget {
  final AppCategory category;

  const NewsScreen(this.category, {super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late ThemeProvider themeProvider;

  bool isSearching = false;
  String searchQuery = "";
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    themeProvider = Provider.of(context);

    return Scaffold(
      // تبديل ال AppBar بناءً على حالة البحث ليتطابق مع الصور
      appBar: isSearching ? _buildSearchAppBar() : _buildDefaultAppBar(),

      //اخفاء ايقونة ال Drawer عند البحث
      drawer: isSearching ? null : const AppDrawer(),

      body: NewsTab(
        widget.category,
        isSearching: isSearching,
        searchQuery: searchQuery,
      ),
    );
  }

  PreferredSizeWidget _buildSearchAppBar() {
    bool isLight = themeProvider.isLightMode;

    return AppBar(
      automaticallyImplyLeading: false, // يحذف أيقونة الدرج والرجوع
      backgroundColor: isLight ? Colors.white : Colors.black,
      elevation: 0,
      titleSpacing: 13,
      title: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isLight ? AppColors.black : AppColors.white,
            width: 1,
          ),
        ),
        child: TextField(
          controller: searchController,
          autofocus: true,
          style: TextStyle(
            color: themeProvider.isLightMode ? Colors.black : Colors.white,
            fontSize: 18,
          ),
          cursorColor: isLight ? Theme.of(context).primaryColor : Colors.black,
          decoration: InputDecoration(
            hintText: "Search",
            hintStyle: TextStyle(color: Colors.grey.shade600),
            prefixIcon: Icon(
              Icons.search,
              color: isLight ? AppColors.black : AppColors.white,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                Icons.close,
                color: isLight ? AppColors.black : AppColors.white,
              ),
              onPressed: () {
                setState(() {
                  isSearching = false;
                  searchController.clear();
                  searchQuery = "";
                });
              },
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
          ),
          onChanged: (value) {
            setState(() {
              searchQuery = value;
            });
          },
        ),
      ),
    );
  }

  PreferredSizeWidget _buildDefaultAppBar() {
    return AppBar(
      title: Text(widget.category.name),
      actions: [
        IconButton(
          onPressed: () => setState(() => isSearching = true),
          icon: const Icon(Icons.search, size: 28),
        ),
      ],
    );
  }
}
