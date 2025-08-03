// import 'package:flutter/material.dart';
// import 'package:my_flutter_app/views/Login.dart';
// import 'package:flutter/gestures.dart';
// import 'package:my_flutter_app/views/api_service.dart';

// class SignupPage2 extends StatefulWidget {
//   const SignupPage2({super.key});

//   @override
//   _SignupPageState createState() => _SignupPageState();
// }

// class _SignupPageState extends State<SignupPage2> {
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   bool _isObscured = true;
//   bool _isLoading = false;

//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _rePasswordController = TextEditingController();

//   String? _selectedRole;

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

//       if (_selectedRole == null) {
//         _showSnackBar("Please select a role.");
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
//           _selectedRole!,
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
//                       Container(
//                         width: 380,
//                         margin: EdgeInsets.only(top: 20),
//                         child: DropdownButtonFormField<String>(
//                           value: _selectedRole,
//                           decoration: InputDecoration(
//                             labelText: "Select Role",
//                             border: OutlineInputBorder(),
//                             enabledBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.black)),
//                             focusedBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.green)),
//                           ),
//                           items: [
//                             DropdownMenuItem(
//                                 value: 'collector', child: Text("Collector")),
//                             DropdownMenuItem(
//                                 value: 'manager', child: Text("Manager")),
//                           ],
//                           onChanged: (value) {
//                             setState(() {
//                               _selectedRole = value;
//                             });
//                           },
//                           validator: (value) =>
//                               value == null ? 'Please select a role.' : null,
//                         ),
//                       ),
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
import 'package:my_flutter_app/views/Login.dart';
import 'package:flutter/gestures.dart';
import 'package:my_flutter_app/views/api_service.dart';

class SignupPage2 extends StatefulWidget {
  const SignupPage2({super.key});

  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage2> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isObscured = true;
  bool _isLoading = false;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rePasswordController = TextEditingController();

  String? _selectedRole;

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

      if (_selectedRole == null) {
        _showSnackBar("Please select a role.");
        return;
      }

      setState(() {
        _isLoading = true;
      });

      try {
        await registerUser(
          _nameController.text,
          _emailController.text,
          _passwordController.text,
          _selectedRole!,
        );

        _showSnackBar("Registration successful", Colors.green);
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const Login()),
        );
      } catch (e) {
        _showSnackBar("Registration failed: $e");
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
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text("Zero Waste",
                        style: TextStyle(
                            fontSize: 30, fontWeight: FontWeight.bold)),
                    const Text("Management",
                        style: TextStyle(
                            fontSize: 40, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 30),
                    _buildTextField("Full Name", _nameController),
                    _buildTextField("Email", _emailController, isEmail: true),
                    _buildTextField("Password", _passwordController,
                        isPassword: true),
                    _buildTextField("Re-enter Password", _rePasswordController,
                        isPassword: true),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<String>(
                      value: _selectedRole,
                      decoration: InputDecoration(
                        labelText: "Select Role",
                        border: OutlineInputBorder(),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.black)),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.green)),
                      ),
                      items: const [
                        DropdownMenuItem(
                            value: 'collector', child: Text("Collector")),
                        DropdownMenuItem(
                            value: 'manager', child: Text("Manager")),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedRole = value;
                        });
                      },
                      validator: (value) =>
                          value == null ? 'Please select a role.' : null,
                    ),
                    const SizedBox(height: 25),
                    MaterialButton(
                      minWidth: double.infinity,
                      height: 50,
                      color: const Color.fromRGBO(55, 185, 67, 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      onPressed: _isLoading ? null : _handleRegister,
                      child: const Text("Register",
                          style: TextStyle(color: Colors.white)),
                    ),
                    const SizedBox(height: 20),
                    const Text("I accept the terms & conditions"),
                    RichText(
                      text: TextSpan(
                        children: [
                          const TextSpan(
                              text: "Already have an account? ",
                              style: TextStyle(color: Colors.black)),
                          TextSpan(
                            text: "Sign In",
                            style: const TextStyle(color: Colors.blue),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                      builder: (context) => const Login()),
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
              child: const Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController controller,
      {bool isPassword = false, bool isEmail = false}) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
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
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () => setState(() => _isObscured = !_isObscured),
                  icon: Icon(
                      _isObscured ? Icons.visibility : Icons.visibility_off),
                )
              : null,
          border: const OutlineInputBorder(),
          enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.black)),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.green)),
        ),
      ),
    );
  }
}
