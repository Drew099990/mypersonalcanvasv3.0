import "package:flutter/material.dart";
import 'package:url_launcher/url_launcher.dart';
import "package:firebase_database/firebase_database.dart";

class Contact extends StatefulWidget {
  const Contact({super.key});

  @override
  State<Contact> createState() => _WaitlistState();
}

class _WaitlistState extends State<Contact> {
  bool submitted = false;

  final emailController = TextEditingController();
  final messageController = TextEditingController();

  void _handleSubmit() {
    DatabaseReference databaseRef = FirebaseDatabase.instance.ref(
      "Sleepypanda/contact_messages",
    );

    String email = emailController.text.trim();
    String message = messageController.text.trim();

    if (email.isNotEmpty && message.isNotEmpty) {
      databaseRef
          .push()
          .set({
            "email": email,
            "message": message,
            "timestamp": DateTime.now().toIso8601String(),
            "app": "My Personal Canvas",
          })
          .then((_) {
            setState(() {
              submitted = true;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Message submitted successfully!"),
                ),
              );
            });
          })
          .catchError((error) {
            print("Error submitting message: $error");
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "Get in Touch",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(248, 234, 244, 248),
              Color.fromARGB(255, 220, 243, 226),
            ],
          ),
        ),
        child: ListView(
          children: [
            Container(
              child: Column(
                children: [
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "leave a message below",
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          color: const Color.fromARGB(115, 35, 63, 47),
                        ),
                      ),
                    ),
                  ),
                  Divider(color: const Color.fromARGB(141, 25, 114, 28)),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Container(
                          height: screenHeight * 0.54,
                          width: screenWidth * 0.85,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                              width: 3,
                              color: const Color.fromARGB(87, 7, 41, 20),
                            ),
                          ),
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Center(
                                child: Text(
                                  'Leave a message',
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                    color: Color.fromARGB(189, 8, 63, 37),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 30),
                              const Text(
                                'Email:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextField(
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  hintText: 'your.email@example.com',
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Message:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Expanded(
                                child: TextField(
                                  controller: messageController,
                                  maxLines: null,
                                  expands: true,
                                  textAlignVertical: TextAlignVertical.top,
                                  decoration: const InputDecoration(
                                    border: OutlineInputBorder(),
                                    hintText: 'Write your message here...',
                                    alignLabelWithHint: true,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Submit Button
                      Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: InkWell(
                          onTap: submitted ? null : _handleSubmit,
                          borderRadius: BorderRadius.circular(15),
                          child: Container(
                            height: screenHeight * 0.08,
                            width: screenWidth * 0.60,
                            padding: EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: submitted
                                  ? const Color.fromARGB(172, 26, 126, 71)
                                  : const Color.fromARGB(255, 208, 228, 221),
                              border: Border.all(
                                width: 3,
                                color: const Color.fromARGB(115, 41, 16, 7),
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              submitted ? 'Thanks for reaching out!' : 'Submit',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: submitted
                                    ? const Color.fromARGB(255, 243, 248, 246)
                                    : const Color.fromARGB(174, 41, 16, 7),
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
