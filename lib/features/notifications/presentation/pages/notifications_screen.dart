import 'package:d_app/core/Images/images.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title:  Text('Notifications',style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
      //  centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildNotificationItem(
            'New Appointment Request',
            'Rajesh Kumar has requested an appointment for Feb 3, 2026 at 10:00 AM',
            'Feb 2, 2026 at 6:30 PM',
            AppIcons.dob_icon,
            isUnread: true,
          ),
          const SizedBox(height: 16),
          _buildNotificationItem(
            'Email Notification Sent',
            'Appointment confirmation email sent to Priya Sharma at priya.sharma@email.com',
            'Feb 2, 2026 at 6:30 PM',
            AppIcons.email_icon,
            isUnread: true,
          ),
           const SizedBox(height: 16),
          _buildNotificationItem(
            'Cancellation Notice',
            'Priya Sharma has canceled her appointment originally scheduled for Feb 5, 2026',
            'Feb 4, 2026 at 11:00 AM',
            AppIcons.dob_icon,
            isUnread: false,
          ),
           const SizedBox(height: 16),
           _buildNotificationItem(
            'New Appointment Request',
            'Rajesh Kumar has requested an appointment for Feb 3, 2026 at 10:00 AM',
            'Feb 2, 2026 at 6:30 PM',
              AppIcons.dob_icon,
            isUnread: false,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem(String title, String description, String time, String icon, {bool isUnread = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEEEBFF),
              shape: BoxShape.circle,
            ),
            child:Image.asset(icon, scale: 4, color: AppColors.primary  )
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.outfit(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textBlack,
                        ),
                      ),
                    ),
                    if (isUnread)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: const Color(0xFF6B7280),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    color: const Color(0xFF9CA3AF),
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
