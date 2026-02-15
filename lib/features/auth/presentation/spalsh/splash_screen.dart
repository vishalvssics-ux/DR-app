import 'package:d_app/core/Images/images.dart';
import 'package:d_app/onboard/onboard_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    navigate_home();
  }
  
  navigate_home()async{
  await Future.delayed(const Duration(seconds: 3),(){
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>const OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.splash_bg),
            fit: BoxFit.cover,
          ),
          
        ),
        child: Center(
          child: Image.asset(AppImages.app_title, scale: 4), // Replace with your app title image
        ),
      ),
    );
  }
}