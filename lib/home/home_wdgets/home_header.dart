import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wallpapper_studio/core/widgets/app_text.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';
import 'package:wallpapper_studio/home/home_page.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required Animation<double> headerAnimation,
    required this.activeWallpaper,
  }) : _headerAnimation = headerAnimation;

  final Animation<double> _headerAnimation;
  final ActiveWallpaper? activeWallpaper;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _headerAnimation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.1),
          end: Offset.zero,
        ).animate(_headerAnimation),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            activeWallpaper != null ? 32 : 48,
            24,
            32,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [
                    Colors.orange.shade600,
                    Colors.red.shade500,
                    Colors.pink.shade600,
                  ],
                ).createShader(bounds),
                child: Text(
                  'Discover Beautiful Wallpapers',
                  style: TextStyle(
                    fontSize: 60.sp,
                    fontFamily: "ClashDisplay",
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    height: 1,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const AppText(
                'Discover curated collections of stunning wallpapers. Browse by\ncategory, preview in full-screen, and set your favorites.',
                fontSize: 24,
                color: AppColors.greyText,
                height: 1.5,
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
