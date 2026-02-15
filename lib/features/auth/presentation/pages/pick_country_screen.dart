import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class PickCountryScreen extends StatefulWidget {
  const PickCountryScreen({Key? key}) : super(key: key);

  @override
  State<PickCountryScreen> createState() => _PickCountryScreenState();
}

class _PickCountryScreenState extends State<PickCountryScreen> {
  // Mock data
  final List<Map<String, dynamic>> countries = [
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': true},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
    {'name': 'India', 'flag': 'assets/images/ind.png', 'selected': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.only(left: 20),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade200),
            borderRadius: BorderRadius.circular(12)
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
              'Pick your country',
              style: GoogleFonts.outfit(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Choose the nation where you currently live or reside.',
              style: GoogleFonts.outfit(
                fontSize: 16,
                color: const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 30),
            
            // Search Bar
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search Here...',
                  hintStyle: GoogleFonts.outfit(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // List
            Expanded(
              child: ListView.separated(
                itemCount: countries.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final country = countries[index];
                  final isSelected = country['selected'] as bool;
                  
                  return InkWell(
                    onTap: () {
                       setState(() {
                         for(var c in countries) {
                            c['selected'] = false;
                         }
                         country['selected'] = true;
                       });
                       // Ideally, pop with result
                       // Navigator.pop(context, country);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: isSelected ? const Color(0xFFEEEBFF) : AppColors.white,
                        borderRadius: BorderRadius.circular(30),
                         border: Border.all(color: isSelected ? AppColors.white : Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 13,
                            backgroundImage: AssetImage(country['flag']),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            country['name'],
                            style: GoogleFonts.outfit(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: isSelected ? AppColors.primary : AppColors.textBlack,
                            ),
                          ),
                          const Spacer(),
                          if (isSelected)
                            const Icon(Icons.check_circle_outline, color: AppColors.primary)
                           else 
                             Container(
                               width: 24, height: 24,
                               decoration: BoxDecoration(
                                 shape: BoxShape.circle,
                                 border: Border.all(color: Colors.grey.shade300)
                               ),
                             )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
