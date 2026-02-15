
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

// --- Imports specific to your project structure ---
// Adjust these imports if your folder structure is different
import 'package:d_app/core/Images/images.dart'; 
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../features/auth/presentation/providers/auth_provider.dart';
import 'add_consultation_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({Key? key}) : super(key: key);

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _specializationController = TextEditingController();
  final TextEditingController _hospitalController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _imaController = TextEditingController();
  final TextEditingController _feesController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  File? _profileImage;
  final ImagePicker _picker = ImagePicker();

  // Helper: Pick Image
  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _profileImage = File(image.path);
      });
    }
  }

  // Helper: Select Date
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(1990),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        // Formats to YYYY-MM-DD (e.g., 1990-06-11)
        _dobController.text = "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _specializationController.dispose();
    _hospitalController.dispose();
    _addressController.dispose();
    _imaController.dispose();
    _feesController.dispose();
    _dobController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Access Provider
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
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
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create a new account',
              style: GoogleFonts.outfit(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please fill the information correctly to create your new account.',
              style: GoogleFonts.outfit(
                fontSize: 14,
                color: const Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 30),

            // --- Profile Image Section ---
            Center(
              child: Stack(
                children: [
                  GestureDetector(
                    onTap: _pickImage,
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: const Color(0xFFF0F0F0),
                      backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                      child: _profileImage == null
                          ? const Icon(Icons.person, size: 50, color: Colors.white)
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.camera_alt, color: Colors.white, size: 20),
                      ),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                _profileImage == null ? '+ Add Image' : 'Change Image',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF6B7280),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // --- Input Fields ---
            
            // 1. Name
            CustomTextField(
              controller: _nameController,
              hintText: 'Name',
              prefixIcon: AppIcons.name_icon, // Ensure this exists in your Assets
            ),
            const SizedBox(height: 16),

            // 2. Specialization
            CustomTextField(
              controller: _specializationController,
              hintText: 'Specialization',
              prefixIcon: AppIcons.specialization_icon,
            ),
            const SizedBox(height: 16),

            // 3. Phone Number
            CustomTextField(
              controller: _phoneController,
              hintText: 'Phone Number',
              prefixIcon: AppIcons.phone_icon,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            // 4. DOB
            CustomTextField(
              controller: _dobController,
              hintText: 'Date of Birth (YYYY-MM-DD)',
              prefixIcon: AppIcons.dob_icon,
              readOnly: true,
              onTap: () => _selectDate(context),
            ),
            const SizedBox(height: 16),

            // 5. Clinic Name
            CustomTextField(
              controller: _hospitalController,
              hintText: 'Hospital / Clinic name',
              prefixIcon: AppIcons.hospital_icon,
            ),
            const SizedBox(height: 16),

            // 6. Address
            CustomTextField(
              controller: _addressController,
              hintText: 'Clinic address',
              prefixIcon: AppIcons.location_icon,
            ),
            const SizedBox(height: 16),

            // 7. IMA Reg No
            CustomTextField(
              controller: _imaController,
              hintText: 'IMA Registration No',
              prefixIcon: AppIcons.ima_icon,
            ),
            const SizedBox(height: 16),

            // 8. Consultation Fee
            CustomTextField(
              controller: _feesController,
              hintText: 'Consultation Fees',
              prefixIcon: AppIcons.rupee_icon,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 40),

            // --- Submit Button ---
            CustomButton(
              height: 52,
              gradient: const LinearGradient(colors: [
                AppColors.secondary,
                AppColors.primary,
              ]),
              text: authProvider.isLoading ? 'Submitting...' : 'Submit',
              onPressed: authProvider.isLoading
                  ? () {}
                  : () async {
                      // 1. Validation
                      if (_nameController.text.isEmpty ||
                          _specializationController.text.isEmpty ||
                          _phoneController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                            content: Text('Please fill all required fields.')));
                        return;
                      }

                      // 2. Prepare Data Map (Keys match Postman EXACTLY)
                      final fields = {
                        'name': _nameController.text,
                        'specialization': _specializationController.text,
                        'phoneNumber': _phoneController.text,
                        'dob': _dobController.text,
                        'clinicName': _hospitalController.text,
                        'clinicAddress': _addressController.text,
                        'imaRegNo': _imaController.text,
                        'consultationFee': _feesController.text,
                      };

                      // 3. Call Provider
                      try {
                        await authProvider.updateProfile(fields, profileImage: _profileImage);
                        
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text("Profile Created Successfully!")),
                          );
                          
                          // Navigate to Next Screen
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const AddConsultationScreen()),
                          );
                        }
                      } catch (e) {
                        if (context.mounted) {
                          // Clean error message
                          String errorMsg = e.toString().replaceAll("Exception:", "");
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Error: $errorMsg')));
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
}