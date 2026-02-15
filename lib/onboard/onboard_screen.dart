import 'package:d_app/core/Images/images.dart';
import 'package:d_app/core/theme/app_colors.dart';
import 'package:d_app/features/auth/presentation/pages/login_screen.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Define the specific colors from the design
    final Color primaryColor = const Color(0xFF4C4DDC); // Indigo/Purple
    final Color textColor = const Color(0xFF4A4B57); // Grey text

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. BACKGROUND IMAGE (Your existing code)
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.bg_image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. DOCTOR IMAGE
          // Positioned at the bottom right
          Positioned(
            bottom: 0,
            right: -20, // Negative margin to cut off the side slightly like design
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.80, 
              width: MediaQuery.of(context).size.width * 0.9,
              // Takes up 60% height
              child: Image.asset(
                // Replace this with your actual doctor image asset path
                // e.g. AppIcons.doctor_image
                'assets/images/doctor.png', 
                
                
              ),
            ),
          ),

          // 3. TEXT AND BUTTON OVERLAY
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60), // Top spacing

                  // HEADING
                  Text(
                    "Dedicated\nPlatform\nfor Doctors",
                    style: TextStyle(
                     
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                      height: 1.1,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // SUBTITLE
                  // We limit the width so it doesn't overlap the doctor's face too much
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.65,
                    child: Text(
                      "View, accept, and manage patient appointments with real-time notifications.",
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // GET STARTED BUTTON
                Container(
  margin: const EdgeInsets.only(bottom: 40),
  decoration: BoxDecoration(
    // 1. Add the Gradient
    gradient: LinearGradient(
      colors: [AppColors.secondary, AppColors.primary],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    // 2. Border Radius must be on the Container too
    borderRadius: BorderRadius.circular(12),
    // 3. Shadow
    boxShadow: [
      BoxShadow(
        color: AppColors.primary.withOpacity(0.3),
        blurRadius: 20,
        offset: const Offset(0, 10),
      )
    ],
  ),
  child: ElevatedButton(
    onPressed: () {
    Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginScreen()));
    },
    style: ElevatedButton.styleFrom(
      // 4. KEY STEP: Make the button transparent so the gradient shows through
      backgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      
      padding: const EdgeInsets.symmetric(
        horizontal: 60, 
        vertical: 16
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 0,
    ),
    child: const Text(
      "Get Started",
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
    ),
  ),
)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}