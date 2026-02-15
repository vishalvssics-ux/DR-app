import 'package:d_app/core/Images/images.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../providers/auth_provider.dart';
import 'otp_screen.dart'; 
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Container(
          margin: const EdgeInsets.only(left: 20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(12)
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            }, 
          ),
        ),
        leadingWidth: 70,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            Text(
              'Enter your Email ID',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Provide your email id to Login and access your account securely.',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: const Color(0xFF6B7280),
                height: 1.5,
              ),
            ),
            const SizedBox(height: 30),
            
            // Email Input Field
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                 controller: _emailController,
                 keyboardType: TextInputType.emailAddress,
                 style: GoogleFonts.outfit(
                   fontWeight: FontWeight.w500,
                   fontSize: 16,
                   color: Colors.black
                 ),
                 cursorColor: AppColors.primary,
                 decoration: InputDecoration(
                   border: InputBorder.none,
                   hintText: 'Email ID',
                   hintStyle: GoogleFonts.outfit(
                     color: const Color(0xFF6B7280), 
                     fontSize: 14
                   ),
                   prefixIcon:Image.asset(AppIcons.email_icon,scale: 4,),
                   prefixIconConstraints: const BoxConstraints(
                     minWidth: 40,
                     minHeight: 40,
                   ),
                   contentPadding: const EdgeInsets.symmetric(vertical: 14),
                 ),
              ),
            ),
            
            if (authProvider.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  authProvider.error!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            const Spacer(),
            
            CustomButton(
              height: 52,
              gradient: LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
              text: authProvider.isLoading ? 'Please wait...' : 'Next',
              onPressed: authProvider.isLoading 
                ? () {} 
                : () async {
                  final email = _emailController.text.trim();
                  if (email.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter your email')),
                    );
                    return;
                  }

                  try {
                    await authProvider.requestOtp(email);
                     if (context.mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const OtpScreen()),
                      );
                    }
                  } catch (e) {
                    // Error is handled in provider and displayed in UI
                  }
                },
            ),
            const SizedBox(height: 20),
            SizedBox(height: MediaQuery.of(context).viewPadding.bottom),
          ],
        ),
      ),
    );
  }
}