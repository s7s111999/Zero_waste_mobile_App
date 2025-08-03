import 'package:flutter/material.dart';
import 'basket_page.dart'; // تأكد من استيراد صفحة السلة
import 'profile_page.dart'; // تأكد من استيراد صفحة الملف الشخصي

class EmployeesPage extends StatelessWidget {
  final List<String> employees = [
    "Ahmed Mohamed",
    "Abdel Fattah El-Sisi",
    "Mohamed Hussien",
    "Osama Mohamed",
    "Ayman Mahmud",
    "Saber Gamal",
    "Saad Saeed",
  ];

  EmployeesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Employees'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // الخلفية
          Container(
            decoration: BoxDecoration(
              color: Color.fromRGBO(210, 217, 209, 1), // لون الخلفية
            ),
          ),
          // الشكل المنحني
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.5), // لون خلفية منحنية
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
                color: Colors.green.withOpacity(0.5), // لون خلفية منحنية
                shape: BoxShape.circle,
              ),
            ),
          ),
          // قائمة الموظفين
          Padding(
            padding: EdgeInsets.all(16),
            child: ListView.builder(
              itemCount: employees.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      employees[index],
                      style: TextStyle(fontSize: 18),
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
        items: [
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
              Navigator.pop(context); // العودة إلى الصفحة الرئيسية
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => BasketPage()), // الانتقال إلى صفحة السلة
              );
              break;
            case 2:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilePage()), // الانتقال إلى صفحة الملف الشخصي
              );
              break;
          }
        },
      ),
    );
  }
}