import 'package:flutter/material.dart';

class ProfilPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profil Saya")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/avatar.jpg'),
              ),
              SizedBox(height: 20),
              Text("Nama: Robiatul Adawiyyah",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text("NIM: 24670075"),
              Text("Email: biah@email.com"),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Prodi: Informatika"),
                  SizedBox(width: 15),
                  Text("Semester: 5"),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Kembali ke Dashboard"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
