import "package:flutter/material.dart";

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _WaitlistState();
}

class _WaitlistState extends State<Game> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "plug and play",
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
                  "our thrilling web and downloadable games Below ^0^",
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
