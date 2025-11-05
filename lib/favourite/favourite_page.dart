import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wallpapper_studio/core/widgets/app_text.dart';
import 'package:wallpapper_studio/core/widgets/assets_path.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';

class Wallpaper {
  final String id;
  final String name;
  final String category;
  final List<Color> gradientColors;
  bool isFavorite;

  Wallpaper({
    required this.id,
    required this.name,
    required this.category,
    required this.gradientColors,
    this.isFavorite = true,
  });
}

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage>
    with TickerProviderStateMixin {
  late AnimationController _emptyStateController;
  late Animation<double> _emptyStateAnimation;

  List<Wallpaper> favoriteWallpapers = [
    Wallpaper(
      id: '1',
      name: 'Nature 1',
      category: 'Nature',
      gradientColors: [Colors.grey.shade700, Colors.grey.shade500],
    ),
    Wallpaper(
      id: '2',
      name: 'Nature 2',
      category: 'Nature',
      gradientColors: [Colors.orange.shade800, Colors.grey.shade700],
    ),
    Wallpaper(
      id: '3',
      name: 'Nature 3',
      category: 'Nature',
      gradientColors: [Colors.orange.shade900, Colors.brown.shade800],
    ),
    Wallpaper(
      id: '4',
      name: 'Nature 4',
      category: 'Nature',
      gradientColors: [Colors.pink.shade400, Colors.blue.shade600],
    ),
    Wallpaper(
      id: '5',
      name: 'Nature 5',
      category: 'Nature',
      gradientColors: [Colors.teal.shade900, Colors.black87],
    ),
    Wallpaper(
      id: '6',
      name: 'Nature 6',
      category: 'Nature',
      gradientColors: [Colors.blue.shade700, Colors.teal.shade600],
    ),
    Wallpaper(
      id: '7',
      name: 'Nature 5',
      category: 'Nature',
      gradientColors: [Colors.teal.shade900, Colors.teal.shade700],
    ),
    Wallpaper(
      id: '8',
      name: 'Nature 4',
      category: 'Nature',
      gradientColors: [Colors.pink.shade300, Colors.purple.shade400],
    ),
    Wallpaper(
      id: '9',
      name: 'Nature 2',
      category: 'Nature',
      gradientColors: [Colors.grey.shade800, Colors.grey.shade600],
    ),
    Wallpaper(
      id: '10',
      name: 'Nature 6',
      category: 'Nature',
      gradientColors: [Colors.blue.shade800, Colors.teal.shade700],
    ),
    Wallpaper(
      id: '11',
      name: 'Nature 1',
      category: 'Nature',
      gradientColors: [Colors.grey.shade700, Colors.green.shade600],
    ),
    Wallpaper(
      id: '12',
      name: 'Nature 3',
      category: 'Nature',
      gradientColors: [Colors.orange.shade800, Colors.brown.shade700],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _emptyStateController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _emptyStateAnimation = CurvedAnimation(
      parent: _emptyStateController,
      curve: Curves.easeOutCubic,
    );
    Navigator();
    if (favoriteWallpapers.isEmpty) {
      _emptyStateController.forward();
    }
  }

  @override
  void dispose() {
    _emptyStateController.dispose();
    super.dispose();
  }

  void _removeFavorite(Wallpaper wallpaper) {
    setState(() {
      favoriteWallpapers.removeWhere((w) => w.id == wallpaper.id);
      if (favoriteWallpapers.isEmpty) {
        _emptyStateController.forward(from: 0);
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${wallpaper.name} removed from favorites'),
        action: SnackBarAction(
          label: 'Undo',
          textColor: Colors.orange.shade300,
          onPressed: () {
            setState(() {
              favoriteWallpapers.add(wallpaper);
            });
          },
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  void _navigateToBrowse() {
    // Navigate to browse page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Navigate to Browse page'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: favoriteWallpapers.isEmpty
          ? _buildEmptyState()
          : _buildFavoritesList(),
    );
  }

  Widget _buildFavoritesList() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShaderMask(
              shaderCallback: (bounds) => LinearGradient(
                colors: [Colors.orange.shade600, Colors.red.shade500],
              ).createShader(bounds),
              child: const AppText(
                'Saved Wallpapers',

                fontSize: 60,
                fontWeight: FontWeight.w500,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            AppText(
              'Your saved wallpapers collection',
              fontSize: 24,
              color: AppColors.greyText,
            ),
            const SizedBox(height: 32),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: favoriteWallpapers.length,
              itemBuilder: (context, index) {
                return _buildWallpaperCard(favoriteWallpapers[index], index);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWallpaperCard(Wallpaper wallpaper, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 30)),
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
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Preview ${wallpaper.name}'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: wallpaper.gradientColors,
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => _removeFavorite(wallpaper),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.favorite,
                          color: Colors.orange.shade400,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wallpaper.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            wallpaper.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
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

  Widget _buildEmptyState() {
    return Center(
      child: FadeTransition(
        opacity: _emptyStateAnimation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.2),
            end: Offset.zero,
          ).animate(_emptyStateAnimation),
          child: Padding(
            padding: const EdgeInsets.all(48),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(ImagePath.noSavedIcon),
                const SizedBox(height: 32),
                const AppText(
                  'No Saved Wallpapers',

                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                ),

                const SizedBox(height: 12),
                AppText(
                  'Start saving your favorite wallpapers to see them here',
                  fontSize: 14,
                  color: Color(0xFF575757),
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: _navigateToBrowse,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade400,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const AppText(
                    'Browse Wallpapers',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
