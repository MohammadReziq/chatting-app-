import 'package:chatting_app2/screens/login_screen.dart';
import 'package:chatting_app2/screens/register_screen.dart';
import 'package:chatting_app2/widgets/my_button.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  static String get nameRoute => "/";
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              children: [
                Container(height: 180, child: Image.asset('images/logo.png')),
                Text(
                  "Message Me",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w900,
                    color: Color(0xff2e386b),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            MyButton(
              textButton: "Login",
              color: Colors.yellow[900],
              onPressed: () {
                Navigator.pushNamed(context, LoginScreen.nameRoute);
              },
            ),
            MyButton(
              textButton: "Register",
              color: Colors.blue[800],
              onPressed: () {
                Navigator.pushNamed(context, RegisterScreen.nameRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
