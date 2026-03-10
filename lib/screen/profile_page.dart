import 'package:flutter/material.dart';
import 'package:kuis123230007/screen/home_page.dart';

class ProfilePage extends StatelessWidget {
  final String username;

  ProfilePage({required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(username: username),
                ),
              );
            },
          ),
        ],
        title: Text("Profile"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Text(
          "Selamat datang, $username!",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
