// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';

// class ImageUploadScreen extends StatefulWidget {
//   const ImageUploadScreen({super.key});

//   @override
//   _ImageUploadScreenState createState() => _ImageUploadScreenState();
// }

// class _ImageUploadScreenState extends State<ImageUploadScreen> {
//   File? _image;

//   Future<void> _openGallery() async {
//     print("Open Gallery button pressed");
//     final ImagePicker picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.gallery);

//     if (pickedFile != null) {
//       setState(() {
//         _image = File(pickedFile.path);
//       });
//     } else {
//       print("No image selected");
//     }
//   }

//   Future<void> _startCamera() async {
//     final ImagePicker picker = ImagePicker();
//     final pickedFile = await picker.pickImage(source: ImageSource.camera);

//     if (pickedFile != null) {
//       setState(() {
//         _image =
//             File(pickedFile.path); // Update the state with the captured image
//       });
//     }
//   }

//   void _detect() {
//     // Implement detection logic here
//     print("Detect button pressed");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("🐬Buddy Image Upload🦑"),
//         backgroundColor:
//             const Color.fromARGB(52, 76, 175, 79), // Set AppBar color here
//       ),
//       body: Stack(
//         children: [
//           // Background Image
//           Center(
//             child: Container(
//               width: 600, // Adjust width of the background image
//               height: 400, // Adjust height of the background image
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage(
//                       'assets/images/I1.png'), // Background image path
//                   fit: BoxFit.contain, // Adjust to fit within the container
//                 ),
//               ),
//             ),
//           ),
//           // Main content with buttons and image display
//           Column(
//             children: [
//               const SizedBox(height: 50), // Space from top of the screen
//               _buildGradientButton("Open Gallery", _openGallery),
//               const SizedBox(height: 10),
//               _buildGradientButton("Start Camera", _startCamera),
//               Expanded(
//                 child: Center(
//                   child: _image == null
//                       ? const Text(
//                           "TO DETECT DISEASE.",
//                           style: TextStyle(
//                               color: Color.fromARGB(24, 1, 89, 99),
//                               fontSize: 20),
//                         )
//                       : Image.file(
//                           _image!,
//                           height: 600, // Adjustable height for displayed image
//                           width: 400, // Adjustable width for displayed image
//                           fit: BoxFit.cover,
//                         ),
//                 ),
//               ),
//             ],
//           ),
//           // DETECT button near the bottom
//           Positioned(
//             bottom: 60, // Position the button slightly above the bottom
//             left: 0,
//             right: 0,
//             child: Center(
//               child: _buildGradientButton("DETECT", _detect),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   ElevatedButton _buildGradientButton(String text, VoidCallback onPressed) {
//     return ElevatedButton(
//       onPressed: onPressed,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.transparent,
//         shadowColor: Colors.transparent,
//       ),
//       child: Ink(
//         decoration: BoxDecoration(
//           gradient: const LinearGradient(
//             colors: [Colors.purple, Colors.green], // Combine purple and green
//           ),
//           borderRadius: BorderRadius.circular(30),
//         ),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//           child: Text(
//             text,
//             style: const TextStyle(color: Colors.white), // Button text color
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter_application_1/Services/api_service.dart';

import 'detect_fish_disease_details.dart'; // <-- IMPORTANT: import your details page

class ImageUploadScreen extends StatefulWidget {
  const ImageUploadScreen({super.key});

  @override
  _ImageUploadScreenState createState() => _ImageUploadScreenState();
}

class _ImageUploadScreenState extends State<ImageUploadScreen> {
  File? _image;

  Future<void> _openGallery() async {
    print("Open Gallery button pressed");
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    } else {
      print("No image selected");
    }
  }

  Future<void> _startCamera() async {
    final ImagePicker picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  // ⭐ DETECT BUTTON → Navigation to details page
// ⭐ DETECT BUTTON → UPDATED TO CALL BACKEND API
  void _detect() async {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an image first.')),
      );
      return;
    }

    // Show a loading message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Detecting disease... please wait.')),
    );

    try {
      // 1. Call the API Service
      Map<String, String> result = await ApiService().predictDisease(_image!);

      // 2. Hide loading and navigate with real data
      // Hide previous snackbar before showing the next page
      ScaffoldMessenger.of(context).hideCurrentSnackBar();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetectFishDiseaseDetails(
            imageFile: _image!,
            fishName: result['fishName']!,
            disease: result['disease']!,
            medicine: result['medicine']!,
            description: result['description']!,
          ),
        ),
      );
    } catch (e) {
      // Handle error (network failure, API error)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🐬Buddy Image Upload🦑"),
        backgroundColor: const Color.fromARGB(52, 76, 175, 79),
      ),
      body: Stack(
        children: [
          // Background image
          Center(
            child: Container(
              width: 600,
              height: 400,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/I1.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // Buttons & image preview
          Column(
            children: [
              const SizedBox(height: 50),
              _buildGradientButton("Open Gallery", _openGallery),
              const SizedBox(height: 10),
              _buildGradientButton("Start Camera", _startCamera),
              Expanded(
                child: Center(
                  child: _image == null
                      ? const Text(
                          "TO DETECT DISEASE.",
                          style: TextStyle(
                              color: Color.fromARGB(24, 1, 89, 99),
                              fontSize: 20),
                        )
                      : Image.file(
                          _image!,
                          height: 600,
                          width: 400,
                          fit: BoxFit.cover,
                        ),
                ),
              ),
            ],
          ),

          // DETECT button at bottom
          Positioned(
            bottom: 60,
            left: 0,
            right: 0,
            child: Center(
              child: _buildGradientButton("DETECT", _detect),
            ),
          ),
        ],
      ),
    );
  }

  ElevatedButton _buildGradientButton(String text, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.purple, Colors.green],
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
