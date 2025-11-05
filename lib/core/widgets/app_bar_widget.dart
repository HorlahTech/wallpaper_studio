import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wallpapper_studio/core/widgets/assets_path.dart';
import 'package:wallpapper_studio/core/widgets/colors.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String currentPage;
  final Function(String) onPageChanged;

  const AppBarWidget({
    super.key,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          SvgPicture.asset(ImagePath.logo, height: 30),

          const SizedBox(width: 12),
          const Text(
            'Wallpaper Studio',
            style: TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          const Spacer(),
          NavButtons(
            currentPage: currentPage,
            onPageChanged: onPageChanged,
            label: 'Home',
            icon: ImagePath.home,
            page: 'home',
          ),
          NavButtons(
            currentPage: currentPage,
            onPageChanged: onPageChanged,
            label: 'Browse',
            icon: ImagePath.browse,
            page: 'browse',
          ),
          NavButtons(
            currentPage: currentPage,
            onPageChanged: onPageChanged,
            label: 'Favourites',
            icon: ImagePath.favourite,
            page: 'favourites',
          ),
          NavButtons(
            currentPage: currentPage,
            onPageChanged: onPageChanged,
            label: 'Settings',
            icon: ImagePath.settings,
            page: 'settings',
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(72);
}

class NavButtons extends StatelessWidget {
  const NavButtons({
    super.key,
    required this.currentPage,
    required this.onPageChanged,
    required this.label,
    required this.icon,
    required this.page,
  });

  final String currentPage;
  final Function(String p1) onPageChanged;
  final String label;
  final String icon;
  final String page;

  @override
  Widget build(BuildContext context) {
    final isActive = currentPage == page;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: TextButton.icon(
        onPressed: () => onPageChanged(page),
        icon: SvgPicture.asset(
          icon,

          colorFilter: ColorFilter.mode(
            isActive ? AppColors.black : AppColors.borderGrey,
            BlendMode.srcIn,
          ),
        ),
        label: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.black : Colors.grey,
            fontSize: 14,

            fontWeight: FontWeight.w400,
          ),
        ),
        style: TextButton.styleFrom(
          backgroundColor: isActive ? AppColors.lightGrey : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: isActive
                ? BorderSide(width: 1, color: AppColors.borderGrey)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
