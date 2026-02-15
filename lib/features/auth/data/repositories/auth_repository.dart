import 'dart:io';
import 'package:flutter/foundation.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/api_service.dart';

class AuthRepository {
  final ApiService _apiService;

  AuthRepository({ApiService? apiService}) : _apiService = apiService ?? ApiService();

  Future<void> requestOtp(String email) async {
    try {
      final response = await _apiService.post(
        ApiConstants.requestOtp,
        {'email': email},
      );
      if (kDebugMode) {
        print('OTP Request Response: $response');
      }
    } catch (e) {
      throw Exception('Failed to request OTP: $e');
    }
  }

  Future<dynamic> verifyOtp(String email, String otp) async {
    try {
      final response = await _apiService.post(
        ApiConstants.verifyOtp,
        {'email': email, 'otp': otp},
      );
      if (kDebugMode) {
        print('OTP Verify Response: $response');
      }
      return response;
    } catch (e) {
      throw Exception('Failed to verify OTP: $e');
    }
  }

  Future<dynamic> updateProfile(Map<String, String> fields, {File? profileImage, String? token}) async {
    try {
      final response = await _apiService.multipart(
        'https://python.sicsglobal.com/drapp_api/api/doctors/profile/',
        fields,
        file: profileImage,
        fileKey: 'profileImage',
        token: token,
      );
      if (kDebugMode) {
        print('Profile Update Response: $response');
      }
      return response;
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  Future<dynamic> getProfile(String token) async {
    try {
      final response = await _apiService.get(
        'https://python.sicsglobal.com/drapp_api/api/doctors/profile/', 
        token: token,
      );
      if (kDebugMode) {
        print('Get Profile Response: $response');
      }
      return response;
    } catch (e) {
      throw Exception('Failed to get profile: $e');
    }
  }

  Future<dynamic> addConsultationTimings(Map<String, dynamic> timings, String token) async {
    try {
      final response = await _apiService.post(
        'https://python.sicsglobal.com/drapp_api/api/doctors/timings/', 
        timings,
        token: token,
      );
      if (kDebugMode) {
        print('Add Timings Response: $response');
      }
      return response;
    } catch (e) {
      throw Exception('Failed to add timings: $e');
    }
  }
}
