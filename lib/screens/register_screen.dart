import 'package:chatting_app2/screens/chat_screen.dart';
import 'package:chatting_app2/widgets/my_button.dart';
import 'package:flutter/material.dart';
import "package:firebase_auth/firebase_auth.dart";

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  static String get nameRoute => '/register';
  @override
  State<RegisterScreen> createState() => _RegisterScreen();
}

class _RegisterScreen extends State<RegisterScreen> {
  final _firebaseAuth = FirebaseAuth.instance;

  late String email;
  late String password;
  bool _isObScure = true;
  bool loading = false;
  late String name;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(height: 150, child: Image.asset("images/logo.png")),
            Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: loading
                    ? CircularProgressIndicator(strokeWidth: 1)
                    : null,
              ),
            ),
            SizedBox(height: 10),
            TextField(
              onChanged: (value) {
                setState(() {
                  name = value;
                });
              },
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(
                  vertical: 17,
                  horizontal: 15,
                ),
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                hintText: "Enter Your name",
                labelText: "name",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange, width: 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.emailAddress,
              textAlign: TextAlign.center,
              onChanged: (value) {
                setState(() {
                  email = value;
                });
              },
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.email),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                hintText: "Enter your email ",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 17,
                  horizontal: 15,
                ),
                labelText: "email",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange, width: 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 9),
            TextField(
              obscureText: _isObScure ? true : false,
              textAlign: TextAlign.center,
              onChanged: (value) {
                setState(() {
                  password = value;
                });
              },

              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _isObScure = _isObScure ? false : true;
                    });
                  },
                  icon: _isObScure
                      ? Icon(Icons.visibility)
                      : Icon(Icons.visibility_off),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                prefixIcon: Icon(Icons.password),
                hintText: "Enter your password ",
                contentPadding: EdgeInsets.symmetric(
                  vertical: 17,
                  horizontal: 15,
                ),
                labelText: "password",
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.orange, width: 1),
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            SizedBox(height: 10),
            MyButton(
              textButton: "register",
              color: Colors.blue[800],
              onPressed: () async {
                try {
                  setState(() {
                    loading = true;
                  });
                  final newUser = await _firebaseAuth
                      .createUserWithEmailAndPassword(
                        email: email,
                        password: password,
                      );
                  if (newUser.user != null) {
                    await newUser.user!.updateDisplayName(name);
                    await newUser.user!.reload();
                  }
                  Navigator.pushNamed(context, ChattScreen.nameRoute);
                } catch (error) {
                  print(error);
                } finally {
                  setState(() {
                    loading = false;
                  });
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
