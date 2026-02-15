import '../entities/doctor_profile.dart';

abstract class ProfileRepository {
  Future<DoctorProfile> getProfile();
  Future<void> updateProfile(DoctorProfile profile);
}
