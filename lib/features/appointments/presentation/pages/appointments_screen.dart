// import 'package:d_app/core/Images/images.dart';
// import 'package:flutter/material.dart';
// import '../../../../core/theme/app_colors.dart';
// import '../../../../features/appointments/presentation/widgets/appointment_card.dart';
// import 'package:google_fonts/google_fonts.dart';

// class AppointmentsScreen extends StatelessWidget {
//   const AppointmentsScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Container(
//           margin: const EdgeInsets.only(left: 20),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade200),
//             borderRadius: BorderRadius.circular(12)
//           ),
//           child: IconButton(
//             icon: const Icon(Icons.arrow_back_ios_new, size: 18),
//             onPressed: () => Navigator.pop(context),
//           ),
//         ),
//         leadingWidth: 70,
//         title:  Text('Appointments',style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textBlack)),
//       //  centerTitle: true,
//         elevation: 0,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//              // Search
//              Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30),
//                 border: Border.all(color: Colors.grey.shade300),
//               ),
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: 'Search Here...',
//                   hintStyle: GoogleFonts.outfit(color: Colors.grey,fontSize: 13.5),
//                   suffixIcon: Image.asset(AppIcons.search_icon,scale: 4,),
//                   border: InputBorder.none,
//                   contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
            
//             // Filter / Date Header
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Jan, 2026',
//                   style: GoogleFonts.outfit(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w400,
//                     color: AppColors.textBlack,
//                   ),
//                 ),
//                 const Icon(Icons.filter_list),
//               ],
//             ),
//              const SizedBox(height: 16),
             
//              // List
//              ListView.separated(
//                  shrinkWrap: true,
//                  physics: const NeverScrollableScrollPhysics(),
//                  itemCount: 5,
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
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Assuming these exist in your project structure
import 'package:d_app/core/Images/images.dart'; 
import '../../../../core/theme/app_colors.dart';
import '../../../../features/appointments/presentation/widgets/appointment_card.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({Key? key}) : super(key: key);

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  // State variables
  String selectedMonth = "Jan";
  String selectedYear = "2026";
  bool isFilterVisible = false; // Controls the visibility of the filter panel

  // Temporary variables to hold selections before "Submit" is pressed
  late String tempMonth;
  late String tempYear;

  final List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  final List<String> years = ['2024', '2025', '2026', '2027', '2028'];

  @override
  void initState() {
    super.initState();
    tempMonth = selectedMonth;
    tempYear = selectedYear;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.only(left: 20),
          decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12)),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        leadingWidth: 70,
        title: Text('Appointments',
            style: GoogleFonts.outfit(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppColors.textBlack)),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 1. Search Bar
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Here...',
                  hintStyle: GoogleFonts.outfit(color: Colors.grey, fontSize: 13.5),
                  suffixIcon: Image.asset(AppIcons.search_icon, scale: 4), 
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
              ),
            ),
            const SizedBox(height:15),

            // 2. Filter Header (Static)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '$selectedMonth, $selectedYear',
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textBlack,
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      isFilterVisible = !isFilterVisible; // Toggle the panel
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(
                      isFilterVisible ? Icons.filter_list_off : Icons.filter_list, 
                      color: AppColors.textBlack
                    ),
                  ),
                ),
              ],
            ),

            // 3. Expandable Filter Panel (The "Inline BottomSheet")
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: isFilterVisible 
                ? _buildFilterPanel() 
                : const SizedBox(height: 10),
            ),

         //   const SizedBox(height: 10),

            // 4. Appointments List
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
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
          ],
        ),
      ),
    );
  }

  // Widget for the Filter Header Panel
  Widget _buildFilterPanel() {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Year Dropdown
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Year', style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13,fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: tempYear,
                          isExpanded: true,
                          items: years.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                          onChanged: (val) => setState(() => tempYear = val!),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              // Month Dropdown
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Month', style: GoogleFonts.outfit(color: Colors.grey, fontSize: 13,fontWeight: FontWeight.w500)),
                    const SizedBox(height: 5),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: tempMonth,
                          isExpanded: true,
                          items: months.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                          onChanged: (val) => setState(() => tempMonth = val!),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              // Clear Button
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      tempMonth = "Jan";
                      tempYear = "2026";
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text('Clear', style: GoogleFonts.outfit(color: Colors.grey)),
                ),
              ),
              const SizedBox(width: 12),
              // Submit Button
           Expanded(
  child: Container(
    // 1. Apply the decoration to the Container
    decoration: BoxDecoration(
      gradient:  LinearGradient(
        colors: [
         AppColors.secondary,
         AppColors.primary
        ],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      borderRadius: BorderRadius.circular(8),
    ),
    child: ElevatedButton(
      onPressed: () {
        setState(() {
          selectedMonth = tempMonth;
          selectedYear = tempYear;
          isFilterVisible = false;
        });
      },
      style: ElevatedButton.styleFrom(
        // 2. Make the button background transparent to show the container's gradient
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(vertical: 14), // Matches your previous height
      ),
      child: Text(
        'Submit',
        style: GoogleFonts.outfit(
          color: Colors.white, 
          fontWeight: FontWeight.w500
        ),
      ),
    ),
  ),
),
            ],
          )
        ],
      ),
    );
  }
}