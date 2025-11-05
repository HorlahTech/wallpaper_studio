import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpapper_studio/core/models/wallpaper_category.dart';
import 'package:wallpapper_studio/core/widgets/app_text.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';
import 'package:wallpapper_studio/home/home_page.dart';

class ActiveWallpaperHeader extends StatelessWidget {
  const ActiveWallpaperHeader({
    super.key,
    required this.categories,
    required this.activeWallpaper,
  });

  final List<WallpaperCategory> categories;
  final ActiveWallpaper? activeWallpaper;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
      margin: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Container(
        height: 250.h,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(43.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Hero(
              tag: 'active_wallpaper',
              child: Container(
                width: 100,
                // height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(43.r),
                  gradient: LinearGradient(
                    colors: categories
                        .firstWhere((c) => c.title == activeWallpaper!.category)
                        .gradientColors,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [Colors.orange.shade600, Colors.red.shade500],
                      ).createShader(bounds),
                      child: const AppText(
                        'Your Active Wallpaper',

                        fontSize: 36,
                        fontFamily: "ClashDisplay",
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppText(
                      'This wallpaper is currently set as your active background',
                      color: AppColors.greyText,
                      fontSize: 20,
                    ),

                    const SizedBox(height: 10),
                    Row(
                      children: [
                        AppText(
                          'Category - ',

                          color: AppColors.greyText,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        AppText(
                          activeWallpaper!.category,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        AppText(
                          'Selection - ',
                          color: AppColors.greyText,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        AppText(
                          activeWallpaper!.selectionName,
                          color: AppColors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Column(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.share_outlined, color: Colors.grey.shade600),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                  ),
                ),
                const SizedBox(height: 8),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.settings_outlined,
                    color: Colors.grey.shade600,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.grey.shade100,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
