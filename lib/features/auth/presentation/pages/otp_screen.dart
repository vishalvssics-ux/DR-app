import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; 
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../profile/presentation/pages/create_profile_screen.dart';
import '../../../home/presentation/pages/home_screen.dart';
import '../providers/auth_provider.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({Key? key}) : super(key: key);

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  late List<TextEditingController> _controllers;
  late List<FocusNode> _focusNodes;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(6, (index) => TextEditingController());
    _focusNodes = List.generate(6, (index) => FocusNode());
    
    // Auto-fill OTP for testing if needed
    // _controllers[0].text = '9'; ...
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  String getOtp() {
    return _controllers.map((e) => e.text).join();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final email = authProvider.email ?? 'your email';

    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.only(left: 20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            onPressed: () => Navigator.pop(context),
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
            Text(
              'Verification Code',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                text: 'Please type your verification code send to ',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF6B7280),
                ),
                children: [
                  TextSpan(
                    text: email,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            // OTP Inputs
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(6, (index) => _buildOtpDigit(context, index)),
            ),

            if (authProvider.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(
                   authProvider.error!,
                   style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),

            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don’t receive the code? ', style: GoogleFonts.outfit(color: AppColors.textBlack)),
                const SizedBox(width: 5),
                GestureDetector(
                  onTap: () {
                    if (authProvider.email != null) {
                       authProvider.requestOtp(authProvider.email!);
                    }
                  },
                  child: Text('Resend', style: GoogleFonts.outfit(color: AppColors.textBlack, fontWeight: FontWeight.w700, decoration: TextDecoration.underline)),
                ),
              ],
            ),

            const SizedBox(height: 20),

            CustomButton(
              height: 52,
              gradient: const LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
              text: authProvider.isLoading ? 'Verifying...' : 'Verify',
              onPressed: authProvider.isLoading 
              ? () {}
              : () async {
                final otp = getOtp();
                if (otp.length == 6) {
                   try {
                     await authProvider.verifyOtp(otp);
                     if (context.mounted) {
                        if (authProvider.isProfileCompleted) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                            (route) => false,
                          );
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const CreateAccountScreen()),
                          );
                        }
                     }
                   } catch (e) {
                      // Error handled in provider
                   }
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter a valid 6-digit code")),
                  );
                }
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOtpDigit(BuildContext context, int index) {
    return SizedBox(
      width: 45,
      height: 55,
      child: TextFormField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1, 
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly, 
        ],

        style: GoogleFonts.outfit(
          fontSize: 18, 
          fontWeight: FontWeight.w600,
          color: AppColors.textBlack
        ),
        decoration: InputDecoration(
          counterText: "", 
          contentPadding: EdgeInsets.zero,
          
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),

        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 5) {
              FocusScope.of(context).requestFocus(_focusNodes[index + 1]);
            } else {
              FocusScope.of(context).unfocus();
            }
          } else {
            if (index > 0) {
              FocusScope.of(context).requestFocus(_focusNodes[index - 1]);
            }
          }
        },
      ),
    );
  }
}