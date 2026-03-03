import 'package:ecommerse_app/providers/auth_provider.dart';
import 'package:ecommerse_app/screens/home/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  final email = TextEditingController();
  final pass = TextEditingController();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Login",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            TextField(controller: email, decoration: InputDecoration(labelText: "Email")),

const SizedBox(height: 20),

            TextField(controller: pass, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
          ElevatedButton(
  onPressed: () async {
    try {
      await context.read<AuthProvider>()
          .login(email.text.trim(), pass.text.trim());

      if (!context.mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomeScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Failed")),
      );
    }
  },
  child: Text("Login"),
)
          ],
        ),
      ),
    );
  }
}