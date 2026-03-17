import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class CustomButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.width,
  });

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: widget.width,
        height: 50,
        transform: Matrix4.diagonal3Values(isHovered ? 1.05 : 1.0, isHovered ? 1.05 : 1.0, 1.0),
        decoration: BoxDecoration(
          color: widget.isPrimary
              ? (isHovered ? AppColors.buttonHover : AppColors.black)
              : (isHovered ? AppColors.lightGray : AppColors.white),
          border: widget.isPrimary
              ? null
              : Border.all(color: AppColors.dividerColor),
          borderRadius: BorderRadius.zero, // Exact square style from design
          boxShadow: isHovered ? [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 15,
              offset: const Offset(0, 8),
            )
          ] : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onPressed,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  widget.text,
                  style: AppTextStyles.button.copyWith(
                    color: widget.isPrimary ? AppColors.white : AppColors.mutedGray,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
