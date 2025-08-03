// import 'dart:async';
// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class ServoControlPage extends StatefulWidget {
//   @override
//   _ServoControlPageState createState() => _ServoControlPageState();
// }

// class _ServoControlPageState extends State<ServoControlPage> {
//   final Map<String, bool> _servoStates = {
//     'Plastic': false,
//     'Metal': false,
//     'Glass': false,
//     'Paper': false,
//   };

//   final Map<String, Timer?> _servoTimers = {
//     'Plastic': null,
//     'Metal': null,
//     'Glass': null,
//     'Paper': null,
//   };

//   final String apiUrl =
//       "http://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/control-servo.php";

//   Future<void> _sendServoCommand(String label, bool isOpening) async {
//     final String command =
//         ' ${isOpening ? "open" : "close"}-${label.toLowerCase()}';

//     final response = await http.post(
//       Uri.parse(apiUrl),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({'command': command}),
//     );

//     if (response.statusCode == 200) {
//       print('✅ Sent: $command');
//     } else {
//       print('❌ Failed to send command: ${response.statusCode}');
//     }
//   }

//   Future<void> _toggleServo(String label) async {
//     bool isOpening = !_servoStates[label]!;

//     await _sendServoCommand(label, isOpening);

//     setState(() {
//       _servoStates[label] = isOpening;
//     });

//     if (isOpening) {
//       // Cancel any existing timer
//       _servoTimers[label]?.cancel();

//       // Set new 1-minute timer to auto-close
//       _servoTimers[label] = Timer(Duration(minutes: 1), () async {
//         await _sendServoCommand(label, false);
//         setState(() {
//           _servoStates[label] = false;
//         });
//         print('⏱️ Auto-closed $label after 1 minute');
//       });
//     } else {
//       // Cancel the timer if manually closed
//       _servoTimers[label]?.cancel();
//       _servoTimers[label] = null;
//     }
//   }

//   Widget _buildServoCard(String label) {
//     bool isOpen = _servoStates[label]!;

//     return Container(
//       width: 160,
//       height: 120,
//       margin: EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.green, width: 2),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: () => _toggleServo(label),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               isOpen ? Icons.lock_open : Icons.lock,
//               size: 32,
//               color: Colors.green,
//             ),
//             SizedBox(height: 10),
//             Text(
//               '$label - ${isOpen ? 'Open' : 'Closed'}',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green[900],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     // Cancel all timers when page is destroyed
//     for (var timer in _servoTimers.values) {
//       timer?.cancel();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF1F9F1),
//       appBar: AppBar(
//         title: Text("Servo Motor Controls"),
//         backgroundColor: Colors.green,
//       ),
//       body: Center(
//         child: Wrap(
//           alignment: WrapAlignment.center,
//           children:
//               _servoStates.keys.map((type) => _buildServoCard(type)).toList(),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class ServoControlPage extends StatefulWidget {
//   @override
//   _ServoControlPageState createState() => _ServoControlPageState();
// }

// class _ServoControlPageState extends State<ServoControlPage> {
//   final Map<String, bool> _servoStates = {
//     'Plastic': false,
//     'Metal': false,
//     'Glass': false,
//     'Paper': false,
//   };

//   final Map<String, Timer?> _servoTimers = {
//     'Plastic': null,
//     'Metal': null,
//     'Glass': null,
//     'Paper': null,
//   };

//   final String apiUrl =
//       "http://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/control-servo.php";

//   bool _showOverlay = true;

//   void _onManualOverridePressed() {
//     print("🛑 Manual Override button pressed");
//     setState(() {
//       _showOverlay = false;
//     });
//   }

//   Future<void> _sendServoCommand(String label, bool isOpening) async {
//     final String command =
//         ' ${isOpening ? "open" : "close"}-${label.toLowerCase()}';

//     final response = await http.post(
//       Uri.parse(apiUrl),
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({'command': command}),
//     );

//     if (response.statusCode == 200) {
//       print('✅ Sent: $command');
//     } else {
//       print('❌ Failed to send command: ${response.statusCode}');
//     }
//   }

//   Future<void> _toggleServo(String label) async {
//     bool isOpening = !_servoStates[label]!;

//     await _sendServoCommand(label, isOpening);

//     setState(() {
//       _servoStates[label] = isOpening;
//     });

//     if (isOpening) {
//       _servoTimers[label]?.cancel();

//       _servoTimers[label] = Timer(Duration(minutes: 1), () async {
//         await _sendServoCommand(label, false);
//         setState(() {
//           _servoStates[label] = false;
//         });
//         print('⏱️ Auto-closed $label after 1 minute');
//       });
//     } else {
//       _servoTimers[label]?.cancel();
//       _servoTimers[label] = null;
//     }
//   }

//   Widget _buildServoCard(String label) {
//     bool isOpen = _servoStates[label]!;

//     return Container(
//       width: 160,
//       height: 120,
//       margin: EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.green, width: 2),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: () => _toggleServo(label),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               isOpen ? Icons.lock_open : Icons.lock,
//               size: 32,
//               color: Colors.green,
//             ),
//             SizedBox(height: 10),
//             Text(
//               '$label - ${isOpen ? 'Open' : 'Closed'}',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green[900],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     for (var timer in _servoTimers.values) {
//       timer?.cancel();
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Color(0xFFF1F9F1),
//       appBar: AppBar(
//         title: Text("Servo Motor Controls"),
//         backgroundColor: Colors.green,
//       ),
//       body: Stack(
//         children: [
//           Center(
//             child: Wrap(
//               alignment: WrapAlignment.center,
//               children: _servoStates.keys
//                   .map((type) => _buildServoCard(type))
//                   .toList(),
//             ),
//           ),
//           if (_showOverlay)
//             Container(
//               color: Colors.black.withOpacity(0.6),
//               child: Center(
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                     padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
//                   ),
//                   onPressed: _onManualOverridePressed,
//                   child: Text(
//                     "Manual Override",
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ServoControlPage extends StatefulWidget {
  @override
  _ServoControlPageState createState() => _ServoControlPageState();
}

class _ServoControlPageState extends State<ServoControlPage> {
  final Map<String, bool> _servoStates = {
    'Plastic': false,
    'Metal': false,
    'Glass': false,
    'Paper': false,
  };

  final Map<String, Timer?> _servoTimers = {
    'Plastic': null,
    'Metal': null,
    'Glass': null,
    'Paper': null,
  };

  final String apiUrl =
      "http://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/control-servo.php";

  bool _manualOverrideActive = false;

  Future<void> _sendCommand(String command) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({'command': command}),
    );

    if (response.statusCode == 200) {
      print('✅ Sent: $command');
    } else {
      print('❌ Failed to send command: ${response.statusCode}');
    }
  }

  void _onManualOverridePressed() async {
    print("🛑 Manual Override button pressed");
    await _sendCommand("start-manual");
    setState(() {
      _manualOverrideActive = true;
    });
  }

  void _onEndManualOverridePressed() async {
    print("✅ End Manual Override button pressed");
    await _sendCommand("stop-manual");
    setState(() {
      _manualOverrideActive = false;
    });
  }

  Future<void> _sendServoCommand(String label, bool isOpening) async {
    final String command =
        '${isOpening ? "open" : "close"}-${label.toLowerCase()}';
    await _sendCommand(command);
  }

  Future<void> _toggleServo(String label) async {
    bool isOpening = !_servoStates[label]!;

    await _sendServoCommand(label, isOpening);

    setState(() {
      _servoStates[label] = isOpening;
    });

    if (isOpening) {
      _servoTimers[label]?.cancel();

      _servoTimers[label] = Timer(Duration(minutes: 1), () async {
        await _sendServoCommand(label, false);
        setState(() {
          _servoStates[label] = false;
        });
        print('⏱️ Auto-closed $label after 1 minute');
      });
    } else {
      _servoTimers[label]?.cancel();
      _servoTimers[label] = null;
    }
  }

  Widget _buildServoCard(String label) {
    bool isOpen = _servoStates[label]!;

    return Container(
      width: 160,
      height: 120,
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.green, width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: _manualOverrideActive ? () => _toggleServo(label) : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isOpen ? Icons.lock_open : Icons.lock,
              size: 32,
              color: _manualOverrideActive ? Colors.green : Colors.grey,
            ),
            SizedBox(height: 10),
            Text(
              '$label - ${isOpen ? 'Open' : 'Closed'}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: _manualOverrideActive
                    ? Colors.green[900]
                    : Colors.grey[700],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    for (var timer in _servoTimers.values) {
      timer?.cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF1F9F1),
      appBar: AppBar(
        title: Text("Servo Motor Controls"),
        backgroundColor: Colors.green,
      ),
      body: Stack(
        children: [
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              children: _servoStates.keys
                  .map((type) => _buildServoCard(type))
                  .toList(),
            ),
          ),
          if (!_manualOverrideActive)
            Container(
              color: Colors.black.withOpacity(0.6),
              child: Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  ),
                  onPressed: _onManualOverridePressed,
                  child: Text(
                    "Manual Override",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: _manualOverrideActive
          ? FloatingActionButton.extended(
              onPressed: _onEndManualOverridePressed,
              backgroundColor: Colors.red,
              icon: Icon(Icons.stop),
              label: Text("End Manual Override"),
            )
          : null,
    );
  }
}
