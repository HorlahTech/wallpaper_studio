import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpapper_studio/core/models/wallpaper_category.dart';
import 'package:wallpapper_studio/core/widgets/app_text.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';
import 'package:wallpapper_studio/home/home_wdgets/active_wallpapper_header.dart';
import 'package:wallpapper_studio/home/home_wdgets/home_header.dart';

class ActiveWallpaper {
  final String category;
  final String selectionName;
  final String imagePath;

  ActiveWallpaper({
    required this.category,
    required this.selectionName,
    required this.imagePath,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  ActiveWallpaper? activeWallpaper;
  late AnimationController _headerAnimationController;
  late Animation<double> _headerAnimation;

  final List<WallpaperCategory> categories = [
    WallpaperCategory(
      title: 'Nature',
      description: 'Mountains, Forest and Landscapes',
      wallpaperCount: 3,
      imagePath: 'nature',
      gradientColors: [Colors.green.shade900, Colors.green.shade700],
    ),
    WallpaperCategory(
      title: 'Abstract',
      description: 'Modern Geometric and artistic designs',
      wallpaperCount: 4,
      imagePath: 'abstract',
      gradientColors: [Colors.purple.shade700, Colors.blue.shade500],
    ),
    WallpaperCategory(
      title: 'Urban',
      description: 'Cities, architecture and street',
      wallpaperCount: 6,
      imagePath: 'urban',
      gradientColors: [Colors.grey.shade800, Colors.grey.shade600],
    ),
    WallpaperCategory(
      title: 'Space',
      description: 'Cosmos, planets, and galaxies',
      wallpaperCount: 3,
      imagePath: 'space',
      gradientColors: [Colors.indigo.shade900, Colors.purple.shade900],
    ),
    WallpaperCategory(
      title: 'Minimalist',
      description: 'Clean, simple, and elegant',
      wallpaperCount: 6,
      imagePath: 'minimalist',
      gradientColors: [Colors.brown.shade300, Colors.brown.shade200],
    ),
    WallpaperCategory(
      title: 'Animals',
      description: 'Wildlife and nature photography',
      wallpaperCount: 4,
      imagePath: 'animals',
      gradientColors: [Colors.blue.shade800, Colors.blue.shade600],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _headerAnimationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _headerAnimation = CurvedAnimation(
      parent: _headerAnimationController,
      curve: Curves.easeOutCubic,
    );
    _headerAnimationController.forward();
  }

  @override
  void dispose() {
    _headerAnimationController.dispose();
    super.dispose();
  }

  void _selectWallpaper(WallpaperCategory category) {
    setState(() {
      activeWallpaper = ActiveWallpaper(
        category: category.title,
        selectionName: 'Wallpaper ${category.wallpaperCount}',
        imagePath: category.imagePath,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            activeWallpaper != null
                ? ActiveWallpaperHeader(
                    categories: categories,
                    activeWallpaper: activeWallpaper,
                  )
                : HomeHeader(
                    headerAnimation: _headerAnimation,
                    activeWallpaper: activeWallpaper,
                  ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 48),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AppText(
                        'Categories',

                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),

                      TextButton(
                        onPressed: () {},
                        child: AppText(
                          'See All',
                          color: Color(0xFF808080),
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: 1.4,
                        ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return _buildCategoryCard(categories[index], index);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryCard(WallpaperCategory category, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 400 + (index * 100)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.scale(
          scale: 0.8 + (0.2 * value),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => _selectWallpaper(category),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                colors: category.gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: category.gradientColors.first.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppText(
                    category.title,

                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                  ),
                  const SizedBox(height: 6),
                  AppText(
                    category.description,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(26.r),
                      border: Border.all(color: Colors.white.withOpacity(0.4)),
                    ),
                    child: AppText(
                      '${category.wallpaperCount} wallpapers',

                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
