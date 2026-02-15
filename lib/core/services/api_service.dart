import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';

class ApiService {
  
  // Helper to handle response
  dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return {};
      return jsonDecode(response.body);
    } else {
      throw Exception('Error: ${response.statusCode} ${response.body}');
    }
  }
  
  // GET Request
  Future<dynamic> get(String url, {String? token}) async {
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    
    try {
      final response = await http.get(Uri.parse(url), headers: headers);
      return _processResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  // POST Request
  Future<dynamic> post(String url, Map<String, dynamic> body, {String? token}) async {
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );
      return _processResponse(response);
    } catch (e) {
      rethrow;
    }
  }

  // Multipart Request (For Image Upload)
  Future<dynamic> multipart(
    String url, 
    Map<String, String> fields, 
    {String? token, File? file, String? fileKey}
  ) async {
    final request = http.MultipartRequest('POST', Uri.parse(url));
    
    // Headers
    if (token != null) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    // Fields
    request.fields.addAll(fields);

    // File
    if (file != null && fileKey != null) {
      request.files.add(
        await http.MultipartFile.fromPath(
          fileKey,
          file.path,
          contentType: MediaType('image', 'jpeg'), // Adjust based on file type if needed
        ),
      );
    }

    try {
      final streamResponse = await request.send();
      final response = await http.Response.fromStream(streamResponse);
      return _processResponse(response);
    } catch (e) {
      rethrow;
    }
  }
}
