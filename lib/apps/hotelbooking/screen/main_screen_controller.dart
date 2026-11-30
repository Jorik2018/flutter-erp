import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_erp/apps/hotelbooking/screen/home_screen.dart';
import 'package:flutter_erp/apps/hotelbooking/screen/search_screen.dart';
import 'package:flutter_erp/apps/hotelbooking/utils/constants.dart';
import 'package:flutter_erp/apps/hotelbooking/utils/theme.dart';

class MainScreenScreen extends StatefulWidget {
  @override
  _MainScreenScreenState createState() => _MainScreenScreenState();
}

class _MainScreenScreenState extends State<MainScreenScreen>
    with TickerProviderStateMixin {
  late TabController _controller;
  final List<Widget> tabBarScreens = [
    HomeScreen(),
    SearchScreen(),
    SearchScreen(),
    SearchScreen(),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller = TabController(
      length: tabBarScreens.length,
      vsync: this,
      initialIndex: 0,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
    final themeData = ApplicationThemeProvider.get();
    return Scaffold(
      backgroundColor: themeData.scaffoldBackgroundColor,
      body: TabBarView(
        controller: _controller,
        physics: NeverScrollableScrollPhysics(),
        children: tabBarScreens,
      ),
      bottomNavigationBar: TabBar(
        controller: _controller,
        indicatorSize: TabBarIndicatorSize.label,
        indicatorColor: Colors.transparent,
        isScrollable: false,
        tabs: [
          _buildTabIcon("assets/icons/ic_home.png", 0, themeData),
          _buildTabIcon("assets/icons/ic_search.png", 1, themeData),
          _buildTabIcon("assets/icons/ic_favorite.png", 2, themeData),
          _buildTabIcon("assets/icons/ic_cart.png", 3, themeData),
        ],
        onTap: (index) {
          setState(() {});
        },
      ),
    );
  }

  Widget _buildTabIcon(String assetName, int index, ThemeData themeData) {
    return Tab(
      icon: Image.asset(
        assetName,
        width: kBottomItemSize,
        height: kBottomItemSize,
      ),
    );
  }
}
