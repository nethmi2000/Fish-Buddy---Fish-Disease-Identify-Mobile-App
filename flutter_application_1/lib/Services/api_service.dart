// lib/api_service.dart (NEW Multipart METHOD)
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
// flutter_image_compress import is optional here, but recommended for large files
// import 'package:flutter_image_compress/flutter_image_compress.dart';

class ApiService {
  static const String _baseUrl = 'http://10.0.2.2:8000';
  // NOTE: Your FastAPI endpoint must be updated to accept a file via File() or UploadFile()
  // For now, let's assume the endpoint is still /predict_disease/
  static const String _predictEndpoint = '$_baseUrl/predict_disease/';

  Future<Map<String, String>> predictDisease(File imageFile) async {
    print('Starting prediction request (Multipart) to: $_predictEndpoint');

    try {
      // 1. Create a Multipart Request
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(_predictEndpoint),
      );

      // 2. Attach the image file
      request.files.add(
        await http.MultipartFile.fromPath(
          'file', // ⭐️ This key must match the File() or UploadFile() parameter name in your app.py
          imageFile.path,
        ),
      );

      // 3. Send the request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      // 4. Handle response
      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        print('API Success Response (Multipart): $jsonResponse');

        return {
          'fishName': jsonResponse['fishName'] ?? 'Unknown',
          'disease': jsonResponse['disease'] ?? 'Error',
          'medicine': jsonResponse['medicine'] ?? 'Check water quality.',
          'description':
              jsonResponse['description'] ?? 'Could not retrieve details.',
        };
      } else {
        print(
            'API Error Status: ${response.statusCode}. Body: ${response.body}');
        throw Exception(
            'Server failed with status ${response.statusCode}. Response: ${response.body}');
      }
    } catch (e) {
      print('Network Error: $e');
      throw Exception('Network error or server connection failed. Error: $e');
    }
  }
}
