import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'basket_page.dart';
import 'profile_page.dart';

class CustomersPage extends StatefulWidget {
  final String loggedInUserName;
  final String loggedInUserId;

  CustomersPage({
    super.key,
    required this.loggedInUserName,
    required this.loggedInUserId,
  });

  @override
  _CustomersPageState createState() => _CustomersPageState();
}

class _CustomersPageState extends State<CustomersPage> {
  List<dynamic> leaderboard = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    print(
        'Logged In User ID in CustomersPage (initState): ${widget.loggedInUserId}');
    fetchLeaderboard();
  }

  Future<void> fetchLeaderboard() async {
    final url = Uri.parse(
        'http://zerowaste-cgdtdqhpcuhxceb2.uaenorth-01.azurewebsites.net/leaderboard.php');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          leaderboard = data['leaderboard'];
          isLoading = false;
          print('Leaderboard Data (first 3): ${leaderboard.take(3).toList()}');
        });
      } else {
        print(
            'Failed to load leaderboard. Status Code: ${response.statusCode}');
        throw Exception('Failed to load leaderboard');
      }
    } catch (e) {
      print('Error fetching leaderboard: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    print(
        'Logged In User ID in CustomersPage (build): ${widget.loggedInUserId}');
    return Scaffold(
      appBar: AppBar(
        title: Text('Leadeboard'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Color.fromRGBO(210, 217, 209, 1),
            ),
          ),
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
            ),
          ),
          isLoading
              ? Center(child: CircularProgressIndicator())
              : Padding(
                  padding: EdgeInsets.all(16),
                  child: ListView.builder(
                    itemCount: leaderboard.length,
                    itemBuilder: (context, index) {
                      final user = leaderboard[index];
                      final isCurrentUser =
                          user['user_id'].toString() == widget.loggedInUserId;
                      print(user['user_id']);

                      final userName = user['name'] ?? 'Unknown';
                      final userPoints = user['points']?.toString() ?? '0';

                      return Card(
                        color: isCurrentUser ? Colors.green[100] : Colors.white,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                userName,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: isCurrentUser
                                      ? Colors.black
                                      : Colors.grey[800],
                                ),
                              ),
                              Text(
                                "$userPoints pts",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[700],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.green,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_basket_outlined), label: 'Basket'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pop(context);
              break;
            case 1:
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => BasketPage()));
              break;
            case 2:
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => ProfilePage()));
              break;
          }
        },
      ),
    );
  }
}
