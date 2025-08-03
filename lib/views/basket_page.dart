

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart'; // for mapEquals
import 'dart:convert';
import 'dart:async';

void main() {
  runApp(BasketPage());
}

class BasketPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recycling Bins',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Color(0xFFEFEFEF),
      ),
      home: FillLevelPage(),
    );
  }
}

class FillLevelPage extends StatefulWidget {
  @override
  _FillLevelPageState createState() => _FillLevelPageState();
}

class _FillLevelPageState extends State<FillLevelPage> {
  Map<String, int> binLevels = {};
  late Timer _timer;

  Future<void> fetchFillLevels() async {
    final url = Uri.parse(
        "https://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/get_bins.php");

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data.containsKey('bins') && data['bins'] is List) {
          Map<String, int> levels = {};
          for (var bin in data['bins']) {
            String type = bin['type']?.toString().toLowerCase() ?? 'unknown';
            int fill = 0;
            if (bin['fill_level'] != null) {
              try {
                fill = int.parse(bin['fill_level'].toString());
              } catch (e) {
                fill = 0;
              }
            }
            levels[type] = fill;
          }

          // Only update UI if values changed
          if (!mapEquals(binLevels, levels)) {
            setState(() {
              binLevels = levels;
            });
          }
        }
      }
    } catch (e) {
      print('Error fetching data: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    fetchFillLevels();
    _timer = Timer.periodic(Duration(seconds: 5), (Timer t) {
      fetchFillLevels();
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recycling Bins'),
        backgroundColor: Colors.green,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (binLevels.isEmpty)
                Expanded(child: Center(child: CircularProgressIndicator()))
              else
                Expanded(child: Basket(binLevels: binLevels)),
            ],
          ),
        ),
      ),
    );
  }
}

class Basket extends StatelessWidget {
  final Map<String, int> binLevels;
  final double maxHeightCm = 50.0;
  final double displayHeight = 120.0;

  Basket({required this.binLevels});

  @override
  Widget build(BuildContext context) {
    final labels = ["plastic", "glass", "metal", "paper"];

    return SingleChildScrollView(
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
        children: labels.map((label) {
          int fillLevel = binLevels[label] ?? 0;
          return buildRecyclingItem(label, fillLevel);
        }).toList(),
      ),
    );
  }

  Widget buildRecyclingItem(String label, int fillLevelRaw) {
    double fillLevelCm = fillLevelRaw.toDouble();

    if (fillLevelCm > maxHeightCm) {
      fillLevelCm = maxHeightCm;
    }

    double fillHeight = (fillLevelCm / maxHeightCm) * displayHeight;

    Color fillColor;
    if (fillLevelCm >= 45) {
      fillColor = Colors.red;
    } else if (fillLevelCm >= 30) {
      fillColor = Colors.orange;
    } else {
      fillColor = Colors.green;
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 80,
          height: displayHeight,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 2),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (index) {
                  return Container(
                    width: 8,
                    height: double.infinity,
                    color: Colors.black12,
                  );
                }),
              ),
              Positioned(
                bottom: 0,
                child: Container(
                  width: 80,
                  height: fillHeight,
                  decoration: BoxDecoration(
                    color: fillColor.withOpacity(0.7),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(2),
                      bottomRight: Radius.circular(2),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Text(
          label[0].toUpperCase() + label.substring(1),
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        Text(
          '${fillLevelCm.toStringAsFixed(1)} cm',
          style: TextStyle(fontSize: 13, color: Colors.grey[700]),
        ),
      ],
    );
  }
}
