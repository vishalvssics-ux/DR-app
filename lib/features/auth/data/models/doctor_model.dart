class DoctorModel {
  final String? id;
  final String? email;
  final bool? isProfileCompleted;
  final String? clinicAddress;
  final String? clinicName;
  final int? consultationFee; // API response shows 100 (int)
  final String? dob;
  final String? name;
  final String? phoneNumber;
  final String? profileImage;
  final String? specialization;
  final String? imaRegNo; // Added based on UI field, though not in example JSON, likely needed

  DoctorModel({
    this.id,
    this.email,
    this.isProfileCompleted,
    this.clinicAddress,
    this.clinicName,
    this.consultationFee,
    this.dob,
    this.name,
    this.phoneNumber,
    this.profileImage,
    this.specialization,
    this.imaRegNo,
  });

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['_id'],
      email: json['email'],
      isProfileCompleted: json['isProfileCompleted'],
      clinicAddress: json['clinicAddress'],
      clinicName: json['clinicName'],
      consultationFee: json['consultationFee'] is String 
          ? int.tryParse(json['consultationFee']) 
          : json['consultationFee'],
      dob: json['dob'],
      name: json['name'],
      phoneNumber: json['phoneNumber'],
      profileImage: json['profileImage'],
      specialization: json['specialization'],
      imaRegNo: json['imaRegNo'], // Assuming key matches
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'email': email,
      'isProfileCompleted': isProfileCompleted,
      'clinicAddress': clinicAddress,
      'clinicName': clinicName,
      'consultationFee': consultationFee,
      'dob': dob,
      'name': name,
      'phoneNumber': phoneNumber,
      'profileImage': profileImage,
      'specialization': specialization,
      'imaRegNo': imaRegNo,
    };
  }
}
