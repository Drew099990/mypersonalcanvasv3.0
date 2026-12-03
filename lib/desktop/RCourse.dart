import "package:flutter/material.dart";
import "package:firebase_core/firebase_core.dart";
import "package:firebase_database/firebase_database.dart";

import "hover_effect.dart";

class RCourse extends StatefulWidget {
  const RCourse({super.key});

  @override
  State<RCourse> createState() => _RCourseState();
}

class _RCourseState extends State<RCourse> {
  final bool _paid = true;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitQuestion() async {
    if (_isSubmitting || !(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      await FirebaseDatabase.instance
          .ref("Sleepypanda/contact_messages")
          .push()
          .set({
            "email": _emailController.text.trim(),
            "message": _messageController.text.trim(),
            "timestamp": DateTime.now().toIso8601String(),
            "app": "My Personal Canvas",
          });

      if (!mounted) return;
      _emailController.clear();
      _messageController.clear();
      _formKey.currentState?.reset();
      setState(() => _isSubmitting = false);
      messenger.showSnackBar(
        const SnackBar(content: Text("Question submitted successfully!")),
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            error.message ??
                "Could not submit your question. Please try again.",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(248, 234, 244, 248),
                  Color.fromARGB(255, 220, 243, 226),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DesktopHoverEffect(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Icon(Icons.arrow_back, size: 30),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                        width: 125,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(width: 2, color: Colors.black38),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(_paid ? "Paid Access" : "Free Access"),
                            Icon(Icons.school, size: 30),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.9,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 20,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          DesktopHoverEffect(
                            child: Container(
                              padding: EdgeInsets.fromLTRB(100, 15, 100, 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.black87,
                              ),
                              child: Text(
                                "Access Learning Material for the Course",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          DesktopHoverEffect(
                            child: Container(
                              padding: EdgeInsets.fromLTRB(150, 15, 150, 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.black87,
                              ),
                              child: Text(
                                "Access My Demo Code",
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                          Text('OR'),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.3,
                            padding: EdgeInsets.fromLTRB(30, 15, 30, 15),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 2,
                                color: Colors.black38,
                              ),
                              borderRadius: BorderRadius.circular(8),

                              color: const Color.fromARGB(174, 0, 0, 0),
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  const Text(
                                    "Leave a Question",
                                    style: TextStyle(color: Colors.white54),
                                  ),
                                  const SizedBox(height: 20),
                                  const Text(
                                    "Email",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  TextFormField(
                                    controller: _emailController,
                                    enabled: !_isSubmitting,
                                    keyboardType: TextInputType.emailAddress,
                                    autofillHints: const [AutofillHints.email],
                                    decoration: const InputDecoration(
                                      hintText: "Enter your email",
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (value) {
                                      final email = value?.trim() ?? "";
                                      if (email.isEmpty) {
                                        return "Email is required";
                                      }
                                      if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
                                          .hasMatch(email)) {
                                        return "Enter a valid email";
                                      }
                                      return null;
                                    },
                                  ),
                                  const Text(
                                    "Message",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  TextFormField(
                                    controller: _messageController,
                                    enabled: !_isSubmitting,
                                    maxLines: 4,
                                    decoration: const InputDecoration(
                                      hintText: "leave your message here",
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(),
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return "Message is required";
                                      }
                                      return null;
                                    },
                                  ),
                                  const SizedBox(height: 20),
                                  DesktopHoverEffect(
                                    child: InkWell(
                                      onTap: _isSubmitting
                                          ? null
                                          : _submitQuestion,
                                      borderRadius: BorderRadius.circular(15),
                                      child: Container(
                                        padding: const EdgeInsets.fromLTRB(
                                          30,
                                          15,
                                          30,
                                          15,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                          color: Colors.black87,
                                        ),
                                        child: _isSubmitting
                                            ? const SizedBox(
                                                width: 18,
                                                height: 18,
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                    ),
                                              )
                                            : const Text(
                                                "Submit",
                                                style: TextStyle(
                                                  color: Colors.white,
                                                ),
                                              ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
