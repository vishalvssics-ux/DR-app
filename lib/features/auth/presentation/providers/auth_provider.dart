import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:io';
import '../../data/repositories/auth_repository.dart';
import '../../data/models/doctor_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthProvider extends ChangeNotifier {
  final AuthRepository _repository;
  
  bool _isLoading = false;
  String? _error;
  String? _token;
  String? _email;
  bool _isProfileCompleted = false;
  DoctorModel? _doctor;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get token => _token;
  String? get email => _email;
  bool get isProfileCompleted => _isProfileCompleted;
  DoctorModel? get doctor => _doctor;

  AuthProvider({AuthRepository? repository}) : _repository = repository ?? AuthRepository();

  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
final String baseUrl = "https://python.sicsglobal.com/drapp_api/api/";
  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  Future<void> requestOtp(String email) async {
    setLoading(true);
    setError(null);
    try {
      await _repository.requestOtp(email);
      _email = email; // Store email for verification step
    } catch (e) {
      setError(e.toString());
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> verifyOtp(String otp) async {
    if (_email == null) {
      setError('Email not found. Please request OTP first.');
      return;
    }

    setLoading(true);
    setError(null);
    try {
      final response = await _repository.verifyOtp(_email!, otp);
      
      // Parse response
      if (response is Map) {
        if (response.containsKey('token')) {
          _token = response['token'];
          // Save token
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('auth_token', _token!);
          if (_email != null) {
            await prefs.setString('auth_email', _email!);
          }
        }
        
        if (response.containsKey('doctor')) {
          _doctor = DoctorModel.fromJson(response['doctor']);
          _isProfileCompleted = _doctor?.isProfileCompleted ?? false;
        } else if (response.containsKey('isProfileCompleted')) {
          _isProfileCompleted = response['isProfileCompleted'] ?? false;
        }
      }
    } catch (e) {
      setError(e.toString());
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> updateProfile(Map<String, String> fields, {File? profileImage}) async {
    setLoading(true);
    setError(null);
    try {
      // Ensure we have a token
      String? token = _token;
      if (token == null) {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('auth_token');
        _email ??= prefs.getString('auth_email');
      }

      if (token == null) {
        throw Exception('Authentication token not found');
      }

      final response = await _repository.updateProfile(fields, profileImage: profileImage, token: token);

      if (response is Map && response.containsKey('doctor')) {
         _doctor = DoctorModel.fromJson(response['doctor']);
         _isProfileCompleted = _doctor?.isProfileCompleted ?? true;
      }
      
    } catch (e) {
      setError(e.toString());
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  Future<void> getProfile() async {
    // setLoading(true); // Maybe don't block UI with loading, or handle gracefully
    try {
       String? token = _token;
      if (token == null) {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('auth_token');
      }

      if (token == null) {
        return; // Or throw
      }
      
      final response = await _repository.getProfile(token);
      
      if (response is Map && response.containsKey('doctor')) {
         _doctor = DoctorModel.fromJson(response['doctor']);
         _isProfileCompleted = _doctor?.isProfileCompleted ?? true;
         notifyListeners();
      }
    } catch (e) {
      print('Error getting profile: $e');
      // setError(e.toString());
    }
  }

  Future<void> addConsultationTimings(Map<String, dynamic> timings) async {
    setLoading(true);
    setError(null);
    try {
      // Ensure we have a token
      String? token = _token;
      if (token == null) {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('auth_token');
      }

      if (token == null) {
        throw Exception('Authentication token not found');
      }

      await _repository.addConsultationTimings(timings, token);
      
    } catch (e) {
      setError(e.toString());
      rethrow;
    } finally {
      setLoading(false);
    }
  }
}
