import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpapper_studio/core/widgets/app_bar_widget.dart';
import 'package:wallpapper_studio/browse/browse_page.dart';
import 'package:wallpapper_studio/favourite/favourite_page.dart';
import 'package:wallpapper_studio/home/home_page.dart';

import 'package:wallpapper_studio/setting/settings_page.dart';

void main() {
  runApp(const WallpaperStudioApp());
}

class WallpaperStudioApp extends StatelessWidget {
  const WallpaperStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1051),
      minTextAdapt: true,
      splitScreenMode: true,

      builder: (_, child) {
        return MaterialApp(
          title: 'Wallpaper Studio',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.orange,
            fontFamily: 'Poppins',
            scaffoldBackgroundColor: const Color(0xFFF5F5F5),
          ),
          home: const MainPage(),
        );
      },
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  String _currentPage = 'home';

  void _handlePageChanged(String page) {
    setState(() {
      _currentPage = page;
    });
  }

  Widget _getCurrentPage() {
    switch (_currentPage) {
      case 'home':
        return const HomePage();
      case 'browse':
        return const BrowsePage();
      case 'favourites':
        return const FavoritesPage();
      case 'settings':
        return const SettingsPage();
      default:
        return const HomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        currentPage: _currentPage,
        onPageChanged: _handlePageChanged,
      ),
      body: _getCurrentPage(),
    );
  }
}
