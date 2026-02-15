
import 'package:d_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:d_app/features/auth/presentation/spalsh/splash_screen.dart';
import 'package:d_app/features/profile/presentation/pages/add_consultation_screen.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_colors.dart';





void main()async {
   WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
      ChangeNotifierProvider(create: (_)=>AuthProvider())
        
      
      ],
      child: MaterialApp(
        title: 'Doctor App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'outfit',
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.white,
        // textTheme: GoogleFonts.outfitTextTheme(),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.white,
            elevation: 0,
            iconTheme: IconThemeData(color: AppColors.textBlack),
            titleTextStyle: TextStyle(
              color: AppColors.textBlack,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        home: const AddConsultationScreen(),
      ),
    );
  }
}
