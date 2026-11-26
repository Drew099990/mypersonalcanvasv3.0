import "package:flutter/material.dart";
import "package:mypersonalcanvas/mobile/dashboard.dart";
import "package:firebase_auth/firebase_auth.dart";

class Mlogin extends StatefulWidget {
  const Mlogin({super.key});

  @override
  State<Mlogin> createState() => _LoginState();
}

class _LoginState extends State<Mlogin> {
  final TextEditingController _LoginPass = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> _login() async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: "home.sleepypanda@outlook.com",
        password: _LoginPass.text.trim(),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Center(child: Text("Login successful!")),
          backgroundColor: const Color.fromARGB(45, 23, 85, 61),
        ),
      );

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const Dashboard()),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("wrong passkey, try again.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(162, 4, 54, 42)),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(248, 234, 244, 248),
              Color.fromARGB(188, 220, 243, 226),
            ],
          ),
        ),
        child: ListView(
          children: [
            Column(
              children: [
                SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: Text(
                    "Admin Panel",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                ),
                Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(width: 2, color: Colors.black45),
                    image: DecorationImage(
                      image: AssetImage("lib/assets/logo.jpg"),
                    ),
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                SizedBox(height: 10),
                Text("Insert passkey"),
                TextField(
                  enabled: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                TextField(
                  controller: _LoginPass,
                  enabled: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                TextField(
                  enabled: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                TextField(
                  enabled: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                TextField(
                  enabled: true,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
                SizedBox(height: 30),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(96, 12, 74, 110),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: const Color.fromARGB(115, 5, 80, 80),
                      width: 3,
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      _login();
                    },
                    child: Text(
                      "Access",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
