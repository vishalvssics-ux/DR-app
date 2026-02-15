
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';

// import 'package:d_app/core/Images/images.dart';
// import '../../../../core/widgets/custom_button.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../home/presentation/pages/home_screen.dart';
// import '../../../../features/auth/presentation/providers/auth_provider.dart';

// class AddConsultationScreen extends StatefulWidget {
//   const AddConsultationScreen({Key? key}) : super(key: key);

//   @override
//   State<AddConsultationScreen> createState() => _AddConsultationScreenState();
// }

// class _AddConsultationScreenState extends State<AddConsultationScreen> {
//   // Data structure to hold schedule
//   // Using 24-hour format for API, but TimeOfDay for UI
//   final Map<String, Map<String, TimeOfDay?>> _schedule = {
//     'Sunday': {'from': const TimeOfDay(hour: 10, minute: 0), 'to': const TimeOfDay(hour: 14, minute: 0)},
//     'Monday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
//     'Tuesday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
//     'Wednesday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
//     'Thursday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
//     'Friday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
//     'Saturday': {'from': const TimeOfDay(hour: 10, minute: 0), 'to': const TimeOfDay(hour: 13, minute: 0)},
//     'Break': {'from': const TimeOfDay(hour: 13, minute: 0), 'to': const TimeOfDay(hour: 14, minute: 0)},
//   };

//   Future<void> _selectTime(String dayKey, String typeKey) async {
//     final TimeOfDay? picked = await showTimePicker(
//       context: context,
//       initialTime: _schedule[dayKey]![typeKey] ?? TimeOfDay.now(),
//       builder: (context, child) {
//         return Theme(
//           data: Theme.of(context).copyWith(
//             colorScheme: const ColorScheme.light(
//               primary: AppColors.primary,
//               onPrimary: Colors.white,
//               onSurface: AppColors.textBlack,
//             ),
//           ),
//           child: child!,
//         );
//       },
//     );

//     if (picked != null) {
//       setState(() {
//         _schedule[dayKey]![typeKey] = picked;
//       });
//     }
//   }

//   String _formatTimeForApi(TimeOfDay time) {
//     final hour = time.hour.toString().padLeft(2, '0');
//     final minute = time.minute.toString().padLeft(2, '0');
//     return '$hour:$minute';
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authProvider = Provider.of<AuthProvider>(context);

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           'Add Consultation Timings',
//           style: GoogleFonts.outfit(
//             fontSize: 18,
//             fontWeight: FontWeight.w600,
//             color: AppColors.textBlack,
//           ),
//         ),
//         centerTitle: true,
//         leading: Container(
//           margin: const EdgeInsets.only(left: 20, top: 8, bottom: 8),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade200),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: IconButton(
//             icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textBlack),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         leadingWidth: 70,
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: authProvider.isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildSectionHeader('Break Time (Everyday)'),
//                   const SizedBox(height: 12),
//                   _buildTimeCard('Break'),
                  
//                   const SizedBox(height: 24),
//                   const Divider(),
//                   const SizedBox(height: 24),

//                   _buildSectionHeader('Working Hours'),
//                   const SizedBox(height: 12),
//                   ...['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday']
//                       .map((day) => Column(
//                             children: [
//                               _buildDayRow(day),
//                               const SizedBox(height: 16),
//                             ],
//                           ))
//                       .toList(),

//                   const SizedBox(height: 30),

//                   CustomButton(
//                     height: 52,
//                     gradient: const LinearGradient(colors: [
//                       AppColors.secondary,
//                       AppColors.primary,
//                     ]),
//                     text: 'Submit Timings',
//                     onPressed: () async {
//                       // Construct API Body
//                       final Map<String, dynamic> apiBody = {};

//                       _schedule.forEach((key, value) {
//                         if (value['from'] != null && value['to'] != null) {
//                           final from = _formatTimeForApi(value['from']!);
//                           final to = _formatTimeForApi(value['to']!);
                          
//                           if (key == 'Break') {
//                             apiBody['breakTime'] = {'from': from, 'to': to};
//                           } else {
//                             apiBody[key.toLowerCase()] = {'from': from, 'to': to};
//                           }
//                         }
//                       });

//                       try {
//                         await authProvider.addConsultationTimings(apiBody);
                        
//                         if (context.mounted) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(content: Text('Timings added successfully!')),
//                           );
//                           Navigator.pushAndRemoveUntil(
//                             context,
//                             MaterialPageRoute(builder: (context) => const HomeScreen()),
//                             (route) => false,
//                           );
//                         }
//                       } catch (e) {
//                         if (context.mounted) {
//                            String errorMsg = e.toString().replaceAll("Exception:", "");
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text('Error: $errorMsg')),
//                           );
//                         }
//                       }
//                     },
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//     );
//   }

//   Widget _buildSectionHeader(String title) {
//     return Text(
//       title,
//       style: GoogleFonts.outfit(
//         fontSize: 16,
//         fontWeight: FontWeight.w700,
//         color: AppColors.textBlack,
//       ),
//     );
//   }

//   Widget _buildTimeCard(String key) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.02),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           Expanded(child: _buildTimePickerField("From", key, 'from')),
//           const SizedBox(width: 16),
//           Expanded(child: _buildTimePickerField("To", key, 'to')),
//         ],
//       ),
//     );
//   }

//   Widget _buildDayRow(String day) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Padding(
//           padding: const EdgeInsets.only(left: 4, bottom: 8),
//           child: Text(
//             day,
//             style: GoogleFonts.outfit(
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//               color: const Color(0xFF6B7280),
//             ),
//           ),
//         ),
//         _buildTimeCard(day),
//       ],
//     );
//   }

//   Widget _buildTimePickerField(String label, String dayKey, String typeKey) {
//     final time = _schedule[dayKey]?[typeKey];
//     return InkWell(
//       onTap: () => _selectTime(dayKey, typeKey),
//       borderRadius: BorderRadius.circular(8),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
//         decoration: BoxDecoration(
//           color: const Color(0xFFF9FAFB),
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(color: Colors.grey.shade200),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label,
//                   style: GoogleFonts.outfit(
//                     fontSize: 10,
//                     color: const Color(0xFF9CA3AF),
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   time?.format(context) ?? '--:--',
//                   style: GoogleFonts.outfit(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: AppColors.textBlack,
//                   ),
//                 ),
//               ],
//             ),
//             Icon(Icons.access_time_rounded, size: 18, color: AppColors.primary),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:d_app/core/Images/images.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../home/presentation/pages/home_screen.dart';
import '../../../../features/auth/presentation/providers/auth_provider.dart';

class AddConsultationScreen extends StatefulWidget {
  const AddConsultationScreen({Key? key}) : super(key: key);

  @override
  State<AddConsultationScreen> createState() => _AddConsultationScreenState();
}

class _AddConsultationScreenState extends State<AddConsultationScreen> {
  // Data structure to hold schedule
  // Using 24-hour format for API, but TimeOfDay for UI
  final Map<String, Map<String, TimeOfDay?>> _schedule = {
    'Sunday': {'from': const TimeOfDay(hour: 10, minute: 0), 'to': const TimeOfDay(hour: 14, minute: 0)},
    'Monday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
    'Tuesday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
    'Wednesday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
    'Thursday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
    'Friday': {'from': const TimeOfDay(hour: 9, minute: 0), 'to': const TimeOfDay(hour: 17, minute: 0)},
    'Saturday': {'from': const TimeOfDay(hour: 10, minute: 0), 'to': const TimeOfDay(hour: 13, minute: 0)},
    'Break': {'from': const TimeOfDay(hour: 13, minute: 0), 'to': const TimeOfDay(hour: 14, minute: 0)},
  };

  Future<void> _selectTime(String dayKey, String typeKey) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _schedule[dayKey]![typeKey] ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textBlack,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _schedule[dayKey]![typeKey] = picked;
      });
    }
  }

  String _formatTimeForApi(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Add Consultation Timings',
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppColors.textBlack,
          ),
        ),
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.only(left: 20, top: 8, bottom: 8),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textBlack),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        leadingWidth: 70,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: authProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Break Time (Everyday)'),
                  const SizedBox(height: 12),
                  _buildTimeCard('Break'),
                  
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 24),

                  _buildSectionHeader('Working Hours'),
                  const SizedBox(height: 12),
                  ...['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday']
                      .map((day) => Column(
                            children: [
                              _buildDayRow(day),
                              const SizedBox(height: 16),
                            ],
                          ))
                      .toList(),

                  const SizedBox(height: 30),

                  CustomButton(
                    height: 52,
                    gradient: const LinearGradient(colors: [
                      AppColors.secondary,
                      AppColors.primary,
                    ]),
                    text: 'Submit Timings',
                    onPressed: () async {
                      // Construct API Body
                      final Map<String, dynamic> apiBody = {};

                      _schedule.forEach((key, value) {
                        if (value['from'] != null && value['to'] != null) {
                          final from = _formatTimeForApi(value['from']!);
                          final to = _formatTimeForApi(value['to']!);
                          
                          if (key == 'Break') {
                            apiBody['breakTime'] = {'from': from, 'to': to};
                          } else {
                            apiBody[key.toLowerCase()] = {'from': from, 'to': to};
                          }
                        }
                      });

                      try {
                        await authProvider.addConsultationTimings(apiBody);
                        
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Timings added successfully!')),
                          );
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(builder: (context) => const HomeScreen()),
                            (route) => false,
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                           String errorMsg = e.toString().replaceAll("Exception:", "");
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $errorMsg')),
                          );
                        }
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textBlack,
      ),
    );
  }

  Widget _buildTimeCard(String key) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(child: _buildTimePickerField("From", key, 'from')),
          const SizedBox(width: 16),
          Expanded(child: _buildTimePickerField("To", key, 'to')),
        ],
      ),
    );
  }

  Widget _buildDayRow(String day) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            day,
            style: GoogleFonts.outfit(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6B7280),
            ),
          ),
        ),
        _buildTimeCard(day),
      ],
    );
  }

  Widget _buildTimePickerField(String label, String dayKey, String typeKey) {
    final time = _schedule[dayKey]?[typeKey];
    return InkWell(
      onTap: () => _selectTime(dayKey, typeKey),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFF9FAFB),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.outfit(
                    fontSize: 10,
                    color: const Color(0xFF9CA3AF),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time?.format(context) ?? '--:--',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textBlack,
                  ),
                ),
              ],
            ),
            Icon(Icons.access_time_rounded, size: 18, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}