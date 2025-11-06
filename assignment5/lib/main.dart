import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
      ),

      // BODY
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.orangeAccent,
            child: CircleAvatar(
              radius: 48,
              backgroundImage: AssetImage('images/kevin.jpeg'),
            ),
          ),

          const SizedBox(height: 10),
          const Text(
            "Mohamed Hassan Ali",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text("612102070", style: TextStyle(color: Colors.grey)),
          const Text(
            "Mohamedhassandahir9@gmail.com",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),

          // MENU LIST
          Expanded(
            child: ListView(
              children: const [
                ListTile(
                  leading: Icon(Icons.history, color: Colors.orange),
                  title: Text("Order History"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                ListTile(
                  leading: Icon(Icons.location_on, color: Colors.orange),
                  title: Text("Shipping Address"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                ListTile(
                  leading: Icon(Icons.add_box, color: Colors.orange),
                  title: Text("Create Request"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                ListTile(
                  leading: Icon(Icons.lock, color: Colors.orange),
                  title: Text("Privacy Policy"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                ListTile(
                  leading: Icon(Icons.settings, color: Colors.orange),
                  title: Text("Settings"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.orange),
                  title: Text("Log out"),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                ),
              ],
            ),
          ),
        ],
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        currentIndex: 4, // Profile tab selected
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: "Categories",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
