import "package:flutter/material.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:mypersonalcanvas/desktop/dashboard.dart";

class Dlogin extends StatefulWidget {
  const Dlogin({super.key});

  @override
  State<Dlogin> createState() => _DloginState();
}

class _DloginState extends State<Dlogin> {
  final TextEditingController _passwordController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _login() async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: "home.sleepypanda@outlook.com",
        password: _passwordController.text.trim(),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Login successful!")));
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Ddashboard()),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Wrong passkey, try again.")),
      );
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(248, 234, 244, 248),
              Color.fromARGB(255, 220, 243, 226),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomRight,
          ),
        ),
        width: width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Admin Panel",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(111, 0, 0, 0),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                width: width * 0.4,
                height: height * 0.4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 2, color: Colors.black38),
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage("lib/assets/logo.jpg"),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const TextField(
              enabled: true,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            TextField(
              controller: _passwordController,
              enabled: true,

              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const TextField(
              enabled: true,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            const TextField(
              enabled: true,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            GestureDetector(
              onTap: _login,
              child: Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  border: Border.all(width: 3, color: Colors.black45),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text("Access"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
