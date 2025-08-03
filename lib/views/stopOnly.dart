// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class StartStopPage extends StatefulWidget {
//   final String jwtToken;

//   const StartStopPage({super.key, required this.jwtToken});

//   @override
//   State<StartStopPage> createState() => _StartStopPageState();
// }

// class _StartStopPageState extends State<StartStopPage> {
//   bool isStarted = false;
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
//     fetchUserPoints();
//   }

//   Future<void> fetchUserPoints() async {
//     try {
//       final response = await http.get(
//         Uri.parse(pointsURL),
//         headers: {"Authorization": widget.jwtToken},
//       );
//       if (response.statusCode == 200 && response.body.isNotEmpty) {
//         final data = json.decode(response.body);
//         setState(() {
//           currentPoints = data['points'];
//         });
//       } else {
//         print("❌ Failed to fetch user points");
//       }
//     } catch (e) {
//       print("❌ Error fetching points: $e");
//     }
//   }

//   Future<void> toggleThrowing() async {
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
//         if (!isStarted) {
//           // Start system
//           await fetchUserPoints();
//           setState(() {
//             startPoints = currentPoints;
//             earnedPoints = null;
//             isStarted = true;
//           });

//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("✅ System Started")),
//           );
//         } else {
//           // Stop system
//           await fetchUserPoints();
//           if (startPoints != null && currentPoints != null) {
//             setState(() {
//               earnedPoints = currentPoints! - startPoints!;
//             });
//           }

//           setState(() {
//             isStarted = false;
//             startPoints = null;
//           });

//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text("🛑 System Stopped")),
//           );
//         }
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("❌ Failed: ${response.body}")),
//         );
//       }
//     } catch (e) {
//       print("❌ Error: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Error toggling system")),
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
//         title: const Text("Zero Waste - Control"),
//         backgroundColor: const Color.fromRGBO(55, 185, 67, 1),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const Text(
//                 "Zero Waste Throwing Session",
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 10),

//               // Show earned points after STOP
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
//                           backgroundColor:
//                               isStarted ? Colors.red : Colors.green,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                         ),
//                         onPressed: toggleThrowing,
//                         child: Text(
//                           isStarted ? "Stop" : "Start",
//                           style: const TextStyle(
//                               fontSize: 18, color: Colors.white),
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
