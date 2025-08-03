import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class WasteDisposalPage extends StatefulWidget {
  final String token;

  const WasteDisposalPage({super.key, required this.token});

  @override
  _WasteDisposalPageState createState() => _WasteDisposalPageState();
}

class _WasteDisposalPageState extends State<WasteDisposalPage> {
  List<dynamic> disposalRecords = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchWasteDisposalRecords();
  }

  Future<void> fetchWasteDisposalRecords() async {
    final url = Uri.parse("http://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_waste_disposal.php");

    try {
      final response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer ${widget.token}",
          "Content-Type": "application/json",
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          disposalRecords = data['disposals'];
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Error: ${response.statusCode} - ${response.body}";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Failed to connect: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Waste Disposal Records")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : ListView.builder(
                  itemCount: disposalRecords.length,
                  itemBuilder: (context, index) {
                    final record = disposalRecords[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: ListTile(
                        leading: record['image_path'] != null
                            ? Image.network(
                                record['image_path'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.image_not_supported),
                              )
                            : const Icon(Icons.image_not_supported),
                        title: Text("Disposal ID: ${record['disposal_id'] ?? 'N/A'}"),
                        subtitle: Text("Type: ${record['type'] ?? 'Unknown'}"),
                      ),
                    );
                  },
                ),
    );
  }
}
