import "package:flutter/material.dart";
import "package:mypersonalcanvas/mobile/games.dart";
import "package:mypersonalcanvas/mobile/courses.dart";
import "package:mypersonalcanvas/mobile/login.dart";
import "package:mypersonalcanvas/mobile/apps.dart";
import "package:mypersonalcanvas/mobile/Waitlist.dart";

import "contact.dart";

/// ---------- MOBILE LAYOUT ----------
class MobileLayout extends StatefulWidget {
  final BoxConstraints constraints;

  const MobileLayout({super.key, required this.constraints});

  @override
  State<MobileLayout> createState() => _MobileLayoutState();
}

class _MobileLayoutState extends State<MobileLayout> {
  String whoami = "powered by 1 A.M";
  DateTime currentDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              TopNav(""),
              InkWell(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => App()));
                },
                child: TopNav("Apps"),
              ),

              InkWell(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => Courses()));
                },
                child: TopNav("Courses"),
              ),
              InkWell(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => Game()));
                },
                child: TopNav("Games"),
              ),
              TopNav(""),
              TopNav(""),
              TopNav(""),
              InkWell(
                onTap: () {
                  if (whoami == "I am Andrew Muyunda") {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => Contact()));
                  } else {
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => Waitlist()));
                  }
                },
                child: (whoami == "I am Andrew Muyunda")
                    ? TopNav("Contact me")
                    : TopNav("Join Waiting Lists"),
              ),
              TopNav(""),
              InkWell(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) => Mlogin()));
                },
                child: TopNav(""),
              ),
              (whoami == "I am Andrew Muyunda") ? TopNav("") : SizedBox(),
            ],
          ),
          Divider(
            color: const Color.fromARGB(98, 18, 143, 84),
            height: 3,
            thickness: 4,
          ),
          const SizedBox(height: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Text(
                "Sleepy",
                style: TextStyle(
                  color: Color.fromARGB(255, 30, 115, 165),
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Divider(
                height: 0,
                indent: 40,
                endIndent: 40,
                color: Colors.brown,
                thickness: 4,
              ),
              Text(
                "panda",
                style: TextStyle(
                  fontSize: 40,
                  color: Color.fromARGB(255, 38, 153, 82),
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  "promoting creativity and wellness",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          InkWell(
            onTap: () {
              if (whoami == "I am Andrew Muyunda") {
                setState(() {
                  whoami = "Powered By 1 AM";
                });
              } else {
                setState(() {
                  whoami = "I am Andrew Muyunda";
                });
              }
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(12),
              width: widget.constraints.maxWidth * 0.85,
              decoration: BoxDecoration(
                border: Border.all(
                  width: 6,
                  color: const Color.fromARGB(115, 80, 39, 24),
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Opacity(
                opacity: 0.7,
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 2,
                        color: const Color.fromARGB(87, 34, 67, 117),
                      ),
                      borderRadius: BorderRadius.circular(15),
                      image: DecorationImage(
                        image: (whoami == "I am Andrew Muyunda")
                            ? AssetImage("lib/assets/pro2.png")
                            : AssetImage("lib/assets/logo.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          InkWell(
            onTap: () {
              if (whoami == "I am Andrew Muyunda") {
                setState(() {
                  whoami = "Powered By 1 AM";
                });
              } else {
                setState(() {
                  whoami = "I am Andrew Muyunda";
                });
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  whoami,
                  style: TextStyle(
                    color: const Color.fromARGB(186, 65, 42, 33),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Icon(
                    (whoami == "I am Andrew Muyunda")
                        ? Icons.arrow_upward_outlined
                        : Icons.touch_app_outlined,
                    color: const Color.fromARGB(186, 65, 42, 33),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            spacing: 10,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: (whoami == "I am Andrew Muyunda")
                      ? const Color.fromARGB(185, 211, 204, 201)
                      : const Color.fromARGB(186, 65, 42, 33),
                  shape: BoxShape.circle,
                ),
              ),
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: (whoami == "I am Andrew Muyunda")
                      ? const Color.fromARGB(186, 65, 42, 33)
                      : const Color.fromARGB(185, 211, 204, 201),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color.fromARGB(34, 65, 42, 33),
                width: 2,
              ),
            ),
            child: Text(
              "© 2025 - ${currentDate.year} Sleepy Panda. All rights reserved.",
              style: TextStyle(
                color: Color.fromARGB(186, 65, 42, 33),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//--------------------
Widget TopNav(String title) {
  return Container(
    margin: const EdgeInsets.all(6),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: const Color.fromARGB(221, 52, 133, 79),
      border: Border.all(color: const Color.fromARGB(117, 7, 48, 23), width: 3),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(title, style: const TextStyle(color: Colors.white)),
  );
}
