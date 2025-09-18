import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class GlassBox extends StatelessWidget {
  final Widget child;
  const GlassBox({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.glassFill,
        border: Border.all(color: AppColors.glassBorder, width: 1.5),
      ),
      child: child,
    );
  }
}