// import 'package:flutter/material.dart';
// import 'package:my_flutter_app/views/Login.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//     );
//   }
// }

// class HomePage extends StatelessWidget {
//   const HomePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Column(
//         children: [
//           Container(
//             alignment: Alignment.center,
//             margin: EdgeInsets.only(top: 20),
//             child: Text(
//               "Zero Waste ",
//               style: TextStyle(
//                   fontSize: 30,
//                   fontWeight: FontWeight.bold,
//                   color: Color.fromRGBO(0, 0, 0, 0.75)),
//             ),
//           ),
//           Container(
//               alignment: Alignment.center,
//               child: Text(
//                 "Management ",
//                 style: TextStyle(
//                     fontSize: 40,
//                     fontWeight: FontWeight.bold,
//                     color: Color.fromRGBO(0, 0, 0, 0.75)),
//               )),
//           Image.asset("assets/image/StartImg.png"), // Ensure this asset exists.

//           Text(
//             "Manage your waste effectively!",
//             style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Color.fromRGBO(0, 0, 0, 0.75)),
//           ),
//           Container(
//             margin: EdgeInsets.only(top: 20),
//             child: MaterialButton(
//               minWidth: 200,
//               height: 50,
//               color: Color.fromRGBO(55, 185, 67, 1),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               onPressed: () {
//                 Navigator.of(context).pushAndRemoveUntil(
//                   MaterialPageRoute(builder: (context) => const Login()),
//                   (Route<dynamic> route) => false,
//                 );
//               },
//               child: Text(
//                 "Get Started",
//                 style: TextStyle(color: Colors.white),
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_flutter_app/views/Login.dart';
import 'package:my_flutter_app/views/HomePageM.dart';
import 'package:my_flutter_app/views/HomePageC.dart';
import 'package:my_flutter_app/views/HomePageU.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zero Waste',
      debugShowCheckedModeBanner: false,
      home: const InitialScreen(),
    );
  }
}

class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  Widget? nextScreen;

  @override
  void initState() {
    super.initState();
    checkLoginState();
  }

  Future<void> checkLoginState() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    final role = prefs.getString("role");
    final username = prefs.getString("username") ?? '';
    final userId = prefs.getString("userId") ?? '';

    if (token != null && role != null) {
      if (role == 'manager') {
        nextScreen = HomePageM(token: token);
      } else if (role == 'collector') {
        nextScreen = HomePageC(collectorId: userId);
      } else {
        nextScreen = HomePageU(
          jwtToken: token,
          loggedInUserName: username,
          loggedInUserId: userId,
        );
      }
    } else {
      nextScreen = const Login(); // your intro screen
    }

    setState(() {}); // Trigger UI rebuild with loaded screen
  }

  @override
  Widget build(BuildContext context) {
    if (nextScreen == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return nextScreen!;
  }
}
