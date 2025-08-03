// import 'package:flutter/material.dart';

// class help extends StatelessWidget {
//   const help({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final textStyle = Theme.of(context).textTheme;
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.green.shade100,
//         title: const Text("ZERO WASTE MANAGER",
//             style: TextStyle(fontWeight: FontWeight.bold)),
//         actions: const [Icon(Icons.person_outline)],
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text("Welcome to Help Page",
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),

//             // Info Cards Section
//             GridView.count(
//               crossAxisCount: MediaQuery.of(context).size.width > 600 ? 4 : 2,
//               shrinkWrap: true,
//               crossAxisSpacing: 12,
//               mainAxisSpacing: 12,
//               physics: const NeverScrollableScrollPhysics(),
//               children: const [
//                 HelpInfoCard(
//                     icon: Icons.camera_alt,
//                     title: "1. Show Waste",
//                     value: "Detect Type"),
//                 HelpInfoCard(
//                     icon: Icons.qr_code_scanner,
//                     title: "2. Scan QR",
//                     value: "Link to User"),
//                 HelpInfoCard(
//                     icon: Icons.delete,
//                     title: "3. Bin Opens",
//                     value: "Smart Sorting"),
//                 HelpInfoCard(
//                     icon: Icons.redeem,
//                     title: "4. Earn Points",
//                     value: "Leaderboard"),
//               ],
//             ),

//             const SizedBox(height: 24),

//             // Map Overview Placeholder
//             const Text("Process Flow Overview",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 8),
//             Container(
//               height: 180,
//               decoration: BoxDecoration(
//                 color: Colors.green.shade200,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               alignment: Alignment.center,
//               child: const Text("Visual Flow/Map Placeholder",
//                   style: TextStyle(color: Colors.white)),
//             ),

//             const SizedBox(height: 24),

//             // Bar Chart Placeholder
//             const Text("Progress Simulation (7 Steps)",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 8),
//             Container(
//               height: 150,
//               decoration: BoxDecoration(
//                 color: Colors.green.shade50,
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               alignment: Alignment.center,
//               child: const Text("Bar Chart Placeholder",
//                   style: TextStyle(color: Colors.black54)),
//             ),

//             const SizedBox(height: 24),

//             // Quick Actions
//             const Text("Quick Help Actions",
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 12),
//             Wrap(
//               spacing: 12,
//               runSpacing: 12,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: () {},
//                   icon: const Icon(Icons.info_outline),
//                   label: const Text("View Demo"),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () {},
//                   icon: const Icon(Icons.email_outlined),
//                   label: const Text("Contact Support"),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class HelpInfoCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const HelpInfoCard({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 2,
//       shadowColor: Colors.black12,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, size: 36, color: Colors.green.shade700),
//             const SizedBox(height: 12),
//             Text(title,
//                 style:
//                     const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
//             const SizedBox(height: 4),
//             Text(value, style: const TextStyle(color: Colors.black54)),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class help extends StatelessWidget {
  const help({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("Help",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: const [
                HelpStepCard(
                  title: "Scan QR Code",
                  subtitle: "Scan your QR to link the action to your account.",
                  icon: Icons.qr_code,
                  color: Color(0xFFF4E4BA),
                ),
                HelpStepCard(
                  title: "Show Your Waste",
                  subtitle:
                      "Point the camera at your waste. The system will detect its type.",
                  icon: Icons.camera_alt,
                  color: Color(0xFFD7ECD9),
                ),
                HelpStepCard(
                  title: "Bin Will Open",
                  subtitle: "The correct bin opens based on the type of waste.",
                  icon: Icons.delete_outline,
                  color: Color(0xFFFFD8BE),
                ),
                HelpStepCard(
                  title: "Throw Waste",
                  subtitle: "Put the waste into the open bin.",
                  icon: Icons.recycling,
                  color: Color(0xFFC2DFFF),
                ),
                HelpStepCard(
                  title: "Get Points",
                  subtitle:
                      "Points are added to your account. Check the leaderboard!",
                  icon: Icons.emoji_events_outlined,
                  color: Color(0xFFE6D0F6),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: const [
                  Icon(Icons.lightbulb_outline, color: Colors.green),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Tip: Accurate sorting helps the environment and earns you more points!",
                      style: TextStyle(fontSize: 14),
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
}

class HelpStepCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const HelpStepCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width > 600 ? 250 : double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 32, color: Colors.black87),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
