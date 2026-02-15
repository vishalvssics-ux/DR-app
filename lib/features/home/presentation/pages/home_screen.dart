// import 'package:d_app/core/Images/images.dart';
// import 'package:flutter/material.dart';
// import '../../../../core/theme/app_colors.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../../../../features/appointments/presentation/widgets/appointment_card.dart';
// import '../../../../features/appointments/presentation/pages/appointments_screen.dart';
// import '../../../../features/profile/presentation/pages/profile_screen.dart';
// import '../../../../features/notifications/presentation/pages/notifications_screen.dart';
// import '../widgets/stats_card.dart';

// class HomeScreen extends StatelessWidget {
//   const HomeScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Header
//               Row(
//                 children: [
//                    GestureDetector(
//                      onTap: () {
//                          Navigator.push(
//                           context,
//                           MaterialPageRoute(builder: (context) => const ProfileScreen()),
//                         );
//                      },
//                      child: const CircleAvatar(
//                       radius: 24,
//                       backgroundImage: NetworkImage('https://i.pravatar.cc/300'), // Placeholder
//                   ),
//                    ),
//                   const SizedBox(width: 12),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       RichText(
//                         text: TextSpan(
//                           text: 'Hii, ',
//                           style: GoogleFonts.outfit(fontSize: 18, color: AppColors.secondary, fontWeight: FontWeight.w600),
//                           children: [
//                             TextSpan(
//                               text: 'Abisha A',
//                               style: GoogleFonts.outfit(color: AppColors.secondary, fontWeight: FontWeight.w600),
//                             )
//                           ]
//                         ),
//                       ),
//                       Text(
//                         'Monday, 10 July 2025',
//                          style: GoogleFonts.outfit(fontSize: 12, color: const Color(0xFF6B7280)),
//                       )
//                     ],
//                   ),
//                    const Spacer(),
//                    GestureDetector(
//                     onTap: () {
                      
//                     },
//                     child: Image.asset(AppIcons.search_icon,scale: 4,)),
//                     SizedBox(width: 15),
//                     GestureDetector(
//                       onTap: (){
//                         Navigator.push(context, MaterialPageRoute(builder: (c) => const NotificationsScreen()));
//                       },
//                       child: Image.asset(AppIcons.notification_icon, scale: 5)),
//                   //  IconButton(
//                   //    icon: const Icon(Icons.notifications_none, size: 24), 
//                   //    onPressed: (){
//                   //      Navigator.push(context, MaterialPageRoute(builder: (c) => const NotificationsScreen()));
//                   //    }
//                   //  ),
//                 ],
//               ),
//               const SizedBox(height: 24),
              
//               // Stats Grid
//               Row(
//                 children: [
//                   Expanded(
//                     child: StatsCard(
//                       value: '100',
//                       label: 'Total Appointments',
//                       backgroundColor: const Color(0xFFEEEBFF),
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: StatsCard(
//                       value: '39',
//                       label: 'This Week',
//                       backgroundColor: const Color(0xFFEEEBFF),
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   Expanded(
//                     child: StatsCard(
//                       value: '12',
//                       label: 'Today’s Appointment',
//                       backgroundColor: const Color(0xFFEEEBFF),
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: StatsCard(
//                       value: '12',
//                       label: 'Completed',
//                        backgroundColor: const Color(0xFFEEEBFF),
//                     ),
//                   ),
//                 ],
//               ),
//                const SizedBox(height: 30),
               
//                // Recent Appointments Header
//                Row(
//                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                  children: [
//                    Text(
//                      'Appointments',
//                      style: GoogleFonts.outfit(
//                        fontSize: 18,
//                        fontWeight: FontWeight.w600,
//                        color: const Color(0xFF4B5563),
//                      ),
//                    ),
//                    TextButton(
//                      onPressed: () {
//                        Navigator.push(
//                          context,
//                          MaterialPageRoute(builder: (context) => const AppointmentsScreen()),
//                        );
//                      },
//                      child: Text(
//                        'View All',
//                        style: GoogleFonts.outfit(
//                          fontSize: 14,
//                          fontWeight: FontWeight.w600,
//                          color: AppColors.secondary,
//                          decoration: TextDecoration.underline,
//                        ),
//                      ),
//                    )
//                  ],
//                ),
//                const SizedBox(height: 12),
               
//                // Recent List
//                ListView.separated(
//                  shrinkWrap: true,
//                  physics: const NeverScrollableScrollPhysics(),
//                  itemCount: 3,
//                  separatorBuilder: (c, i) => const SizedBox(height: 16),
//                  itemBuilder: (context, index) {
//                    return const AppointmentCard(
//                      name: 'Rahul R',
//                      phone: '+91 9876543210',
//                      date: 'February 4, 2026',
//                      email: 'rahulr1@gmail.com',
//                      time: '10:00 AM - 10:15 AM',
//                      age: '30 years old',
//                      symptoms: 'Persistent cough and fatigue',
//                    );
//                  },
//                ),
//                const SizedBox(height: 20),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:d_app/core/Images/images.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../features/appointments/presentation/widgets/appointment_card.dart';
import '../../../../features/appointments/presentation/pages/appointments_screen.dart';
import '../../../../features/profile/presentation/pages/profile_screen.dart';
import '../../../../features/notifications/presentation/pages/notifications_screen.dart';
import '../widgets/stats_card.dart';

// 1. Change to StatefulWidget to handle the toggle state
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // 2. Add state variable and controller
  bool _isSearchActive = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 3. Conditionally render the Header or the Search Bar
              _isSearchActive ? _buildSearchBar() : _buildHeader(),
              
              const SizedBox(height: 24),

              // Stats Grid
              Row(
                children: [
                  Expanded(
                    child: StatsCard(
                      value: '100',
                      label: 'Total Appointments',
                      backgroundColor: const Color(0xFFEEEBFF),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatsCard(
                      value: '39',
                      label: 'This Week',
                      backgroundColor: const Color(0xFFEEEBFF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: StatsCard(
                      value: '12',
                      label: 'Today’s Appointment',
                      backgroundColor: const Color(0xFFEEEBFF),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: StatsCard(
                      value: '12',
                      label: 'Completed',
                      backgroundColor: const Color(0xFFEEEBFF),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Recent Appointments Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Appointments',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF4B5563),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const AppointmentsScreen()),
                      );
                    },
                    child: Text(
                      'View All',
                      style: GoogleFonts.outfit(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.secondary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 12),

              // Recent List
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                separatorBuilder: (c, i) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return const AppointmentCard(
                    name: 'Rahul R',
                    phone: '+91 9876543210',
                    date: 'February 4, 2026',
                    email: 'rahulr1@gmail.com',
                    time: '10:00 AM - 10:15 AM',
                    age: '30 years old',
                    symptoms: 'Persistent cough and fatigue',
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 4. Widget for the Normal Header (Profile, Text, Icons)
  Widget _buildHeader() {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
          child: const CircleAvatar(
            radius: 24,
            backgroundImage: NetworkImage('https://i.pravatar.cc/300'),
          ),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                  text: 'Hii, ',
                  style: GoogleFonts.outfit(
                      fontSize: 18,
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w600),
                  children: [
                    TextSpan(
                      text: 'Abisha A',
                      style: GoogleFonts.outfit(
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w600),
                    )
                  ]),
            ),
            Text(
              'Monday, 10 July 2025',
              style: GoogleFonts.outfit(
                  fontSize: 12, color: const Color(0xFF6B7280)),
            )
          ],
        ),
        const Spacer(),
        GestureDetector(
            onTap: () {
              // Trigger the search field
              setState(() {
                _isSearchActive = true;
              });
            },
            child: Image.asset(
              AppIcons.search_icon,
              scale: 4,
            )),
        const SizedBox(width: 15),
        GestureDetector(
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const NotificationsScreen()));
            },
            child: Image.asset(AppIcons.notification_icon, scale: 5)),
      ],
    );
  }

  // 5. Widget for the Search Bar
  Widget _buildSearchBar() {
    return SizedBox(
      height: 50, // Match height of avatar roughly
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              autofocus: true, // Automatically open keyboard
              style: GoogleFonts.outfit(color: Colors.black87),
              decoration: InputDecoration(
                hintText: 'Search patients, appointments...',
                hintStyle: GoogleFonts.outfit(color: Colors.grey,fontSize: 13.5),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                fillColor: const Color(0xFFF3F4F6),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                // Implement search logic here
              },
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              // Close the search field
              setState(() {
                _isSearchActive = false;
                _searchController.clear();
              });
            },
            child: Text(
              'Cancel',
              style: GoogleFonts.outfit(
                color: AppColors.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}