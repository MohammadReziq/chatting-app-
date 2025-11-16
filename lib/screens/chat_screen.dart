import 'package:chatting_app2/screens/welcome_screen.dart';
import 'package:flutter/material.dart';
import "package:firebase_auth/firebase_auth.dart";
import "package:cloud_firestore/cloud_firestore.dart";

class ChattScreen extends StatefulWidget {
  static String get nameRoute => '/chat';
  const ChattScreen({super.key});

  @override
  State<ChattScreen> createState() => _ChattScreenState();
}

class _ChattScreenState extends State<ChattScreen> {
  final firestore = FirebaseFirestore.instance;
  late List messages = [];
  String? text;
  final _auth = FirebaseAuth.instance;
  late User signedInUser;
  final TextEditingController messageController = TextEditingController();
  late String message;
  late String senderMessage;
  @override
  void initState() {
    super.initState();
    getCurrentUser();
  }

  Future<void> sendMessage() async {
    await FirebaseFirestore.instance.collection("messages").add({
      'sender': signedInUser.email,
      "text": text,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }

  void getCurrentUser() {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        signedInUser = user;
        print(signedInUser.email);
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.yellow[900],
        title: Row(
          children: [
            Image.asset("images/logo.png", height: 25),
            SizedBox(width: 10),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: "MessageMe"),
                  WidgetSpan(
                    child: Transform.translate(
                      offset: const Offset(0, 4),
                      child: Text(
                        " ${signedInUser.displayName ?? ""}",
                        style: TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: Text("confirm"),
                    content: Text("Are you sure for sigout"),
                    actions: [
                      TextButton(
                        onPressed: () {
                          _auth.signOut();
                          Navigator.of(context).pop();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("sign out succesffully"),
                              duration: Duration(seconds: 1),
                            ),
                          );
                          Navigator.pushReplacementNamed(
                            context,
                            WelcomeScreen.nameRoute,
                          );
                        },
                        child: Text("yes"),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text("NO"),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.close),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StreamBuilder<QuerySnapshot>(
              stream: firestore
                  .collection("messages")
                  .orderBy("timestamp", descending: false)
                  .snapshots(),
              builder: (context, snpashot) {
                List<Widget> messageWidgets = [];
                if (!snpashot.hasData) {
                  return Center(
                    child: CircularProgressIndicator(
                      backgroundColor: Colors.blue,
                    ),
                  );
                }
                final messages = snpashot.data!.docs;
                for (int i = 0; i < messages.length; i++) {
                  message = messages[i].get('text');
                  senderMessage = messages[i].get('sender');

                  final messageWidget = MessageLine(
                    senderMessage: senderMessage,
                    message: message,
                    signedInUser: signedInUser.email,
                  );
                  messageWidgets.add(messageWidget);
                }
                return Expanded(
                  child: ListView(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    children: messageWidgets,
                  ),
                );
              },
            ),
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: Colors.black, width: 2)),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: TextField(
                      controller: messageController,
                      onChanged: (value) {
                        setState(() {
                          text = value;
                        });
                      },
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 17,
                          horizontal: 15,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.orange,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(
                            color: Colors.orange[900]!,
                            width: 3,
                          ),
                        ),
                        hintText: "Enter your message",
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: TextButton(
                      onPressed: messageController.text.length == 0
                          ? null
                          : () {
                              try {
                                if (text != null) {
                                  sendMessage();
                                }
                              } catch (e) {
                                print(e);
                              }
                              messageController.clear();
                            },
                      child: Text(
                        "Send",
                        style: messageController.text.length == 0
                            ? TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[800],
                              )
                            : TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue[900],
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MessageLine extends StatelessWidget {
  final message;
  final senderMessage;
  final signedInUser;
  const MessageLine({
    super.key,
    required this.message,
    required this.senderMessage,
    required this.signedInUser,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: senderMessage == signedInUser
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Text(
            " $senderMessage",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 10, color: Colors.orange[700]),
          ),
          Material(
            borderRadius: senderMessage == signedInUser
                ? BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  )
                : BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                    topRight: Radius.circular(10),
                  ),
            color: senderMessage == signedInUser
                ? Colors.blue[700]
                : Colors.white,
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 5.0,
                horizontal: 10,
              ),
              child: Text(
                "$message ",
                style: TextStyle(
                  fontSize: 15,
                  color: senderMessage == signedInUser
                      ? Colors.white
                      : Colors.black,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
