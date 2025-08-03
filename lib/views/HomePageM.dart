
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:my_flutter_app/views/servocontrolpage.dart';
import 'WasteDisposalPage.dart';
import 'signupPage2.dart';
import 'basket_page.dart';
import 'login.dart'; // Make sure this import is correct for your Login screen

class HomePageM extends StatefulWidget {
  final String token;

  const HomePageM({super.key, required this.token});

  @override
  State<HomePageM> createState() => _HomePageMState();
}

class _HomePageMState extends State<HomePageM> {
  String managerName = "";

  static const LatLng destinationLatLng =
      LatLng(29.99316026422081, 31.311442897776715);

  @override
  void initState() {
    super.initState();
    _loadManagerName();
  }

  Future<void> _loadManagerName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      managerName = prefs.getString("username") ?? "Manager";
    });
  }

  Future<void> _signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Login()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cardStyle = BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
    );

    final textStyle =
        const TextStyle(fontWeight: FontWeight.bold, fontSize: 16);

    return Scaffold(
      backgroundColor: const Color(0xFFE8F5E9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar with name and avatar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "ZERO WASTE\nMANAGER",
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
              Text("Welcome back, $managerName",
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),

              // Dashboard cards
              GridView.count(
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
                        MaterialPageRoute(builder: (context) => SignupPage2()),
                      );
                    },
                    child: _buildDashboardCard(
                      icon: Icons.person_add_alt_1,
                      label: "Add Employee",
                      value: "Tap to register staff",
                      textStyle: textStyle,
                      decoration: cardStyle,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ServoControlPage()),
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
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              WasteDisposalPage(token: widget.token),
                        ),
                      );
                    },
                    child: _buildDashboardCard(
                      icon: Icons.data_usage,
                      label: "Waste Records",
                      value: "View disposal history",
                      textStyle: textStyle,
                      decoration: cardStyle,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const Text("Waste Map Overview",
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
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.myapp',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            width: 50,
                            height: 50,
                            point: destinationLatLng,
                            child: const Icon(Icons.location_pin,
                                size: 40, color: Colors.green),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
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
}

