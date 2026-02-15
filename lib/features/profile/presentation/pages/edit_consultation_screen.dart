import 'package:flutter/material.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class EditConsultationScreen extends StatelessWidget {
  const EditConsultationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('Edit Consultation Timings', style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
        //centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
             // Break for Everyday
             Text('Break For Everydy', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
             const SizedBox(height: 10),
             Row(
               children: [
                 Expanded(child: _buildTimePicker(context, '00:00', 'From Time')),
                 const SizedBox(width: 16),
                 Expanded(child: _buildTimePicker(context, '00:00', 'To Time')),
               ],
             ),
             const Divider(height: 40),
             
             // Days
             _buildDaySection(context, 'Sunday'),
             _buildDaySection(context, 'Monday'),
             _buildDaySection(context, 'Tuesday'),
             _buildDaySection(context, 'Wednesday'),
             _buildDaySection(context, 'Thursday'),
             _buildDaySection(context, 'Friday'),
             _buildDaySection(context, 'Saturday'),
             
             const SizedBox(height: 30),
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
                     onPressed: () => Navigator.pop(context),
                   ),
                 ),
               ],
             )
          ],
        ),
      ),
    );
  }

  Widget _buildDaySection(BuildContext context, String day) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(day, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
        const SizedBox(height: 10),
        Row(
           children: [
             Expanded(child: _buildTimePicker(context, '00:00', 'From Time')),
             const SizedBox(width: 16),
             Expanded(child: _buildTimePicker(context, '00:00', 'To Time')),
           ],
         ),
         const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildTimePicker(BuildContext context, String time, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textBlack)),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(time, style: GoogleFonts.outfit(color: Colors.grey)),
              const Icon(Icons.access_time, color: AppColors.textGrey, size: 20),
            ],
          ),
        ),
      ],
    );
  }
}
