// import 'package:flutter/material.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     Size size = MediaQuery.of(context).size;

//     return Scaffold(
//       backgroundColor: const Color.fromARGB(255, 255, 255, 255),
//       appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
//       extendBodyBehindAppBar: true,
//       body: Stack(
//         children: <Widget>[
//           // // Background image
//           // Container(
//           //   decoration: BoxDecoration(
//           //     image: DecorationImage(
//           //       image: AssetImage("assets/images/L2.png"),
//           //       fit: BoxFit.cover,
//           //     ),
//           //   ),
//           // ),
//           // Top image
//           Positioned(
//             top: 0,
//             left: 0,
//             child: Image.asset(
//               "assets/images/main_top.png",
//               width: size.width * 0.4,
//             ),
//           ),
//           // Top right image
//           Positioned(
//             top: 0,
//             right: 0,
//             child: Image.asset("assets/images/B1.png", width: size.width * 0.5),
//           ),
//           // Bottom-right image
//           Positioned(
//             bottom: 0,
//             right: 0,
//             child: Image.asset(
//               "assets/images/login_bottom.png",
//               width: size.width * 0.4,
//             ),
//           ),
//           // Center content with scrollable container and fixed padding
//           SingleChildScrollView(
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
//               child: Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     SizedBox(height: size.height * 0.1),

//                     // "Sign in" text
//                     Text(
//                       "🐳 Sign In",
//                       style: TextStyle(
//                         fontSize: 30,
//                         fontWeight: FontWeight.bold,
//                         color: Color.fromARGB(255, 164, 1, 229),
//                       ),
//                     ),
//                     SizedBox(height: 25),

//                     // Center image
//                     Image.asset(
//                       "assets/images/L1.png",
//                       height: size.height * 0.4,
//                     ),
//                     SizedBox(height: size.height * 0.05),

//                     // Username input field with circular gradient padding and icon
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.green, Colors.purple],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: TextField(
//                           decoration: InputDecoration(
//                             hintText: "Username",
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(30),
//                               borderSide: BorderSide.none,
//                             ),
//                             filled: true,
//                             fillColor: Colors.transparent,
//                             prefixIcon: Icon(Icons.person, color: Colors.white),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 15),

//                     // Password input field with circular gradient padding and icon
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.green, Colors.purple],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                         child: PasswordField(),
//                       ),
//                     ),
//                     SizedBox(height: 20),

//                     // Login button
//                     ElevatedButton(
//                       onPressed: () {
//                         // Add your login logic here
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.teal,
//                         padding: EdgeInsets.symmetric(
//                           horizontal: 40,
//                           vertical: 15,
//                         ),
//                       ),
//                       child: Text("Log In"),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class PasswordField extends StatefulWidget {
//   const PasswordField({super.key});

//   @override
//   _PasswordFieldState createState() => _PasswordFieldState();
// }

// class _PasswordFieldState extends State<PasswordField> {
//   bool _obscureText = true;

//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       obscureText: _obscureText,
//       decoration: InputDecoration(
//         hintText: "Password",
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(30),
//           borderSide: BorderSide.none,
//         ),
//         filled: true,
//         fillColor: Colors.transparent,
//         prefixIcon: Icon(Icons.lock, color: Colors.white),
//         suffixIcon: IconButton(
//           icon: Icon(
//             _obscureText ? Icons.visibility : Icons.visibility_off,
//             color: Colors.white,
//           ),
//           onPressed: () {
//             setState(() {
//               _obscureText = !_obscureText; // Toggle password visibility
//             });
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
// Adjust the import path if necessary
import 'package:flutter_application_1/Screens/WHome/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 1. Controllers to capture Username and Password input
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // 2. Navigation Logic
  void _handleLogin() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    // Simple validation (replace with Firebase authentication later)
    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both username and password.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 3. Navigate to HomeScreen, passing the captured username
    // Use pushReplacement to prevent the user from backing up to the login screen.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        // Pass the captured username to the HomeScreen
        builder: (context) => HomeScreen(username: username),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: <Widget>[
          // ... (Existing Positioned images code remains here)
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset("assets/images/main_top.png",
                width: size.width * 0.4),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset("assets/images/B1.png", width: size.width * 0.5),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset("assets/images/login_bottom.png",
                width: size.width * 0.4),
          ),

          SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    SizedBox(height: size.height * 0.1),

                    // "Sign in" text
                    const Text(
                      "🐳 Sign In",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 164, 1, 229),
                      ),
                    ),
                    SizedBox(height: 25),

                    // Center image
                    Image.asset(
                      "assets/images/L1.png",
                      height: size.height * 0.4,
                    ),
                    SizedBox(height: size.height * 0.05),

                    // Username input field
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.green, Colors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: TextField(
                          controller:
                              _usernameController, // ⭐️ Link Username Controller
                          decoration: InputDecoration(
                            hintText: "Username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(30),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.transparent,
                            prefixIcon:
                                const Icon(Icons.person, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),

                    // Password input field
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.green, Colors.purple],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        // ⭐️ Link Password Controller to PasswordField
                        child: PasswordField(controller: _passwordController),
                      ),
                    ),
                    SizedBox(height: 20),

                    // Login button
                    ElevatedButton(
                      onPressed: _handleLogin, // ⭐️ Call the login function
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 15,
                        ),
                      ),
                      child: const Text("Log In"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 4. PasswordField must be updated to accept a TextEditingController
class PasswordField extends StatefulWidget {
  final TextEditingController? controller; // Add controller property
  const PasswordField({super.key, this.controller});

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller, // ⭐️ Use the provided controller
      obscureText: _obscureText,
      decoration: InputDecoration(
        hintText: "Password",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Colors.transparent,
        prefixIcon: const Icon(Icons.lock, color: Colors.white),
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility : Icons.visibility_off,
            color: Colors.white,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
    );
  }
}
