// import 'package:flutter/material.dart';
// import '../theme/app_colors.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CustomTextField extends StatelessWidget {
//   final String hintText;
//   final String
//   ? prefixIcon;
//   final TextEditingController? controller;
//   final TextInputType keyboardType;
//   final bool obscureText;
//   final Widget? suffixIcon;
//   final bool readOnly;

//   const CustomTextField({
//     Key? key,
//     required this.hintText,
//     this.prefixIcon,
//     this.controller,
//     this.keyboardType = TextInputType.text,
//     this.obscureText = false,
//     this.suffixIcon,
//     this.readOnly = false,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: AppColors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: TextField(
//         controller: controller,
//         keyboardType: keyboardType,
//         obscureText: obscureText,
//         readOnly: readOnly,
//         style: GoogleFonts.outfit(
//           color: AppColors.textBlack,
//           fontSize: 14,
//         ),
//         decoration: InputDecoration(
//           hintText: hintText,
//           hintStyle: GoogleFonts.outfit(
//             color: AppColors.textGrey,
//             fontSize: 13.5,
//           ),
//           prefixIcon: prefixIcon != null
//               ? Padding(
//                   padding: EdgeInsets.only(left: 16, right: 8),
//                   child: Image.asset(prefixIcon!, width: 20, height: 20),
//                 )
//               : null,
//           // prefixIcon: prefixIcon != null
//           //     ? Icon(prefixIcon, color: AppColors.textGrey, size: 20)
//           //     : null,
//           suffixIcon: suffixIcon,
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  // Fixed syntax here:
  final String? prefixIcon; 
  final TextEditingController? controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? suffixIcon;
  final bool readOnly;
  final VoidCallback? onTap;

  const CustomTextField({
    Key? key,
    required this.hintText,
    this.prefixIcon, // Expects path: 'assets/icons/email.png'
    this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.suffixIcon,
    this.readOnly = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        readOnly: readOnly,
        onTap: onTap,
        style: GoogleFonts.outfit(
          color: AppColors.textBlack,
          fontSize: 14,
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: GoogleFonts.outfit(
            color: AppColors.textGrey,
            fontSize: 13.5,
          ),
          // LOGIC FOR IMAGE ASSET AS PREFIX ICON
          prefixIcon: prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.all(12.0), // Padding ensures icon isn't too big
                  child: Image.asset(
                    prefixIcon!,
                   scale: 5,
                  
                    // color: AppColors.textGrey, // UNCOMMENT if you want to tint the icon grey
                  ),
                )
              : null,
          suffixIcon: suffixIcon,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}