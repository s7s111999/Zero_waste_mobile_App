// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class StopOnlyPage extends StatefulWidget {
//   final String jwtToken;

//   const StopOnlyPage({super.key, required this.jwtToken});

//   @override
//   State<StopOnlyPage> createState() => _StopOnlyPageState();
// }

// class _StopOnlyPageState extends State<StopOnlyPage> {
//   bool isLoading = false;
//   int? startPoints;
//   int? currentPoints;
//   int? earnedPoints;

//   static const String toggleURL =
//       "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/toggle_throwing.php";
//   static const String pointsURL =
//       "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_user_points.php";

//   @override
//   void initState() {
//     super.initState();
//     fetchInitialPoints();
//   }

//   Future<void> fetchInitialPoints() async {
//     try {
//       final response = await http.get(
//         Uri.parse(pointsURL),
//         headers: {"Authorization": widget.jwtToken},
//       );
//       if (response.statusCode == 200 && response.body.isNotEmpty) {
//         final data = json.decode(response.body);
//         setState(() {
//           startPoints = data['points'];
//         });
//       } else {
//         print("❌ Failed to fetch user points at start");
//       }
//     } catch (e) {
//       print("❌ Error fetching initial points: $e");
//     }
//   }

//   Future<void> stopThrowing() async {
//     setState(() => isLoading = true);

//     try {
//       final response = await http.post(
//         Uri.parse(toggleURL),
//         headers: {
//           "Authorization": "Bearer ${widget.jwtToken}",
//           "Content-Type": "application/json",
//         },
//       );

//       if (response.statusCode == 200) {
//         final pointsResponse = await http.get(
//           Uri.parse(pointsURL),
//           headers: {"Authorization": widget.jwtToken},
//         );

//         if (pointsResponse.statusCode == 200 &&
//             pointsResponse.body.isNotEmpty) {
//           final data = json.decode(pointsResponse.body);
//           setState(() {
//             currentPoints = data['points'];
//             earnedPoints = (currentPoints ?? 0) - (startPoints ?? 0);
//           });
//         }

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("🛑 System Stopped")),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("❌ Failed: ${response.body}")),
//         );
//       }
//     } catch (e) {
//       print("❌ Error during stop: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Error stopping system")),
//       );
//     } finally {
//       setState(() => isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFE8F5E9),
//       appBar: AppBar(
//         title: const Text("Zero Waste - Stop Only"),
//         backgroundColor: const Color.fromRGBO(55, 185, 67, 1),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const Text(
//                 "Zero Waste Session Control",
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),
//               if (earnedPoints != null)
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   margin: const EdgeInsets.symmetric(vertical: 12),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade100,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Text(
//                     "🎉 You earned $earnedPoints point(s) this session!",
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ),
//               const SizedBox(height: 20),
//               Image.asset('assets/image/OIP (3).jpg', height: 300),
//               const SizedBox(height: 30),
//               isLoading
//                   ? const CircularProgressIndicator()
//                   : SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.red,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                         ),
//                         onPressed: stopThrowing,
//                         child: const Text(
//                           "Stop",
//                           style: TextStyle(fontSize: 18, color: Colors.white),
//                         ),
//                       ),
//                     ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_flutter_app/views/HomePageU.dart';

class StopOnlyPage extends StatefulWidget {
  final String jwtToken;
  final String loggedInUserName;
  final String loggedInUserId;

  const StopOnlyPage({
    super.key,
    required this.jwtToken,
    required this.loggedInUserName,
    required this.loggedInUserId,
  });

  @override
  State<StopOnlyPage> createState() => _StopOnlyPageState();
}

class _StopOnlyPageState extends State<StopOnlyPage> {
  bool isLoading = false;
  bool hasStopped = false;
  int? startPoints;
  int? earnedPoints;

  static const String toggleURL =
      "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/toggle_throwing.php";
  static const String pointsURL =
      "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_user_points.php";

  @override
  void initState() {
    super.initState();
    fetchInitialPoints();
  }

  Future<void> fetchInitialPoints() async {
    try {
      final response = await http.get(
        Uri.parse(pointsURL),
        headers: {"Authorization": widget.jwtToken},
      );
      if (response.statusCode == 200 && response.body.isNotEmpty) {
        final data = json.decode(response.body);
        setState(() {
          startPoints = data['points'];
        });
      } else {
        debugPrint("❌ Failed to fetch user points at start");
      }
    } catch (e) {
      debugPrint("❌ Error fetching initial points: $e");
    }
  }

  Future<void> stopThrowing() async {
    if (hasStopped) return;
    setState(() {
      isLoading = true;
      hasStopped = true;
    });

    try {
      final response = await http.post(
        Uri.parse(toggleURL),
        headers: {
          "Authorization": "Bearer ${widget.jwtToken}",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        final pointsResponse = await http.get(
          Uri.parse(pointsURL),
          headers: {"Authorization": widget.jwtToken},
        );

        if (pointsResponse.statusCode == 200 &&
            pointsResponse.body.isNotEmpty) {
          final data = json.decode(pointsResponse.body);
          final currentPoints = data['points'];
          final earned = (currentPoints ?? 0) - (startPoints ?? 0);

          setState(() => earnedPoints = earned);

          if (!mounted) return;
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => AlertDialog(
              title: const Text("🛑 Session Stopped"),
              content: Text("🎉 You earned $earned point(s)!"),
              actions: [
                TextButton(
                  child: const Text("Go to Home"),
                  onPressed: () {
                    Navigator.pop(context); // Close dialog
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => HomePageU(
                          jwtToken: widget.jwtToken,
                          loggedInUserName: widget.loggedInUserName,
                          loggedInUserId: widget.loggedInUserId,
                        ),
                      ),
                      (route) => false,
                    );
                  },
                ),
              ],
            ),
          );
        } else {
          debugPrint("❌ Failed to get updated points");
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Failed: ${response.body}")),
        );
      }
    } catch (e) {
      debugPrint("❌ Stop error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error during stop process")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      appBar: AppBar(
        title: const Text("Zero Waste - Stop Only"),
        backgroundColor: const Color.fromRGBO(55, 185, 67, 1),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/image/OIP (3).jpg', height: 300),
            const SizedBox(height: 40),
            isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: hasStopped ? Colors.grey : Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 16, horizontal: 40),
                    ),
                    onPressed: hasStopped ? null : stopThrowing,
                    child: const Text(
                      "Stop",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
