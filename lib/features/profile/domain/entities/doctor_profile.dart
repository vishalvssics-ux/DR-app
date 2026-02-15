class DoctorProfile {
  final String id;
  final String name;
  final String email;
  final String profileImage;
  final String specialization;
  final String hospitalName;
  final String clinicAddress;
  final String imaRegistrationNo;
  final double consultationFees;
  final Map<String, String> timings; // e.g., 'Monday': '09:00 - 17:00'

  DoctorProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.profileImage,
    required this.specialization,
    required this.hospitalName,
    required this.clinicAddress,
    required this.imaRegistrationNo,
    required this.consultationFees,
    required this.timings,
  });
}
