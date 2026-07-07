import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showBackground;

  const AppLogo({super.key, this.size = 120, this.showBackground = true});

  @override
  Widget build(BuildContext context) {
    Widget logo = Icon(
      Icons.menu_book_rounded,
      size: size * 0.55,
      color: AppColors.primary,
    );

    if (!showBackground) {
      return logo;
    }

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.22),
        boxShadow: const [
          BoxShadow(
            blurRadius: 20,
            offset: Offset(0, 8),
            color: Colors.black12,
          ),
        ],
      ),
      child: Center(child: logo),
    );
  }
}
