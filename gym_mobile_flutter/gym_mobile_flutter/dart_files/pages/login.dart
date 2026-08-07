import 'package:flutter/material.dart';
import 'package:gym_mobile_app/pages/registration.dart';
import 'selection.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // If you don’t want an AppBar, you can remove it and place the back arrow manually.
      // appBar: AppBar(
      //   // leading: IconButton(
      //   //   icon: const Icon(Icons.arrow_back, color: Colors.black),
      //   //   onPressed: () {
      //   //     Navigator.pop(context); // or handle differently
      //   //   },
      //   // ),
      //   backgroundColor: Colors.white,
      //   elevation: 0,
      // ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              // LOGIN title
              const Text(
                'LOGIN',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.normal,
                  fontFamily: "impact",
                  // color: Colors.brown, // If you prefer a brown tone
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 32),

              // Email TextField
              TextField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  // or use hintText: 'Email'
                  // border: UnderlineInputBorder() // default is underline
                ),
              ),
              const SizedBox(height: 16),

              // Password TextField + Forgot Password
              Row(
                children: [
                  // Expanded for the password field
                  Expanded(
                    child: TextField(
                      controller: _passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: 'Password'),
                    ),
                  ),
                  // "Forgot password?" link
                ],
              ),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  // TODO: Handle forgot password
                },
                child: const Text('Forgot password?'),
              ),
              const SizedBox(height: 32),
              // SIGN IN button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WorkoutSelectionPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('SIGN IN', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),

              // Transition message
              const Text(
                'Your account is now Sport ID. If you’ve signed '
                'into the app before, use the same credentials here.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 24),

              // OR separator
              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.0),
                    child: Text('OR'),
                  ),
                  Expanded(child: Divider(thickness: 1)),
                ],
              ),
              const SizedBox(height: 24),

              // SIGN UP button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const RegistrationPage(),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black),
                  ),
                  child: const Text(
                    'SIGN UP',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
