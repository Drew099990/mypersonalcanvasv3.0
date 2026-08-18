import "package:flutter/material.dart";
import "package:mypersonalcanvas/desktop/contact.dart";
import "package:mypersonalcanvas/desktop/waitlist.dart";
import "package:mypersonalcanvas/desktop/apps.dart";
import "package:mypersonalcanvas/desktop/films.dart";
import "package:mypersonalcanvas/desktop/games.dart";
import "package:mypersonalcanvas/desktop/support.dart";

import "package:mypersonalcanvas/desktop/Login.dart";
import "package:mypersonalcanvas/mobile/home.dart";

// import mobile if needed

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isMobile = constraints.maxWidth < 700;

              return isMobile
                  ? MobileLayout(constraints: constraints)
                  : DesktopLayout(constraints: constraints);
            },
          ),
        ),
      ),
    );
  }
}

/// ---------- DESKTOP LAYOUT ----------
class DesktopLayout extends StatefulWidget {
  final BoxConstraints constraints;

  const DesktopLayout({super.key, required this.constraints});

  @override
  State<DesktopLayout> createState() => _DesktopLayoutState();
}

class _DesktopLayoutState extends State<DesktopLayout> {
  // 0 = Home, 1 = Waitlist, 2 = Apps, 3 = Games, 4 = Films, 5 = Contact
  int chosen = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            (chosen != 0)
                ? InkWell(
                    onTap: () => setState(() => chosen = 0),
                    child: TopNav("Home", isSelected: chosen == 0),
                  )
                : SizedBox(),
            InkWell(
              onTap: () => setState(() => chosen = 1),
              child: TopNav("waiting lists", isSelected: chosen == 1),
            ),
            InkWell(
              onTap: () => setState(() => chosen = 2),
              child: TopNav("Apps", isSelected: chosen == 2),
            ),
            InkWell(
              onTap: () => setState(() => chosen = 4),
              child: TopNav("Films", isSelected: chosen == 4),
            ),
            InkWell(
              onTap: () => setState(() => chosen = 3),
              child: TopNav("Games", isSelected: chosen == 3),
            ),

            InkWell(
              onTap: () => setState(() => chosen = 5),
              child: TopNav("Contact Us", isSelected: chosen == 5),
            ),
            (chosen == 5 || chosen == 6)
                ? InkWell(
                    onTap: () => setState(() => chosen = 6),
                    child: TopNav("Support us", isSelected: chosen == 6),
                  )
                : SizedBox(),
          ],
        ),

        const SizedBox(height: 20),

        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildContent() {
    switch (chosen) {
      case 0:
        return DesktopHome(constraints: widget.constraints);
      case 1:
        return const Dwaitlist();
      case 2:
        return const Dapps();
      case 3:
        return const Dfilm();

      case 4:
        return const Dgame();
      case 5:
        return Dcontact();
      case 6:
        return const Sapps();
      default:
        return DesktopHome(constraints: widget.constraints);
    }
  }
}

class DesktopHome extends StatelessWidget {
  final BoxConstraints constraints;

  const DesktopHome({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left text
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Text(
                "Sleepy",
                style: TextStyle(
                  color: Color.fromARGB(255, 30, 115, 165),
                  fontSize: 120,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Divider(height: 0, color: Colors.brown, thickness: 5),
              Text(
                "panda",
                style: TextStyle(
                  fontSize: 80,
                  color: Color.fromARGB(255, 38, 153, 82),
                ),
              ),
              Text(
                "promoting creativity and wellness",
                style: TextStyle(fontSize: 20, color: Colors.black54),
              ),
            ],
          ),
        ),

        // Right image
        Container(
          padding: const EdgeInsets.all(20),
          width: constraints.maxWidth * 0.45,
          height: constraints.maxHeight * 0.65,
          decoration: BoxDecoration(
            border: Border.all(
              width: 7,
              color: const Color.fromARGB(115, 80, 39, 24),
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Opacity(
            opacity: 0.7,
            child: InkWell(
              onTap: () {
                Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => Dlogin()));
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 2,
                    color: const Color.fromARGB(87, 34, 67, 117),
                  ),
                  borderRadius: BorderRadius.circular(15),
                  image: const DecorationImage(
                    image: AssetImage("lib/assets/logo.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ----------  NAV BUTTON ----------
Widget TopNav(String title, {bool isSelected = false}) {
  return Container(
    margin: const EdgeInsets.all(6),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: isSelected
          ? const Color.fromARGB(255, 30, 90, 55) // darker when selected
          : const Color.fromARGB(221, 52, 133, 79),
      border: Border.all(color: const Color.fromARGB(117, 7, 48, 23), width: 3),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      title,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
    ),
  );
}
