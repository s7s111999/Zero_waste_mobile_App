// import 'package:flutter/material.dart';
// import 'package:flutter/gestures.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

// import 'HomePageU.dart';
// import 'HomePageM.dart';
// import 'HomePageC.dart';

// class Login extends StatelessWidget {
//   const Login({super.key});

//   Future<void> loginUser(
//       String email, String password, BuildContext context) async {
//     final url = Uri.parse(
//         "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/login.php");

//     try {
//       final response = await http.post(
//         url,
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({"email": email, "password": password}),
//       );

//       if (response.statusCode == 200) {
//         final result = jsonDecode(response.body);

//         if (result.containsKey("token")) {
//           final token = result["token"];
//           try {
//             final jwt = JWT.decode(token);

//             final username = jwt.payload['name'] ?? email;
//             final userId = jwt.payload['user_id']?.toString() ?? '0';
//             final role = jwt.payload['role'] ?? 'normal-user';

//             final prefs = await SharedPreferences.getInstance();
//             await prefs.setString("username", username);
//             await prefs.setString("userId", userId);
//             await prefs.setString("token", token);
//             await prefs.setString("role", role);

//             Widget destination;

//             if (role == 'manager') {
//               destination = HomePageM(token: token);
//             } else if (role == 'collector') {
//               destination = HomePageC(collectorId: userId);
//             } else {
//               destination = HomePageU(
//                 jwtToken: token,
//                 loggedInUserName: username,
//                 loggedInUserId: userId,
//               );
//             }

//             Navigator.of(context).pushAndRemoveUntil(
//               MaterialPageRoute(builder: (context) => destination),
//               (Route<dynamic> route) => false,
//             );
//           } catch (e) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(content: Text("Invalid token received.")),
//             );
//           }
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text(result["message"] ?? "Login failed.")),
//           );
//         }
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Connection error. Try again.")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Unexpected error. Try again later.")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final emailController = TextEditingController();
//     final passwordController = TextEditingController();

//     return Scaffold(
//       appBar: AppBar(),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             const Text(
//               "Zero Waste Management",
//               style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             Image.asset('assets/image/LoginImg.png', height: 200),
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: TextFormField(
//                 controller: emailController,
//                 decoration: const InputDecoration(
//                   labelText: 'Email',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: TextFormField(
//                 controller: passwordController,
//                 obscureText: true,
//                 decoration: const InputDecoration(
//                   labelText: 'Password',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//             ),
//             MaterialButton(
//               minWidth: 200,
//               height: 50,
//               color: const Color.fromRGBO(55, 185, 67, 1),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               onPressed: () {
//                 String email = emailController.text.trim();
//                 String password = passwordController.text.trim();
//                 loginUser(email, password, context);
//               },
//               child: const Text(
//                 "Login",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//             const SizedBox(height: 10),
//             RichText(
//               text: TextSpan(
//                 children: [
//                   const TextSpan(
//                     text: "Don’t have an account? ",
//                     style: TextStyle(color: Colors.black, fontSize: 16),
//                   ),
//                   TextSpan(
//                     text: "Register",
//                     style: const TextStyle(color: Colors.blue, fontSize: 16),
//                     recognizer: TapGestureRecognizer()
//                       ..onTap = () {
//                         // TODO: Navigate to registration page
//                       },
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

import 'HomePageU.dart';
import 'HomePageM.dart';
import 'HomePageC.dart';
import 'SignupPage.dart'; // Ensure this exists for navigation

class Login extends StatelessWidget {
  const Login({super.key});

  Future<void> loginUser(
      String email, String password, BuildContext context) async {
    final url = Uri.parse(
        "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/login.php");

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);

        if (result.containsKey("token")) {
          try {
            final jwt = JWT.decode(result["token"]);

            final username = jwt.payload['name'] ?? email;
            final userId = jwt.payload['user_id']?.toString() ?? '0';
            final role = jwt.payload['role'] ?? 'normal-user';

            final prefs = await SharedPreferences.getInstance();
            await prefs.setString("username", username);
            await prefs.setString("userId", userId);
            await prefs.setString("token", result["token"]);
            await prefs.setString("role", role);

            Widget destination;
            if (role == 'manager') {
              destination = HomePageM(token: result["token"]);
            } else if (role == 'collector') {
              destination = HomePageC(collectorId: userId);
            } else {
              destination = HomePageU(
                jwtToken: result["token"],
                loggedInUserName: username,
                loggedInUserId: userId,
              );
            }

            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => destination),
              (Route<dynamic> route) => false,
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Incorrect email or password.")),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Incorrect email or password.")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Incorrect email or password.")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Incorrect email or password.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Zero Waste Management",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Image.asset('assets/image/LoginImg.png', height: 200),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            MaterialButton(
              minWidth: 200,
              height: 50,
              color: const Color.fromRGBO(55, 185, 67, 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              onPressed: () {
                String email = emailController.text.trim();
                String password = passwordController.text.trim();

                if (email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Please enter both email and password."),
                    ),
                  );
                } else {
                  loginUser(email, password, context);
                }
              },
              child: const Text(
                "Login",
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 10),
            RichText(
              text: TextSpan(
                children: [
                  const TextSpan(
                    text: "Don’t have an account? ",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  TextSpan(
                    text: "Register",
                    style: const TextStyle(color: Colors.blue, fontSize: 16),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const SignupPage()),
                        );
                      },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
