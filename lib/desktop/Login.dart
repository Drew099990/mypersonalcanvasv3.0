import "package:flutter/material.dart";

class Dlogin extends StatelessWidget {
  const Dlogin({super.key});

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
            Text(
              "Admin Panel",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16),
              child: Container(
                width: width * 0.4,
                height: height * 0.4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(width: 2, color: Colors.black38),
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage("lib/assets/logo.jpg"),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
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
            TextField(
              enabled: true,
              decoration: InputDecoration(border: OutlineInputBorder()),
            ),
            Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(width: 3, color: Colors.black45),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text("Access"),
            ),
          ],
        ),
      ),
    );
  }
}
