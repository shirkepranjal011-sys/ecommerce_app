import 'package:ecommerse_app/providers/auth_provider.dart';
import 'package:ecommerse_app/screens/auth/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await context.read<AuthProvider>().logout();
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (_) => LoginScreen()));
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}