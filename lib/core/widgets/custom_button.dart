import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final  text;
  final VoidCallback onPressed;
  final bool isOutlined;
  final double? width;
  final double height;
  // 1. Add a gradient property
  final Gradient? gradient; 

  const CustomButton({
    Key? key,
    required this.text,
    required this.onPressed,
    this.isOutlined = false,
    this.width,
    this.height = 50,
    this.gradient, // 2. Add to constructor
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Common border radius
    final borderRadius = BorderRadius.circular(12);

    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: isOutlined
          ? OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.textGrey),
                shape: RoundedRectangleBorder(
                  borderRadius: borderRadius,
                ),
              ),
              child: Text(
                text,
                style: GoogleFonts.outfit(
                  color: AppColors.textGrey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
          : Container(
              // 3. Apply decoration with gradient here
              decoration: BoxDecoration(
                gradient: gradient, // Use the passed gradient
                color: gradient == null ? AppColors.primary : null, // Fallback color
                borderRadius: borderRadius,
              ),
              child: ElevatedButton(
                onPressed: onPressed,
                style: ElevatedButton.styleFrom(
                  // 4. Make standard button background transparent
                  backgroundColor: Colors.transparent,
                  // 5. Remove shadow so it doesn't clash with gradient
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: borderRadius,
                  ),
                  elevation: 0,
                ),
                child: Text(
                  text,
                  style: GoogleFonts.outfit(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
    );
  }
}