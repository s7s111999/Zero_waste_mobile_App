// import 'package:flutter/material.dart';
// import 'package:my_flutter_app/views/Login.dart';
// import 'package:flutter/gestures.dart';
// import 'package:my_flutter_app/views/api_service.dart';

// class SignupPage extends StatefulWidget {
//   const SignupPage({super.key});

//   @override
//   _SignupPageState createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   bool _isObscured = true;
//   bool _isLoading = false;

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _rePasswordController = TextEditingController();

//   void _showSnackBar(String message, [Color color = Colors.red]) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: color),
//     );
//   }

//   Future<void> _handleRegister() async {
//     if (_formKey.currentState!.validate()) {
//       if (_passwordController.text != _rePasswordController.text) {
//         _showSnackBar("Passwords do not match");
//         return;
//       }

//       setState(() {
//         _isLoading = true;
//       });

//       try {
//         await registerUser(
//           _nameController.text,
//           _emailController.text,
//           _passwordController.text,
//           'normal_user',
//         );

//         _showSnackBar("Registration successful", Colors.green);
//         Navigator.of(context).pushReplacement(
//           MaterialPageRoute(builder: (context) => Login()),
//         );
//       } catch (e) {
//         _showSnackBar("Registration failed: $e");
//       } finally {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Stack(
//         children: [
//           SingleChildScrollView(
//             child: Column(
//               children: [
//                 SizedBox(height: 20),
//                 Text("Zero Waste",
//                     style:
//                         TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
//                 Text("Management",
//                     style:
//                         TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
//                 Form(
//                   key: _formKey,
//                   child: Column(
//                     children: [
//                       _buildTextField("Full Name", _nameController),
//                       _buildTextField("Email", _emailController, isEmail: true),
//                       _buildTextField("Password", _passwordController,
//                           isPassword: true),
//                       _buildTextField(
//                           "Re-enter Password", _rePasswordController,
//                           isPassword: true),
//                       SizedBox(height: 20),
//                       MaterialButton(
//                         minWidth: 200,
//                         height: 50,
//                         color: Color.fromRGBO(55, 185, 67, 1),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         onPressed: _isLoading ? null : _handleRegister,
//                         child: Text("Register",
//                             style: TextStyle(color: Colors.white)),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Text("I accept the terms & conditions"),
//                 RichText(
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                           text: "Already have an account? ",
//                           style: TextStyle(color: Colors.black)),
//                       TextSpan(
//                         text: "Sign In",
//                         style: TextStyle(color: Colors.blue),
//                         recognizer: TapGestureRecognizer()
//                           ..onTap = () {
//                             Navigator.of(context).pushReplacement(
//                               MaterialPageRoute(builder: (context) => Login()),
//                             );
//                           },
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           if (_isLoading)
//             Container(
//               color: Colors.black38,
//               child: Center(child: CircularProgressIndicator()),
//             ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTextField(String hint, TextEditingController controller,
//       {bool isPassword = false, bool isEmail = false}) {
//     return Container(
//       width: 380,
//       margin: EdgeInsets.only(top: 20),
//       child: TextFormField(
//         controller: controller,
//         obscureText: isPassword ? _isObscured : false,
//         validator: (value) {
//           if (value == null || value.isEmpty) return 'Please enter $hint.';
//           if (isEmail && !value.contains('@')) return 'Enter a valid email.';
//           if (isPassword && value.length < 8) return 'Minimum 8 characters.';
//           return null;
//         },
//         decoration: InputDecoration(
//           hintText: hint,
//           hintStyle: TextStyle(color: Colors.black),
//           suffixIcon: isPassword
//               ? IconButton(
//                   onPressed: () => setState(() => _isObscured = !_isObscured),
//                   icon: Icon(
//                       _isObscured ? Icons.visibility : Icons.visibility_off),
//                 )
//               : null,
//           border: OutlineInputBorder(),
//           enabledBorder:
//               OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
//           focusedBorder:
//               OutlineInputBorder(borderSide: BorderSide(color: Colors.green)),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:my_flutter_app/views/Login.dart';
import 'package:my_flutter_app/views/api_service.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isObscured = true;
  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();

  void _showSnackBar(String message, [Color color = Colors.red]) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: color),
    );
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      if (_passwordController.text != _rePasswordController.text) {
        _showSnackBar("Passwords do not match");
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        final response = await registerUser(
          _nameController.text,
          _emailController.text,
          _passwordController.text,
          'normal_user',
        );

        if (response['status'] == 'error' &&
            response['message'] == 'email exists') {
          _showSnackBar("Email already exists");
        } else if (response['status'] == 'success') {
          _showSnackBar("Registration successful", Colors.green);
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => Login()),
          );
        } else {
          _showSnackBar("Registration failed. Please try again.");
        }
      } catch (e) {
        _showSnackBar("Registration failed: ${e.toString()}");
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 500),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Zero Waste",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold)),
                    Text("Management",
                        style: TextStyle(
                            fontSize: 40, fontWeight: FontWeight.bold)),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          _buildTextField("Full Name", _nameController),
                          _buildTextField("Email", _emailController,
                              isEmail: true),
                          _buildTextField("Password", _passwordController,
                              isPassword: true),
                          _buildTextField(
                              "Re-enter Password", _rePasswordController,
                              isPassword: true),
                          SizedBox(height: 20),
                          MaterialButton(
                            minWidth: double.infinity,
                            height: 50,
                            color: Color.fromRGBO(55, 185, 67, 1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            onPressed: _isLoading ? null : _handleRegister,
                            child: Text("Register",
                                style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("I accept the terms & conditions"),
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                              text: "Already have an account? ",
                              style: TextStyle(color: Colors.black)),
                          TextSpan(
                            text: "Sign In",
                            style: TextStyle(color: Colors.blue),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                      builder: (context) => Login()),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black38,
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller,
      {bool isPassword = false, bool isEmail = false}) {
    return Container(
      margin: EdgeInsets.only(top: 20),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword ? _isObscured : false,
        validator: (value) {
          if (value == null || value.isEmpty) return 'Please enter $hint.';
          if (isEmail && !value.contains('@')) return 'Enter a valid email.';
          if (isPassword && value.length < 8) return 'Minimum 8 characters.';
          return null;
        },
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.black),
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () => setState(() => _isObscured = !_isObscured),
                  icon: Icon(
                      _isObscured ? Icons.visibility : Icons.visibility_off),
                )
              : null,
          border: OutlineInputBorder(),
          enabledBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.black)),
          focusedBorder:
              OutlineInputBorder(borderSide: BorderSide(color: Colors.green)),
        ),
      ),
    );
  }
}
