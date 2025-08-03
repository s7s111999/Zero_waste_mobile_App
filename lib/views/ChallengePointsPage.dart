// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;

// void main() => runApp(ChallengePointsPage());

// class ChallengePointsPage extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: RewardsScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class RewardsScreen extends StatefulWidget {
//   @override
//   _RewardsScreenState createState() => _RewardsScreenState();
// }

// class _RewardsScreenState extends State<RewardsScreen> {
//   int? userPoints;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _fetchUserPoints();
//   }

//   Future<void> _fetchUserPoints() async {
//     final prefs = await SharedPreferences.getInstance();
//     final token = prefs.getString('token');

//     if (token == null) {
//       print("❌ No token found");
//       return;
//     }

//     final url = Uri.parse(
//         "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_user_points.php");

//     try {
//       final response = await http.get(url, headers: {'Authorization': token});
//       print("GET status: ${response.statusCode}, body: '${response.body}'");

//       if (response.statusCode == 200 && response.body.trim().isNotEmpty) {
//         final data = json.decode(response.body);
//         setState(() {
//           userPoints = data['points'];
//           isLoading = false;
//         });
//         print("✅ Points from DB: $userPoints");
//       } else {
//         print("❌ Failed to fetch points or empty body");
//       }
//     } catch (e) {
//       print("❌ Error fetching points: $e");
//     }
//   }

//   Future<void> _updatePoints(int updatedPoints) async {
//     final prefs = await SharedPreferences.getInstance();
//     final userId = prefs.getInt('user_id');

//     if (userId == null) {
//       print("❌ No user ID found");
//       return;
//     }

//     final url = Uri.parse(
//         "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/update_points.php");

//     try {
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({'user_id': userId, 'points': updatedPoints}),
//       );

//       print("POST status: ${response.statusCode}, body: '${response.body}'");

//       if (response.statusCode == 200 && response.body.trim().isNotEmpty) {
//         try {
//           final data = json.decode(response.body);
//           print("✅ ${data['message']}");
//         } catch (e) {
//           print("⚠️ JSON parse failed: $e");
//         }
//       } else {
//         print("⚠️ Empty or invalid response body");
//       }

//       setState(() {
//         userPoints = updatedPoints;
//       });
//     } catch (e) {
//       print("❌ Error updating points: $e");
//     }
//   }

//   void redeem(int cost) {
//     if (userPoints != null && userPoints! >= cost) {
//       final newPoints = userPoints! - cost;
//       _updatePoints(newPoints);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Redeemed successfully!')),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Not enough points.')),
//       );
//     }
//   }

//   Widget rewardCard(String imagePath, String title, String subtitle, int cost) {
//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Row(
//           children: [
//             ClipRRect(
//               borderRadius: BorderRadius.circular(12),
//               child: Image.asset(
//                 imagePath,
//                 width: 100,
//                 height: 100,
//                 fit: BoxFit.cover,
//               ),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title,
//                       style: const TextStyle(
//                           fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 4),
//                   Text(subtitle),
//                   const SizedBox(height: 4),
//                   Text("for $cost points",
//                       style: TextStyle(color: Colors.grey[700])),
//                   const SizedBox(height: 8),
//                   Text("You have: ${userPoints ?? "Loading..."} points"),
//                   const SizedBox(height: 8),
//                   ElevatedButton(
//                     onPressed: (userPoints != null && userPoints! >= cost)
//                         ? () => redeem(cost)
//                         : null,
//                     child: const Text("Redeem Now"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green[700],
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Turn your efforts into rewards!"),
//         backgroundColor: Colors.green[700],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : SingleChildScrollView(
//               child: Column(
//                 children: [
//                   rewardCard(
//                     'assets/image/pizzahut.jpg',
//                     '20% OFF at Pizza Hut',
//                     'Delicious meals await!',
//                     400,
//                   ),
//                   rewardCard(
//                     'assets/image/R.jpg',
//                     'EGP 100 OFF at DeFacto',
//                     'Upgrade your wardrobe!',
//                     750,
//                   ),
//                   rewardCard(
//                     'assets/image/th.jpg',
//                     'EGP 100 OFF at Hyper One',
//                     'Save on groceries!',
//                     10,
//                   ),
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

class ChallengePointsPage extends StatefulWidget {
  @override
  _ChallengePointsPageState createState() => _ChallengePointsPageState();
}

class _ChallengePointsPageState extends State<ChallengePointsPage> {
  int? userPoints;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
    _fetchUserPoints();
  }

  Future<void> _initializeNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings =
        InitializationSettings(android: androidSettings);

    await flutterLocalNotificationsPlugin.initialize(initSettings);
  }

  String _generateCode() {
    const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const numbers = '0123456789';
    final rand = Random();

    String letterPart =
        List.generate(4, (index) => letters[rand.nextInt(letters.length)])
            .join();
    String numberPart =
        List.generate(3, (index) => numbers[rand.nextInt(numbers.length)])
            .join();
    return "$letterPart$numberPart";
  }

  Future<void> _showNotification(String code) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'reward_channel_id',
      'Reward Notifications',
      channelDescription: 'Notification when reward is redeemed',
      importance: Importance.high,
      priority: Priority.high,
    );
    const NotificationDetails notificationDetails =
        NotificationDetails(android: androidDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      '🎁 Reward Redeemed',
      'Your code is: $code',
      notificationDetails,
    );
  }

  Future<void> _fetchUserPoints() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      print("❌ No token found");
      return;
    }

    final url = Uri.parse(
        "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_user_points.php");

    try {
      final response = await http.get(url, headers: {'Authorization': token});
      if (response.statusCode == 200 && response.body.trim().isNotEmpty) {
        final data = json.decode(response.body);
        setState(() {
          userPoints = data['points'];
          isLoading = false;
        });
      } else {
        print("❌ Failed to fetch points");
      }
    } catch (e) {
      print("❌ Error fetching points: $e");
    }
  }

  Future<void> _updatePoints(int updatedPoints) async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('user_id');

    if (userId == null) {
      print("❌ No user ID found");
      return;
    }

    final url = Uri.parse(
        "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/update_points.php");

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'user_id': userId, 'points': updatedPoints}),
      );

      if (response.statusCode == 200 && response.body.trim().isNotEmpty) {
        final data = json.decode(response.body);
        print("✅ ${data['message']}");
      }

      setState(() {
        userPoints = updatedPoints;
      });
    } catch (e) {
      print("❌ Error updating points: $e");
    }
  }

  void redeem(int cost) async {
    if (userPoints != null && userPoints! >= cost) {
      final newPoints = userPoints! - cost;
      _updatePoints(newPoints);

      final code = _generateCode();
      await _showNotification(code);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Redeemed successfully. Code: $code')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ Not enough points.')),
      );
    }
  }

  Widget rewardCard(String imagePath, String title, String subtitle, int cost) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                imagePath,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(subtitle),
                  const SizedBox(height: 4),
                  Text("for $cost points",
                      style: TextStyle(color: Colors.grey[700])),
                  const SizedBox(height: 8),
                  Text("You have: ${userPoints ?? "Loading..."} points"),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: (userPoints != null && userPoints! >= cost)
                        ? () => redeem(cost)
                        : null,
                    child: const Text("Redeem Now"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Turn your efforts into rewards!"),
        backgroundColor: Colors.green[700],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  rewardCard(
                    'assets/image/pizzahut.jpg',
                    '20% OFF at Pizza Hut',
                    'Delicious meals await!',
                    400,
                  ),
                  rewardCard(
                    'assets/image/R.jpg',
                    'EGP 100 OFF at DeFacto',
                    'Upgrade your wardrobe!',
                    750,
                  ),
                  rewardCard(
                    'assets/image/th.jpg',
                    'EGP 100 OFF at Hyper One',
                    'Save on groceries!',
                    10,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }
}
