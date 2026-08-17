import "package:flutter/material.dart";

class Waitlist extends StatefulWidget {
  const Waitlist({super.key});

  @override
  State<Waitlist> createState() => _WaitlistState();
}

class _WaitlistState extends State<Waitlist> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "Waitlists",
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
        child: Column(
          children: [
            Container(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Sign up to be a Beta-Tester for any of the Apps Below",
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.black45,
                  ),
                ),
              ),
            ),
            Divider(color: const Color.fromARGB(141, 25, 114, 28)),
            Container(child: Column()),
          ],
        ),
      ),
    );
  }
}
