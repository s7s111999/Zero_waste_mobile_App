// import 'package:flutter/material.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';
// import 'dart:developer';

// class qrCode extends StatefulWidget {
//   final String email;

//   const qrCode({super.key, required this.email});

//   @override
//   State<qrCode> createState() => _QrScanPageState();
// }

// class _QrScanPageState extends State<qrCode> {
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//   QRViewController? controller;

//   @override
//   void reassemble() {
//     super.reassemble();
//     if (controller != null) {
//       if (Theme.of(context).platform == TargetPlatform.android) {
//         controller!.pauseCamera();
//       }
//       controller!.resumeCamera();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scan QR Code')),
//       body: Column(
//         children: <Widget>[
//           Expanded(
//             flex: 5,
//             child: QRView(
//               key: qrKey,
//               onQRViewCreated: _onQRViewCreated,
//             ),
//           ),
//           Expanded(
//             flex: 1,
//             child: Center(
//               child: Text('Scan a QR code to log details'),
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   void _onQRViewCreated(QRViewController controller) {
//     this.controller = controller;
//     controller.scannedDataStream.listen((scanData) {
//       controller.pauseCamera();

//       // Print email and number 15556
//       log('Scanned QR Code: ${scanData.code}');
//       log('Email: ${widget.email}');
//       log('Number: 15556');

//       // Optionally show a dialog
//       showDialog(
//         context: context,
//         builder: (context) => AlertDialog(
//           title: const Text("Scan Successful"),
//           content: Text("Email: ${widget.email}\nNumber: 15556"),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context); // Close dialog
//                 Navigator.pop(context); // Go back to Home
//               },
//               child: const Text("OK"),
//             )
//           ],
//         ),
//       );
//     });
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// class qrCode extends StatefulWidget {
//   final String email;

//   const qrCode({super.key, required this.email});

//   @override
//   State<qrCode> createState() => _qrCodeState();
// }

// class _qrCodeState extends State<qrCode> {
//   bool _scanned = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scan QR Code')),
//       body: Stack(
//         children: [
//           MobileScanner(
//             controller: MobileScannerController(
//               facing: CameraFacing.back,
//               detectionSpeed: DetectionSpeed.normal,
//             ),
//             onDetect: (BarcodeCapture capture) {
//               if (!_scanned && capture.barcodes.isNotEmpty) {
//                 final Barcode barcode = capture.barcodes.first;
//                 final String? code = barcode.rawValue;

//                 if (code != null) {
//                   setState(() {
//                     _scanned = true;
//                   });

//                   debugPrint('Scanned QR Code: $code');
//                   debugPrint('Email: ${widget.email}');
//                   debugPrint('Number: 15556');

//                   showDialog(
//                     context: context,
//                     builder: (context) => AlertDialog(
//                       title: const Text("Scan Successful"),
//                       content: Text(
//                           "Email: ${widget.email}\nNumber: 15556\nCode: $code"),
//                       actions: [
//                         TextButton(
//                           onPressed: () {
//                             Navigator.pop(context); // Close dialog
//                             Navigator.pop(context); // Go back
//                           },
//                           child: const Text("OK"),
//                         )
//                       ],
//                     ),
//                   );
//                 }
//               }
//             },
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Container(
//               padding: const EdgeInsets.all(16),
//               color: Colors.black54,
//               child: const Text(
//                 'Scan a QR code to log details',
//                 style: TextStyle(color: Colors.white, fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// class qrCode extends StatefulWidget {
//   final String email;

//   const qrCode({super.key, required this.email});

//   @override
//   State<qrCode> createState() => _qrCodeState();
// }

// class _qrCodeState extends State<qrCode> {
//   bool _scanned = false;
//   String? _scannedNumber;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scan QR Code')),
//       body: Stack(
//         children: [
//           MobileScanner(
//             controller: MobileScannerController(
//               facing: CameraFacing.back,
//               detectionSpeed: DetectionSpeed.normal,
//             ),
//             onDetect: (BarcodeCapture capture) {
//               if (!_scanned && capture.barcodes.isNotEmpty) {
//                 final Barcode barcode = capture.barcodes.first;
//                 final String? code = barcode.rawValue;

//                 if (code != null) {
//                   setState(() {
//                     _scanned = true;
//                     // Extract the number from the QR code string if needed
//                     // For example, if the QR code contains a string like "number: 12345"
//                     _scannedNumber = _extractNumberFromCode(code);
//                   });

//                   debugPrint('Scanned QR Code: $code');
//                   debugPrint('Email: ${widget.email}');
//                   debugPrint('Number from QR Code: $_scannedNumber');

//                   showDialog(
//                     context: context,
//                     builder: (context) => AlertDialog(
//                       title: const Text("Scan Successful"),
//                       content: Text(
//                           "Email: ${widget.email}\nNumber: $_scannedNumber\nCode: $code"),
//                       actions: [
//                         TextButton(
//                           onPressed: () {
//                             Navigator.pop(context); // Close dialog
//                             Navigator.pop(context); // Go back
//                           },
//                           child: const Text("OK"),
//                         )
//                       ],
//                     ),
//                   );
//                 }
//               }
//             },
//           ),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: Container(
//               padding: const EdgeInsets.all(16),
//               color: Colors.black54,
//               child: const Text(
//                 'Scan a QR code to log details',
//                 style: TextStyle(color: Colors.white, fontSize: 16),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Function to extract the number from the QR code string (example)
//   String _extractNumberFromCode(String code) {
//     // Example: Assuming QR code format is "number: 12345"
//     final regex = RegExp(r'number:\s*(\d+)');
//     final match = regex.firstMatch(code);
//     if (match != null) {
//       return match.group(1) ?? 'Unknown';
//     }
//     return 'Unknown'; // Default value if number is not found
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';
import 'StopOnlyPage.dart'; // Import your StopOnlyPage here

class qrCode extends StatefulWidget {
  final String jwtToken;

  final dynamic loggedInUserName;

  final dynamic loggedInUserId;

  const qrCode({
    super.key,
    required this.jwtToken,
    required this.loggedInUserName,
    required this.loggedInUserId,
  });

  @override
  State<qrCode> createState() => _qrCodeState();
}

class _qrCodeState extends State<qrCode> {
  bool _scanned = false;

  static const String toggleURL =
      "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/toggle_throwing.php";

  Future<void> startThrowingAndNavigate() async {
    try {
      final response = await http.post(
        Uri.parse(toggleURL),
        headers: {
          "Authorization": "Bearer ${widget.jwtToken}",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        debugPrint("✅ Throwing started. Navigating to StopOnlyPage");

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => StopOnlyPage( jwtToken: widget.jwtToken,
      loggedInUserName: widget.loggedInUserName,
      loggedInUserId: widget.loggedInUserId,),
          ),
        );
      } else {
        debugPrint("❌ Failed to start throwing: ${response.body}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("❌ Failed to start throwing: ${response.body}")),
        );
        setState(() => _scanned = false);
      }
    } catch (e) {
      debugPrint("❌ Error starting throwing: $e");
      ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Error starting throwing")));
      setState(() => _scanned = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR Code')),
      body: Stack(
        children: [
          MobileScanner(
            controller: MobileScannerController(
              facing: CameraFacing.back,
              detectionSpeed: DetectionSpeed.normal,
            ),
            onDetect: (BarcodeCapture capture) {
              if (!_scanned && capture.barcodes.isNotEmpty) {
                final Barcode barcode = capture.barcodes.first;
                final String? code = barcode.rawValue;

                if (code != null && code.contains('5441')) {
                  setState(() => _scanned = true);
                  debugPrint('✅ QR matched 5441');

                  startThrowingAndNavigate();
                } else {
                  debugPrint('❌ QR does not match 5441');
                }
              }
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(16),
              color: Colors.black54,
              child: const Text(
                'Scan a QR code to start the session',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
