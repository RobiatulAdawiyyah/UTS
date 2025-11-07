import 'package:flutter/material.dart';
import 'profil_page.dart';

class DashboardPage extends StatelessWidget {
  final String username;
  DashboardPage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 16),
            Text("Halo, $username 👋",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500)),
            SizedBox(height: 10),
            Image.asset('assets/banner.png', height: 150, fit: BoxFit.cover),
            SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              children: [
                _menuItem(context, Icons.person, "Profil", () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => ProfilPage()));
                }),
                _menuItem(context, Icons.list, "Data", () {}),
                _menuItem(context, Icons.settings, "Pengaturan", () {}),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuItem(BuildContext context, IconData icon, String text, Function() onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.blue),
          SizedBox(height: 8),
          Text(text),
        ],
      ),
    );
  }
}
