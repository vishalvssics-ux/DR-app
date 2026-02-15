import 'package:d_app/core/Images/images.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentCard extends StatelessWidget {
  final String name;
  final String phone;
  final String date;
  final String email;
  final String time;
  final String age;
  final String symptoms;
  final VoidCallback? onCallPressed;

  const AppointmentCard({
    Key? key,
    required this.name,
    required this.phone,
    required this.date,
    required this.email,
    required this.time,
    required this.age,
    required this.symptoms,
    this.onCallPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                 width: 48, height: 48,
                 decoration: const BoxDecoration(
                   color: Color(0xFFEEEBFF),
                   shape: BoxShape.circle,
                 ),
                 child:Image.asset(AppIcons.profile_icon,scale: 5,)
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textBlack,
                      ),
                    ),
                    const SizedBox(height: 4),
                     Text(
                      phone,
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        color: const Color(0xFF6B7280),
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: onCallPressed,
                child: Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2E9), // Light green
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Image.asset(AppIcons.call_icon,scale: 5,)
                ),
              )
            ],
          ),
          const SizedBox(height: 16),
          
          // Details Grid
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildIconText(Icons.calendar_today_outlined, date)),
              const SizedBox(width: 8),
              Expanded(child: _buildIconText(Icons.email_outlined, email)),
            ],
          ),
          const SizedBox(height: 8),
           Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _buildIconText(Icons.access_time, time)),
              const SizedBox(width: 8),
              Expanded(child: _buildIconText(Icons.cake_outlined, age)),
            ],
          ),
          
           const SizedBox(height: 12),
           Container(width: double.infinity, height: 1, color: Colors.grey.shade200),
           const SizedBox(height: 12),
           
           Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Text(
                 'Symptoms:',
                 style: GoogleFonts.outfit(
                   fontSize: 12,
                   color: const Color(0xFF6B7280),
                   fontWeight: FontWeight.w600,
                 ),
               ),
               const SizedBox(height: 4),
               Text(
                 symptoms,
                 style: GoogleFonts.outfit(
                   fontSize: 14,
                   color: AppColors.textBlack,
                   fontWeight: FontWeight.w500
                 ),
               ),
             ],
           )
        ],
      ),
    );
  }

  Widget _buildIconText(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color(0xFF6B7280)),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.outfit(
              fontSize: 13,
              color: const Color(0xFF6B7280),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
