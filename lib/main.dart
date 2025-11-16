import 'package:chatting_app2/screens/chat_screen.dart';
import 'package:chatting_app2/screens/login_screen.dart';
import 'package:chatting_app2/screens/register_screen.dart';
import 'package:chatting_app2/screens/welcome_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import "package:firebase_core/firebase_core.dart";
import 'package:chatting_app2/firebase_options.dart';
import "package:cloud_firestore/cloud_firestore.dart";

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: ("My message app"),
      theme: ThemeData(primarySwatch: Colors.red),
      initialRoute: _auth.currentUser != null
          ? ChattScreen.nameRoute
          : WelcomeScreen.nameRoute,
      routes: {
        WelcomeScreen.nameRoute: (context) => WelcomeScreen(),
        RegisterScreen.nameRoute: (context) => RegisterScreen(),
        LoginScreen.nameRoute: (context) => LoginScreen(),
        ChattScreen.nameRoute: (context) => ChattScreen(),
      },
    );
  }
}
