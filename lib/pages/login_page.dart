import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_page.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _user = TextEditingController();
  final TextEditingController _pass = TextEditingController();

  LoginPage({super.key});

  void login(BuildContext context) async {
    String username = _user.text.trim();
  String password = _pass.text.trim();
    if (_user.text == 'admin' && _pass.text == 'admin') {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      prefs.setBool('isLoggedIn', true);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Invalid credentials')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Login')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _user, decoration: InputDecoration(labelText: 'Username')),
            TextField(controller: _pass, obscureText: true, decoration: InputDecoration(labelText: 'Password')),
            ElevatedButton(onPressed: () => login(context), child: Text('Login')),
          ],
        ),
      ),
    );
  }
}
