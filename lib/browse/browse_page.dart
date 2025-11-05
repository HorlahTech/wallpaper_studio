import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpapper_studio/core/models/wallpaper.dart';
import 'package:wallpapper_studio/core/models/wallpaper_category.dart';
import 'package:wallpapper_studio/core/widgets/app_text.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';

class BrowsePage extends StatefulWidget {
  const BrowsePage({Key? key}) : super(key: key);

  @override
  State<BrowsePage> createState() => _BrowsePageState();
}

class _BrowsePageState extends State<BrowsePage> with TickerProviderStateMixin {
  bool isGridView = true;
  WallpaperCategory? selectedCategory;
  Wallpaper? selectedWallpaper;
  late AnimationController _viewSwitchController;
  late AnimationController _previewController;

  final List<WallpaperCategory> categories = [
    WallpaperCategory(
      title: 'Nature',
      description: 'Mountains, Forest and Landscapes',
      wallpaperCount: 3,
      gradientColors: [Colors.green.shade900, Colors.green.shade700],
    ),
    WallpaperCategory(
      title: 'Abstract',
      description: 'Modern Geometric and artistic designs',
      wallpaperCount: 4,
      gradientColors: [Colors.purple.shade700, Colors.blue.shade500],
    ),
    WallpaperCategory(
      title: 'Urban',
      description: 'Cities, architecture and street',
      wallpaperCount: 6,
      gradientColors: [Colors.grey.shade800, Colors.grey.shade600],
    ),
    WallpaperCategory(
      title: 'Space',
      description: 'Cosmos, planets, and galaxies',
      wallpaperCount: 3,
      gradientColors: [Colors.indigo.shade900, Colors.purple.shade900],
    ),
    WallpaperCategory(
      title: 'Minimalist',
      description: 'Clean, simple, and elegant',
      wallpaperCount: 3,
      gradientColors: [Colors.brown.shade300, Colors.brown.shade200],
    ),
    WallpaperCategory(
      title: 'Animals',
      description: 'Wildlife and nature photography',
      wallpaperCount: 6,
      gradientColors: [Colors.blue.shade800, Colors.blue.shade600],
    ),
  ];

  final List<Wallpaper> wallpapers = [
    Wallpaper(
      id: '1',
      name: 'Nature 1',
      category: 'Nature',
      tags: ['Nature', 'Ambience', 'Flowers'],
      description:
          'Discover the pure beauty of "Natural Essence" - your gateway to authentic, nature-inspired experiences. Let this unique collection elevate your senses and connect you with the unrefined elements of the natural world.',
      gradientColors: [Colors.teal.shade400, Colors.blue.shade600],
    ),
    Wallpaper(
      id: '2',
      name: 'Nature 2',
      category: 'Nature',
      tags: ['Nature', 'Mountains', 'Sunset'],
      description:
          'Experience breathtaking mountain vistas at golden hour. This stunning wallpaper captures the majestic beauty of nature at its finest.',
      gradientColors: [Colors.orange.shade800, Colors.grey.shade700],
    ),
    Wallpaper(
      id: '3',
      name: 'Nature 3',
      category: 'Nature',
      tags: ['Nature', 'Autumn', 'Forest'],
      description:
          'Walk through an enchanting autumn forest path. Rich colors and serene atmosphere make this perfect for nature lovers.',
      gradientColors: [Colors.orange.shade900, Colors.brown.shade800],
    ),
    Wallpaper(
      id: '4',
      name: 'Nature 4',
      category: 'Nature',
      tags: ['Nature', 'Sunset', 'Ocean'],
      description:
          'Peaceful ocean sunset with vibrant colors reflecting on calm waters. Perfect for creating a tranquil atmosphere.',
      gradientColors: [Colors.pink.shade400, Colors.purple.shade600],
    ),
    Wallpaper(
      id: '5',
      name: 'Nature 5',
      category: 'Nature',
      tags: ['Nature', 'Forest', 'Night'],
      description:
          'Mysterious dark forest under the night sky. Deep blues and greens create an atmospheric and moody scene.',
      gradientColors: [Colors.teal.shade900, Colors.black87],
    ),
    Wallpaper(
      id: '6',
      name: 'Nature 6',
      category: 'Nature',
      tags: ['Nature', 'Mountains', 'Lake'],
      description:
          'Crystal clear mountain lake reflecting towering peaks. A perfect blend of serenity and grandeur.',
      gradientColors: [Colors.blue.shade700, Colors.teal.shade600],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _viewSwitchController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _previewController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _viewSwitchController.dispose();
    _previewController.dispose();
    super.dispose();
  }

  void _toggleView() {
    setState(() {
      isGridView = !isGridView;
    });
    _viewSwitchController.forward(from: 0);
  }

  void _selectCategory(WallpaperCategory category) {
    setState(() {
      selectedCategory = category;
      selectedWallpaper = null;
    });
  }

  void _selectWallpaper(Wallpaper wallpaper) {
    setState(() {
      selectedWallpaper = wallpaper;
    });
    _previewController.forward(from: 0);
  }

  void _toggleFavorite(Wallpaper wallpaper) {
    setState(() {
      wallpaper.isFavorite = !wallpaper.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: selectedCategory == null
          ? _buildCategoriesView()
          : Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        flex: selectedWallpaper == null ? 1 : 3,
                        child: _buildWallpaperGrid(),
                      ),
                      if (selectedWallpaper != null)
                        Expanded(flex: 3, child: _buildPreviewPanel()),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildCategoriesView() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [Colors.orange.shade600, Colors.red.shade500],
                      ).createShader(bounds),
                      child: const AppText(
                        'Browse Categories',

                        fontSize: 60,
                        fontFamily: "ClashDisplay",
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppText(
                      'Explore our curated collections of stunning wallpapers',

                      fontSize: 24,
                      color: AppColors.greyText,
                    ),
                  ],
                ),
                Row(
                  children: [
                    _buildViewToggleButton(Icons.grid_view_rounded, true),
                    const SizedBox(width: 8),
                    _buildViewToggleButton(Icons.view_list_rounded, false),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            isGridView
                ? GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 20,
                          mainAxisSpacing: 20,
                          childAspectRatio: 1.6,
                        ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return _buildCategoryGridCard(categories[index], index);
                    },
                  )
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return _buildCategoryListCard(categories[index], index);
                    },
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildViewToggleButton(IconData icon, bool isGrid) {
    final isActive = isGrid == isGridView;
    return InkWell(
      onTap: () {
        if (isGrid != isGridView) _toggleView();
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? Colors.orange.shade400 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isActive ? Colors.white : Colors.grey.shade600,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildCategoryGridCard(WallpaperCategory category, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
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
          onTap: () => _selectCategory(category),
          child: Container(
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
                  colors: [Colors.black.withOpacity(0.4), Colors.transparent],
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

                    color: Colors.white.withOpacity(0.9),
                    fontSize: 16,

                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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
                      border: Border.all(width: 1, color: Colors.white),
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

  Widget _buildCategoryListCard(WallpaperCategory category, int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => _selectCategory(category),
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 110,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: LinearGradient(
                      colors: category.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        category.title,

                        fontSize: 30,
                        fontWeight: FontWeight.w500,
                        color: AppColors.black,
                      ),
                      const SizedBox(height: 6),
                      AppText(
                        category.description,

                        fontSize: 16,
                        color: AppColors.black,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: EdgeInsets.all(8),

                        decoration: BoxDecoration(
                          color: AppColors.lightGrey,
                          borderRadius: BorderRadius.circular(30.r),
                          border: Border.all(color: AppColors.borderGrey),
                        ),
                        child: AppText(
                          '${category.wallpaperCount} wallpapers',

                          fontSize: 14,
                          color: Colors.black,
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
    );
  }

  Widget _buildWallpaperGrid() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextButton.icon(
              onPressed: () {
                setState(() {
                  selectedCategory = null;
                  selectedWallpaper = null;
                });
              },
              icon: const Icon(Icons.arrow_back, size: 18),
              label: const Text('Back to Categories'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AppText(
                  selectedCategory!.title,
                  fontFamily: "ClashDisplay",
                  fontSize: 48,

                  color: AppColors.black,
                ),

                Row(
                  children: [
                    _buildViewToggleButton(Icons.grid_view_rounded, true),
                    const SizedBox(width: 8),
                    _buildViewToggleButton(Icons.view_list_rounded, false),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: selectedWallpaper == null ? 3 : 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.7,
              ),
              itemCount: wallpapers.length,
              itemBuilder: (context, index) {
                return _buildWallpaperCard(wallpapers[index], index);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWallpaperCard(Wallpaper wallpaper, int index) {
    final isSelected = selectedWallpaper?.id == wallpaper.id;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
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
          onTap: () => _selectWallpaper(wallpaper),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: isSelected
                  ? Border.all(color: Colors.orange.shade400, width: 3)
                  : null,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(isSelected ? 0.15 : 0.08),
                  blurRadius: isSelected ? 16 : 8,
                  offset: Offset(0, isSelected ? 8 : 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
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
                          Colors.black.withOpacity(0.5),
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () => _toggleFavorite(wallpaper),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          wallpaper.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: wallpaper.isFavorite
                              ? Colors.red.shade400
                              : Colors.grey.shade700,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wallpaper.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            wallpaper.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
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

  Widget _buildPreviewPanel() {
    return FadeTransition(
      opacity: _previewController,
      child: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(child: _buildWallpaperDetails()),
                  _buildPhoneMockup(),
                ],
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _toggleFavorite(selectedWallpaper!),
                      icon: Icon(
                        selectedWallpaper!.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                      label: const Text('Save to Favorites'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        side: BorderSide(color: Colors.grey.shade300),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${selectedWallpaper!.name} set as wallpaper!',
                            ),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade400,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Set to Wallpaper',
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneMockup() {
    return Container(
      width: 260,
      height: 560,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.black, width: 8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: selectedWallpaper!.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            Positioned(
              top: 10,
              left: 90,
              right: 90,
              child: Container(
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            Positioned(
              bottom: 8,
              left: 100,
              right: 100,
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWallpaperDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const AppText(
          'Preview',

          fontSize: 32,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
        const SizedBox(height: 32),
        AppText(
          'Name',

          fontSize: 14,
          color: Colors.grey.shade600,
          fontWeight: FontWeight.w500,
        ),

        const SizedBox(height: 6),
        AppText(
          selectedWallpaper!.name,

          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),

        const SizedBox(height: 20),
        AppText(
          'Tags',

          fontSize: 14,
          color: Colors.grey.shade600,
          fontWeight: FontWeight.w500,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: selectedWallpaper!.tags.map((tag) {
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: AppText(
                tag,

                fontSize: 14,
                color: AppColors.greyText,
                fontWeight: FontWeight.w500,
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        AppText(
          'Description',

          fontSize: 14,
          color: AppColors.greyText,
          fontWeight: FontWeight.w500,
        ),

        const SizedBox(height: 8),
        Text(
          selectedWallpaper!.description,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade700,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 32),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildActionButton(Icons.share_outlined, 'Share'),
            const SizedBox(width: 16),
            _buildActionButton(Icons.download_outlined, 'Download'),
            const SizedBox(width: 16),
            _buildActionButton(Icons.settings_outlined, 'Settings'),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('$label clicked'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: Colors.grey.shade700, size: 20),
      ),
    );
  }
}
