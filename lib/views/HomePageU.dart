// import 'package:flutter/material.dart';
// import 'package:my_flutter_app/views/StartStopPage.dart';
// import 'package:my_flutter_app/views/map_page.dart';
// import 'basket_page.dart';
// import 'customers_page.dart';
// import 'help.dart';
// import 'profile_page.dart';
// import 'package:my_flutter_app/views/ChallengePointsPage.dart';
// import 'package:my_flutter_app/views/qrCode.dart';

// class HomePageU extends StatelessWidget {
//   final String jwtToken;
//   final String loggedInUserName;
//   final String loggedInUserId; // 👈 Add this

//   const HomePageU({
//     super.key,
//     required this.jwtToken,
//     required this.loggedInUserName,
//     required this.loggedInUserId, // 👈 Add this
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Stack(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               color: Color.fromRGBO(210, 217, 209, 1),
//             ),
//           ),
//           Positioned(
//             top: -100,
//             left: -100,
//             child: Container(
//               width: 300,
//               height: 300,
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.5),
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ),
//           Positioned(
//             bottom: -100,
//             right: -100,
//             child: Container(
//               width: 300,
//               height: 300,
//               decoration: BoxDecoration(
//                 color: Colors.green.withOpacity(0.5),
//                 shape: BoxShape.circle,
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => ChallengePointsPage(),
//                         ),
//                       );
//                     },
//                     child: Card(
//                       color: const Color.fromRGBO(210, 217, 209, 1),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               "Get Refund",
//                               style: TextStyle(
//                                   fontSize: 20, fontWeight: FontWeight.bold),
//                             ),
//                             Image.asset("assets/image/image 10.png")
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (context) => CustomersPage(
//                             loggedInUserName: loggedInUserName,
//                             loggedInUserId: loggedInUserId, // ✅ Pass ID
//                           ),
//                           // builder: (context) => map_page(),
//                         ),
//                       );
//                     },
//                     child: Card(
//                       color: const Color.fromRGBO(210, 217, 209, 1),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               "Leaderboard",
//                               style: TextStyle(
//                                   fontSize: 20, fontWeight: FontWeight.bold),
//                             ),
//                             Image.asset("assets/image/image 11.png")
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 StartStopPage(jwtToken: jwtToken),
//                           )

//                           // builder: (context) =>
//                           //     qrCode(email: loggedInUserName)),
//                           // builder: (context) =>
//                           //     qrCode(email: loggedInUserName)),

//                           );
//                     },
//                     child: Card(
//                       color: const Color.fromRGBO(210, 217, 209, 1),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             const Text(
//                               "Throw Now",
//                               style: TextStyle(
//                                   fontSize: 20, fontWeight: FontWeight.bold),
//                             ),
//                             Image.asset("assets/image/Path_34175.png")
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   Container(
//                     margin: const EdgeInsets.only(top: 20),
//                     padding: const EdgeInsets.all(16),
//                     height: 90,
//                     width: 400,
//                     child: const Card(
//                       elevation: 20.0,
//                       child: Center(
//                         child: Text(
//                           "Fact: About 2.01 billion tons of municipal solid waste is generated globally each year",
//                           textAlign: TextAlign.center,
//                         ),
//                       ),
//                     ),
//                   ),
//                   const Text(
//                     "Challenge Progress: ",
//                     textAlign: TextAlign.left,
//                     style: TextStyle(
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black,
//                     ),
//                   ),
//                   SingleChildScrollView(
//                     scrollDirection: Axis.horizontal,
//                     child: Row(
//                       children: List.generate(3, (index) {
//                         final imagePaths = [
//                           'assets/image/aaaa.png',
//                           'assets/image/image.png',
//                           'assets/image/image2.png',
//                         ];

//                         final titles = [
//                           "Recycle 1 kilo of plastic",
//                           "Recycle batteries responsibly",
//                           "Earn rewards by sorting trash"
//                         ];

//                         return Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 10),
//                           width: MediaQuery.of(context).size.width * 0.6,
//                           height: 250,
//                           child: Card(
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(15),
//                             ),
//                             clipBehavior: Clip.antiAlias,
//                             elevation: 5,
//                             child: Stack(
//                               fit: StackFit.expand,
//                               children: [
//                                 Image.asset(
//                                   imagePaths[index],
//                                   fit: BoxFit.cover,
//                                 ),
//                                 Container(
//                                   alignment: Alignment.bottomLeft,
//                                   padding: const EdgeInsets.all(12),
//                                   decoration: BoxDecoration(
//                                     gradient: LinearGradient(
//                                       colors: [
//                                         Colors.transparent,
//                                         Colors.black.withOpacity(0.7),
//                                       ],
//                                       begin: Alignment.topCenter,
//                                       end: Alignment.bottomCenter,
//                                     ),
//                                   ),
//                                   child: Text(
//                                     titles[index],
//                                     style: const TextStyle(
//                                       color: Colors.white,
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         backgroundColor: Colors.green,
//         selectedItemColor: Colors.white,
//         unselectedItemColor: Colors.white70,
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home),
//             label: 'Home',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.shopping_basket_outlined),
//             label: 'Basket',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.person),
//             label: 'Profile',
//           ),
//         ],
//         onTap: (index) {
//           switch (index) {
//             case 0:
//               break;
//             case 1:
//               Navigator.push(
//                 context,
//                 // MaterialPageRoute(builder: (context) => map_page()),
//                 // MaterialPageRoute(builder: (context) => help()),
//                 MaterialPageRoute(builder: (context) => BasketPage()),
//               );
//               break;
//             case 2:
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => ProfilePage()),
//               );
//               break;
//           }
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:my_flutter_app/views/map_page.dart';
import 'basket_page.dart';
import 'customers_page.dart';
import 'help.dart';
import 'profile_page.dart';
import 'package:my_flutter_app/views/ChallengePointsPage.dart';
import 'package:my_flutter_app/views/qrCode.dart';

class HomePageU extends StatelessWidget {
  final String jwtToken;
  final String loggedInUserName;
  final String loggedInUserId; // 👈 Add this

  const HomePageU({
    super.key,
    required this.jwtToken,
    required this.loggedInUserName,
    required this.loggedInUserId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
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
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setInt('user_id',
                          int.parse(loggedInUserId)); // ✅ Save user ID
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChallengePointsPage(),
                        ),
                      );
                    },
                    child: Card(
                      color: const Color.fromRGBO(210, 217, 209, 1),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Get Refund",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            // Image.asset("assets/image/image 10.png")
                          ],
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CustomersPage(
                            loggedInUserName: loggedInUserName,
                            loggedInUserId: loggedInUserId,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      color: const Color.fromRGBO(210, 217, 209, 1),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Leaderboard",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            // Image.asset("assets/image/image 11.png")
                          ],
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => qrCode(
                            jwtToken: jwtToken,
                            loggedInUserName: loggedInUserName,
                            loggedInUserId: loggedInUserId,
                          ),
                        ),
                      );
                    },
                    child: Card(
                      color: const Color.fromRGBO(210, 217, 209, 1),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Throw Now",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            // Image.asset("assets/image/Path_34175.png")
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 20),
                    padding: const EdgeInsets.all(16),
                    height: 90,
                    width: 400,
                    child: const Card(
                      elevation: 20.0,
                      child: Center(
                        child: Text(
                          "Fact: About 2.01 billion tons of municipal solid waste is generated globally each year",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  const Text(
                    "Challenge Progress: ",
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(3, (index) {
                        final imagePaths = [
                          'assets/image/aaaa.png',
                          'assets/image/image.png',
                          'assets/image/image2.png',
                        ];

                        final titles = [
                          "Recycle 1 kilo of plastic",
                          "Recycle batteries responsibly",
                          "Earn rewards by sorting trash"
                        ];

                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          width: MediaQuery.of(context).size.width * 0.6,
                          height: 250,
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            clipBehavior: Clip.antiAlias,
                            elevation: 5,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.asset(
                                  imagePaths[index],
                                  fit: BoxFit.cover,
                                ),
                                Container(
                                  alignment: Alignment.bottomLeft,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        Colors.black.withOpacity(0.7),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                  child: Text(
                                    titles[index],
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.green,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_basket_outlined),
            label: 'Basket',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        onTap: (index) {
          switch (index) {
            case 0:
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BasketPage()),
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilePage()),
              );
              break;
          }
        },
      ),
    );
  }
}
