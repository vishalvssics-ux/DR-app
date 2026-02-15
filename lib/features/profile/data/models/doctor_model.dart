class DoctorModel {
  String? id;
  String? name;
  String? email;
  String? phoneNumber;
  String? specialization;
  String? dob;
  String? clinicName;
  String? clinicAddress;
  String? imaRegNo;
  String? consultationFee;
  String? profileImage;
  Map<String, dynamic>? timings;

  DoctorModel({
    this.id,
    this.name,
    this.email,
    this.phoneNumber,
    this.specialization,
    this.dob,
    this.clinicName,
    this.clinicAddress,
    this.imaRegNo,
    this.consultationFee,
    this.profileImage,
    this.timings,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id']?.toString() ?? json['_id']?.toString(), // Handle common ID fields
      name: json['name'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      specialization: json['specialization'],
      dob: json['dob'],
      clinicName: json['clinicName'],
      clinicAddress: json['clinicAddress'],
      imaRegNo: json['imaRegNo'],
      consultationFee: json['consultationFee']?.toString(), // Ensure string
      profileImage: json['profileImage'],
      timings: json['timings'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'phoneNumber': phoneNumber,
      'specialization': specialization,
      'dob': dob,
      'clinicName': clinicName,
      'clinicAddress': clinicAddress,
      'imaRegNo': imaRegNo,
      'consultationFee': consultationFee,
      'profileImage': profileImage,
      'timings': timings,
    };
  }
}
