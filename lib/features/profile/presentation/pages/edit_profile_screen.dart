import 'package:d_app/core/Images/images.dart';
import 'package:d_app/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';

import 'package:google_fonts/google_fonts.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // In a real app, use text controllers initialized with provider data
    // For this demo, generic structure
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Stack(
              children: [
                 const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFFF0F0F0),
                   child: Icon(Icons.person, size: 50, color: Colors.white),
                   // In real app, show selected image
                ),
                Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add_circle, color: Color(0xFFE0E0E0), size: 24), // Placeholder edit icon
                    )
                )

              ],
            ),
             const SizedBox(height: 10),
             Text(
               '+ Add Image',
               style: GoogleFonts.outfit(
                 color: const Color(0xFF6B7280),
                 fontSize: 14,
                 fontWeight: FontWeight.w500,
               ),
             ),
             const SizedBox(height: 30),

              CustomTextField(hintText: 'Name', prefixIcon: AppIcons.name_icon),
              SizedBox(height: 16),
             // Chip input mockup for specializations
              CustomTextField(hintText: 'Specialization', prefixIcon: AppIcons.specialization_icon),
             // Ideally this would be a specialized widget for chips
              SizedBox(height: 16),
              CustomTextField(hintText: 'Email ID', prefixIcon: AppIcons.email_icon),
              SizedBox(height: 16),
              CustomTextField(hintText: 'Hospital / Clinic name', prefixIcon: AppIcons.hospital_icon),
              SizedBox(height: 16),
              CustomTextField(hintText: 'Clinic address', prefixIcon: AppIcons.location_icon),
              SizedBox(height: 16),
              CustomTextField(hintText: 'IMA Registration No', prefixIcon: AppIcons.ima_icon),
               SizedBox(height: 16),
              CustomTextField(hintText: 'Consultation Fees', prefixIcon: AppIcons.rupee_icon),
             
             const SizedBox(height: 40),

             Row(
               children: [
                 Expanded(
                   child: CustomButton(
                    height: 52,
              gradient: const LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
                     text: 'Cancel',
                     isOutlined: true,
                     onPressed: () => Navigator.pop(context),
                   ),
                 ),
                 const SizedBox(width: 16),
                 Expanded(
                   child: CustomButton(
                     height: 52,
              gradient: const LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
                     text: 'Submit',
                     onPressed: () {
                       // Update logic
                       Navigator.pop(context);
                     },
                   ),
                 ),
               ],
             )
          ],
        ),
      ),
    );
  }
}
