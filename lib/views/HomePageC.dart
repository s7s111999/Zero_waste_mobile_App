// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:my_flutter_app/views/servocontrolpage.dart';
// import 'package:my_flutter_app/views/basket_page.dart';

// class HomePageC extends StatefulWidget {
//   final String collectorId;

//   const HomePageC({Key? key, required this.collectorId}) : super(key: key);

//   @override
//   _HomePageCState createState() => _HomePageCState();
// }

// class _HomePageCState extends State<HomePageC> {
//   List<dynamic> notifications = [];
//   Timer? _timer;

//   static const LatLng destinationLatLng =
//       LatLng(29.99316026422081, 31.311442897776715);

//   @override
//   void initState() {
//     super.initState();
//     fetchNotifications();
//     _timer =
//         Timer.periodic(Duration(seconds: 5), (timer) => fetchNotifications());
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   Future<void> fetchNotifications() async {
//     final url =
//         'https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_notifications.php?collector_id=${widget.collectorId}';

//     try {
//       final response = await http.get(Uri.parse(url));
//       if (response.statusCode == 200) {
//         final decoded = json.decode(response.body);
//         setState(() {
//           notifications = decoded['notifications'] ?? [];
//         });
//       }
//     } catch (e) {
//       print('Error fetching notifications: $e');
//     }
//   }

//   Future<void> acceptNotification(String pinId) async {
//     final url =
//         'https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/accept_notification.php';

//     try {
//       final response = await http.post(
//         Uri.parse(url),
//         body: {
//           'collector_id': widget.collectorId,
//           'pin_id': pinId,
//           'action_type': 'empty_bin',
//         },
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Notification accepted')),
//         );
//         fetchNotifications();
//       }
//     } catch (e) {
//       print('Error accepting notification: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFE8F5E9),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   buildHeader(),
//                   const SizedBox(height: 20),
//                   buildDashboard(),
//                   const SizedBox(height: 25),
//                   buildMap(),
//                   const SizedBox(height: 25),
//                 ],
//               ),
//             ),
//             if (notifications.isNotEmpty)
//               Positioned(
//                 top: 10,
//                 left: 16,
//                 right: 16,
//                 child: Material(
//                   elevation: 8,
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.white,
//                   child: Padding(
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       children: notifications.map((notif) {
//                         final pinId = notif['bin_id'].toString();
//                         final msg = notif['message'] ?? 'Empty bin alert';
//                         final time = notif['sent_at'] ?? '';

//                         return Container(
//                           margin: const EdgeInsets.symmetric(vertical: 4),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Icon(Icons.notifications,
//                                   color: Colors.orange),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(msg,
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.bold)),
//                                     Text("Time: $time",
//                                         style: const TextStyle(
//                                             fontSize: 12, color: Colors.grey)),
//                                     Align(
//                                       alignment: Alignment.bottomRight,
//                                       child: TextButton.icon(
//                                         onPressed: () =>
//                                             acceptNotification(pinId),
//                                         icon: const Icon(Icons.check, size: 16),
//                                         label: const Text("Accept"),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildHeader() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         const Text(
//           "ZERO WASTE\nCOLLECTOR",
//           style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//         ),
//         const CircleAvatar(
//           backgroundColor: Colors.green,
//           child: Icon(Icons.person, color: Colors.white),
//         ),
//       ],
//     );
//   }

//   Widget buildDashboard() {
//     final cardStyle = BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(15),
//       boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
//     );

//     final textStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

//     return GridView.count(
//       crossAxisCount: 2,
//       crossAxisSpacing: 10,
//       mainAxisSpacing: 10,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       children: [
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => BasketPage()),
//             );
//           },
//           child: _buildDashboardCard(
//             icon: Icons.delete,
//             label: "Bin Fill Level",
//             value: "80%", // You can replace this with dynamic value
//             textStyle: textStyle,
//             decoration: cardStyle,
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ServoControlPage()),
//             );
//           },
//           child: _buildDashboardCard(
//             icon: Icons.settings_remote,
//             label: "Servo Control",
//             value: "Tap to manage bins",
//             textStyle: textStyle,
//             decoration: cardStyle,
//           ),
//         ),
//         _buildDashboardCard(
//             icon: Icons.warning,
//             label: "Issues Reported",
//             value: "1 Alert",
//             textStyle: textStyle,
//             decoration: cardStyle),
//       ],
//     );
//   }

//   Widget _buildDashboardCard({
//     required IconData icon,
//     required String label,
//     required String value,
//     required TextStyle textStyle,
//     required BoxDecoration decoration,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: decoration,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 30, color: Colors.green),
//           const SizedBox(height: 10),
//           Text(label, style: textStyle),
//           const SizedBox(height: 5),
//           Text(value, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   Widget buildMap() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Map Overview",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 10),
//         Container(
//           height: 200,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(color: Colors.green, width: 1),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(15),
//             child: FlutterMap(
//               options: MapOptions(
//                 initialCenter: destinationLatLng,
//                 initialZoom: 13,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
//                   userAgentPackageName: 'com.example.zerowaste',
//                 ),
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       width: 50,
//                       height: 50,
//                       point: destinationLatLng,
//                       child: Icon(Icons.location_on,
//                           size: 40, color: Colors.green),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'package:my_flutter_app/views/servocontrolpage.dart';
// import 'package:my_flutter_app/views/basket_page.dart';
// import 'package:my_flutter_app/views/login.dart'; // Adjust path if needed

// class HomePageC extends StatefulWidget {
//   final String collectorId;

//   const HomePageC({Key? key, required this.collectorId}) : super(key: key);

//   @override
//   _HomePageCState createState() => _HomePageCState();
// }

// class _HomePageCState extends State<HomePageC> {
//   List<dynamic> notifications = [];
//   Timer? _timer;
//   String collectorName = "";

//   static const LatLng destinationLatLng =
//       LatLng(29.99316026422081, 31.311442897776715);

//   @override
//   void initState() {
//     super.initState();
//     fetchNotifications();
//     _loadCollectorName();
//     _timer =
//         Timer.periodic(Duration(seconds: 5), (timer) => fetchNotifications());
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   Future<void> _loadCollectorName() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       collectorName = prefs.getString("username") ?? "Collector";
//     });
//   }

//   Future<void> _signOut() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();

//     Navigator.of(context).pushAndRemoveUntil(
//       MaterialPageRoute(builder: (context) => const Login()),
//       (Route<dynamic> route) => false,
//     );
//   }

//   Future<void> fetchNotifications() async {
//     final url =
//         'https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_notifications.php?collector_id=${widget.collectorId}';

//     try {
//       final response = await http.get(Uri.parse(url));
//       if (response.statusCode == 200) {
//         final decoded = json.decode(response.body);
//         setState(() {
//           notifications = decoded['notifications'] ?? [];
//         });
//       }
//     } catch (e) {
//       print('Error fetching notifications: $e');
//     }
//   }

//   Future<void> acceptNotification(String pinId) async {
//     final url =
//         'https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/accept_notification.php';

//     try {
//       final response = await http.post(
//         Uri.parse(url),
//         body: {
//           'collector_id': widget.collectorId,
//           'pin_id': pinId,
//           'action_type': 'empty_bin',
//         },
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Notification accepted')),
//         );
//         fetchNotifications();
//       }
//     } catch (e) {
//       print('Error accepting notification: $e');
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFE8F5E9),
//       body: SafeArea(
//         child: Stack(
//           children: [
//             SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   buildHeader(),
//                   const SizedBox(height: 20),
//                   buildDashboard(),
//                   const SizedBox(height: 25),
//                   buildMap(),
//                   const SizedBox(height: 25),
//                 ],
//               ),
//             ),
//             if (notifications.isNotEmpty)
//               Positioned(
//                 top: 10,
//                 left: 16,
//                 right: 16,
//                 child: Material(
//                   elevation: 8,
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.white,
//                   child: Padding(
//                     padding: const EdgeInsets.all(12),
//                     child: Column(
//                       children: notifications.map((notif) {
//                         final pinId = notif['bin_id'].toString();
//                         final msg = notif['message'] ?? 'Empty bin alert';
//                         final time = notif['sent_at'] ?? '';

//                         return Container(
//                           margin: const EdgeInsets.symmetric(vertical: 4),
//                           child: Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Icon(Icons.notifications,
//                                   color: Colors.orange),
//                               const SizedBox(width: 8),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(msg,
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.bold)),
//                                     Text("Time: $time",
//                                         style: const TextStyle(
//                                             fontSize: 12, color: Colors.grey)),
//                                     Align(
//                                       alignment: Alignment.bottomRight,
//                                       child: TextButton.icon(
//                                         onPressed: () =>
//                                             acceptNotification(pinId),
//                                         icon: const Icon(Icons.check, size: 16),
//                                         label: const Text("Accept"),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildHeader() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               "ZERO WASTE\nCOLLECTOR",
//               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//             ),
//             PopupMenuButton<String>(
//               icon: const CircleAvatar(
//                 backgroundColor: Colors.green,
//                 child: Icon(Icons.person, color: Colors.white),
//               ),
//               onSelected: (value) {
//                 if (value == 'Sign Out') {
//                   _signOut();
//                 }
//               },
//               itemBuilder: (BuildContext context) {
//                 return const [
//                   PopupMenuItem<String>(
//                     value: 'Sign Out',
//                     child: Text('Sign Out'),
//                   ),
//                 ];
//               },
//             ),
//           ],
//         ),
//         const SizedBox(height: 10),
//         Text("Welcome back, $collectorName",
//             style: const TextStyle(fontSize: 16)),
//       ],
//     );
//   }

//   Widget buildDashboard() {
//     final cardStyle = BoxDecoration(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(15),
//       boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
//     );

//     final textStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

//     return GridView.count(
//       crossAxisCount: 2,
//       crossAxisSpacing: 10,
//       mainAxisSpacing: 10,
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       children: [
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => BasketPage()),
//             );
//           },
//           child: _buildDashboardCard(
//             icon: Icons.delete,
//             label: "Bin Fill Level",
//             value: "80%",
//             textStyle: textStyle,
//             decoration: cardStyle,
//           ),
//         ),
//         GestureDetector(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => ServoControlPage()),
//             );
//           },
//           child: _buildDashboardCard(
//             icon: Icons.settings_remote,
//             label: "Servo Control",
//             value: "Tap to manage bins",
//             textStyle: textStyle,
//             decoration: cardStyle,
//           ),
//         ),
//         _buildDashboardCard(
//           icon: Icons.warning,
//           label: "Issues Reported",
//           value: "1 Alert",
//           textStyle: textStyle,
//           decoration: cardStyle,
//         ),
//       ],
//     );
//   }

//   Widget _buildDashboardCard({
//     required IconData icon,
//     required String label,
//     required String value,
//     required TextStyle textStyle,
//     required BoxDecoration decoration,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: decoration,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 30, color: Colors.green),
//           const SizedBox(height: 10),
//           Text(label, style: textStyle),
//           const SizedBox(height: 5),
//           Text(value, style: const TextStyle(fontSize: 14)),
//         ],
//       ),
//     );
//   }

//   Widget buildMap() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text("Map Overview",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//         const SizedBox(height: 10),
//         Container(
//           height: 200,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(color: Colors.green, width: 1),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(15),
//             child: FlutterMap(
//               options: MapOptions(
//                 initialCenter: destinationLatLng,
//                 initialZoom: 13,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
//                   userAgentPackageName: 'com.example.zerowaste',
//                 ),
//                 MarkerLayer(
//                   markers: [
//                     Marker(
//                       width: 50,
//                       height: 50,
//                       point: destinationLatLng,
//                       child: Icon(Icons.location_on,
//                           size: 40, color: Colors.green),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:my_flutter_app/views/servocontrolpage.dart';
import 'package:my_flutter_app/views/basket_page.dart';
import 'package:my_flutter_app/views/login.dart';

class HomePageC extends StatefulWidget {
  final String collectorId;

  const HomePageC({Key? key, required this.collectorId}) : super(key: key);

  @override
  _HomePageCState createState() => _HomePageCState();
}

class _HomePageCState extends State<HomePageC> {
  List<dynamic> notifications = [];
  Timer? _timer;
  String collectorName = "";

  static const LatLng destinationLatLng =
      LatLng(29.99316026422081, 31.311442897776715);

  @override
  void initState() {
    super.initState();
    fetchNotifications();
    _loadCollectorName();
    _timer = Timer.periodic(Duration(seconds: 5), (_) => fetchNotifications());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadCollectorName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      collectorName = prefs.getString("username") ?? "Collector";
    });
  }

  Future<void> _signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Login()),
      (route) => false,
    );
  }

  Future<void> fetchNotifications() async {
    final url =
        'https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_notifications.php?collector_id=${widget.collectorId}';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        setState(() {
          notifications = decoded['notifications'] ?? [];
        });
      }
    } catch (e) {
      print('Error fetching notifications: $e');
    }
  }

  Future<void> acceptNotification(String binId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token") ?? "";

    final url = Uri.parse(
        "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/delete_notification.php");

    try {
      final response = await http.post(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Content-Type": "application/json",
        },
        body: jsonEncode({"bin_id": int.parse(binId)}),
      );

      if (response.statusCode == 200) {
        setState(() {
          notifications
              .removeWhere((notif) => notif['bin_id'].toString() == binId);
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("✅ Bin task accepted and notification removed")),
        );
      } else {
        print("❌ Error: ${response.statusCode} - ${response.body}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Server error: ${response.statusCode}")),
        );
      }
    } catch (e) {
      print("❌ Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ Something went wrong")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 20),
                  _buildDashboard(),
                  const SizedBox(height: 25),
                  _buildMap(),
                  const SizedBox(height: 25),
                ],
              ),
            ),
            if (notifications.isNotEmpty)
              Positioned(
                top: 10,
                left: 16,
                right: 16,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: notifications.map((notif) {
                        final pinId = notif['bin_id'].toString();
                        final msg = notif['message'] ?? 'Empty bin alert';
                        final time = notif['sent_at'] ?? '';

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.notifications,
                                  color: Colors.orange),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(msg,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    Text("Time: $time",
                                        style: const TextStyle(
                                            fontSize: 12, color: Colors.grey)),
                                    Align(
                                      alignment: Alignment.bottomRight,
                                      child: TextButton.icon(
                                        onPressed: () =>
                                            acceptNotification(pinId),
                                        icon: const Icon(Icons.check, size: 16),
                                        label: const Text("Accept"),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "ZERO WASTE\nCOLLECTOR",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            PopupMenuButton<String>(
              icon: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.person, color: Colors.white),
              ),
              onSelected: (value) {
                if (value == 'Sign Out') {
                  _signOut();
                }
              },
              itemBuilder: (BuildContext context) {
                return const [
                  PopupMenuItem<String>(
                    value: 'Sign Out',
                    child: Text('Sign Out'),
                  ),
                ];
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text("Welcome back, $collectorName",
            style: const TextStyle(fontSize: 16)),
      ],
    );
  }

  Widget _buildDashboard() {
    final cardStyle = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
    );

    final textStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BasketPage()),
            );
          },
          child: _buildDashboardCard(
            icon: Icons.delete,
            label: "Bin Fill Level",
            value: "80%",
            textStyle: textStyle,
            decoration: cardStyle,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ServoControlPage()),
            );
          },
          child: _buildDashboardCard(
            icon: Icons.settings_remote,
            label: "Servo Control",
            value: "Tap to manage bins",
            textStyle: textStyle,
            decoration: cardStyle,
          ),
        ),
        _buildDashboardCard(
          icon: Icons.warning,
          label: "Issues Reported",
          value: "1 Alert",
          textStyle: textStyle,
          decoration: cardStyle,
        ),
      ],
    );
  }

  Widget _buildDashboardCard({
    required IconData icon,
    required String label,
    required String value,
    required TextStyle textStyle,
    required BoxDecoration decoration,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: decoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30, color: Colors.green),
          const SizedBox(height: 10),
          Text(label, style: textStyle),
          const SizedBox(height: 5),
          Text(value, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildMap() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Map Overview",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          height: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.green, width: 1),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: FlutterMap(
              options: MapOptions(
                initialCenter: destinationLatLng,
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.zerowaste',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 50,
                      height: 50,
                      point: destinationLatLng,
                      child: Icon(Icons.location_on,
                          size: 40, color: Colors.green),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
