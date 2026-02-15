
import 'package:d_app/core/Images/images.dart';
import 'package:d_app/features/auth/presentation/pages/login_screen.dart';
import 'package:d_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:d_app/features/notifications/presentation/pages/notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';

import 'edit_profile_screen.dart';
import 'edit_consultation_screen.dart';


import 'package:google_fonts/google_fonts.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).getProfile();
    });
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Logout',
          style: GoogleFonts.outfit(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        content: Text(
          'Are you sure you want to Logout?',
          style: GoogleFonts.outfit(
            fontSize: 16,
            color: AppColors.textGrey,
          ),
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: 'No',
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
                  text: 'Yes',
                  onPressed: () {
                    Navigator.push(context,MaterialPageRoute(builder: (context) => const LoginScreen()));
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final doctor = authProvider.doctor;


    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title:  Text('Profile',style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
       // centerTitle: true,
        actions: [
          // IconButton(
          //   icon: const Icon(Icons.notifications_none),
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(builder: (context) => const NotificationsScreen()),
          //     );
          //   },
          // ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _showLogoutDialog(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Image
            Center(
              child: Column(
                children: [
                   CircleAvatar(
                    radius: 50,
                    // Handle profile image URL logic
                    backgroundImage: doctor?.profileImage != null 
                        ? NetworkImage('https://python.sicsglobal.com/drapp_api/${doctor!.profileImage}') 
                        : const NetworkImage('https://i.pravatar.cc/300'), // Fallback
                  ),
                  const SizedBox(height: 12),
                  Text(
                    doctor?.name ?? 'Dr. Name', 
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    doctor?.phoneNumber ?? '+91 0000000000', 
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Details
            _buildDetailItem(AppIcons.ima_registration_icon, 'IMA Registration', doctor?.imaRegNo ?? 'IMA/xxxx/xxxxx'),
            _buildDetailItem(AppIcons.email_icon, 'Email ID', doctor?.email ?? 'email@example.com'),
            _buildDetailItem(AppIcons.specialization_icon, 'Specializations', doctor?.specialization ?? 'Specialization', isChip: true),
            _buildDetailItem(AppIcons.hospital_icon, 'Hospital', doctor?.clinicName ?? 'Hospital Name'),
            _buildDetailItem(AppIcons.location_icon, 'Clinic Address', doctor?.clinicAddress ?? 'Address'),
            
            const SizedBox(height: 20),
            
            // Consultation Timings
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Consultation Timings',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6B7280),
                        ),
                      ),
                      GestureDetector(
                        
                        onTap: () {
                           Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const EditConsultationScreen()),
                          );
                        },
                        child: Image.asset(AppIcons.edit_icon, scale: 5, color: AppColors.textGrey)),
                      // IconButton(
                      //   icon: const Icon(Icons.edit_outlined, size: 20, color: AppColors.textGrey),
                      //   onPressed: () {
                      //      Navigator.push(
                      //       context,
                      //       MaterialPageRoute(builder: (context) => const EditConsultationScreen()),
                      //     );
                      //   },
                      //   padding: EdgeInsets.zero,
                      //   constraints: const BoxConstraints(),
                      // )
                    ],
                  ),
                  const SizedBox(height: 15),
                  // _schedule.entries.map((e) => Padding(
                  //   padding: const EdgeInsets.only(bottom: 8.0),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Text(e.key, style: GoogleFonts.outfit(color: const Color(0xFF6B7280), fontSize: 13)), // Using 1, 2 for days as per design? Design shows Monday, etc.
                  //       Text(e.value, style: GoogleFonts.outfit(color: AppColors.textBlack, fontSize: 13, fontWeight: FontWeight.w500)),
                  //     ],
                  //   ),
                  // )).toList(),
                  const SizedBox(height: 8),
                  Text(
                    'Break Time : 12:00 - 13:00',
                    style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),

             const SizedBox(height: 20),

             // Fees
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEEBFF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.currency_rupee, color: AppColors.primary, size: 20),
              ),
              title: Text(
                'Consultation Fees',
                style: GoogleFonts.outfit(
                  fontSize: 12,
                   color: const Color(0xFF6B7280),
                   fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: Text(
                '₹ ${doctor?.consultationFee ?? 0}/-',
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textBlack,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Edit Button
            CustomButton(
              height: 52,
              gradient: const LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
              text: 'Edit',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const EditProfileScreen()),
                );
              },
            ),
             const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem(String icon, String title, String value, {bool isChip = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEBFF),
              shape: BoxShape.circle,
            ),
            child: Image.asset(icon, scale: 4, color: AppColors.primary)
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: const Color(0xFF6B7280), // Muted text
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                if (isChip)
                  Wrap(
                    spacing: 8,
                    children: value.split(',').map((e) => Chip(
                      label: Text(
                        e.trim(),
                        style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textBlack),
                      ),
                      backgroundColor: const Color(0xFFF3F3F3),
                      side: BorderSide.none,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)), // Slightly rounded rect
                     //padToTextWidth: false,
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
                    )).toList(),
                  )
                else
                  Text(
                    value,
                    style: GoogleFonts.outfit(
                      fontSize: 15, // Slightly larger for value
                      fontWeight: FontWeight.w500,
                      color: AppColors.textBlack,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
