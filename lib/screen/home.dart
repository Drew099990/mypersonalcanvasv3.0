import "package:flutter/material.dart";
import "package:mypersonalcanvas/desktop/contact.dart";
import "package:mypersonalcanvas/desktop/waitlist.dart";
import "package:mypersonalcanvas/desktop/apps.dart";
import "package:mypersonalcanvas/desktop/Course.dart";
import "package:mypersonalcanvas/desktop/games.dart";
import "package:mypersonalcanvas/desktop/support.dart";
import "package:mypersonalcanvas/desktop/hover_effect.dart";
import "package:mypersonalcanvas/desktop/Login.dart";
import "package:mypersonalcanvas/mobile/home.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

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

int chosen = 0;

class _DesktopLayoutState extends State<DesktopLayout> {
  // 0 = Home, 1 = Waitlist, 2 = Apps, 3 = Games, 4 = Courses, 5 = Contact

  Widget _navButton(String title, int destination) {
    return DesktopHoverEffect(
      child: InkWell(
        onTap: () => setState(() => chosen = destination),
        child: TopNav(title, isSelected: chosen == destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (chosen != 0) _navButton("Home", 0),
            _navButton("waiting lists", 1),
            _navButton("Apps", 2),
            _navButton("Courses", 4),
            _navButton("Games", 3),
            _navButton("Contact Us", 5),
            (chosen == 5 || chosen == 6)
                ? DesktopHoverEffect(
                    child: InkWell(
                      onTap: () => {
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            backgroundColor: const Color.fromARGB(
                              230,
                              199,
                              233,
                              214,
                            ),
                            content: Container(
                              margin: EdgeInsets.all(30),
                              padding: EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 3,
                                  color: const Color.fromARGB(214, 25, 66, 35),
                                ),
                                borderRadius: BorderRadius.circular(15),
                                gradient: LinearGradient(
                                  colors: [
                                    const Color.fromARGB(255, 234, 240, 237),
                                    Color.fromARGB(146, 159, 209, 187),
                                  ],
                                ),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    "Support Sleepy Panda",
                                    style: TextStyle(
                                      fontSize: 30,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 30),
                                  Text(
                                    "Helle there ,thanks for wanting to supoort  ",
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  Text(
                                    "sleepy panda and aiding us in continue making more of what you love",
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  Text(
                                    "any help given goes a long way",
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                  SizedBox(height: 40),
                                  SizedBox(height: 10),
                                  InkWell(
                                    onTap: () {
                                      launchUrl(
                                        mode: LaunchMode.externalApplication,
                                        Uri.parse(
                                          "https://web.facebook.com/profile.php?id=61577912963020",
                                        ),
                                      );
                                    },
                                    child: TopNav("Follow our Socials"),
                                  ),
                                  SizedBox(height: 10),
                                  InkWell(
                                    onTap: () {
                                      Clipboard.setData(
                                        ClipboardData(
                                          text: "https://www.sleepypanda.com",
                                        ),
                                      );

                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                "Link copied to clipboard!",
                                              ),
                                            ),
                                          );
                                    },
                                    child: TopNav("Share with other"),
                                  ),
                                  SizedBox(height: 10),
                                  TopNav("Donate"),
                                  SizedBox(height: 2),
                                ],
                              ),
                            ),
                          ),
                        ),
                      },
                      child: TopNav("Support us", isSelected: chosen == 6),
                    ),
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
        return const Dgame();

      case 4:
        return const Dcourses();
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

/// ----------  NAV BUTTON ----------/// ----------  NAV BUTTON ----------
Widget TopNav(String title, {bool isSelected = false}) {
  late Color bgColor;
  late Color borderColor;

  if (chosen == 1 || chosen == 0) {
    // Green theme
    if (isSelected) {
      bgColor = const Color.fromARGB(255, 30, 90, 55);
    } else {
      bgColor = const Color.fromARGB(221, 52, 133, 79);
    }
    borderColor = const Color.fromARGB(78, 7, 48, 23);
  } else if (chosen == 2) {
    // Blue theme
    if (isSelected) {
      bgColor = const Color.fromARGB(255, 30, 51, 90);
    } else {
      bgColor = const Color.fromARGB(221, 52, 101, 133);
    }
    borderColor = const Color.fromARGB(140, 15, 40, 70);
  } else if (chosen == 3) {
    // Brown theme
    if (isSelected) {
      bgColor = const Color.fromARGB(255, 30, 51, 90);
    } else {
      bgColor = const Color.fromARGB(221, 52, 101, 133);
    }
    borderColor = const Color.fromARGB(140, 15, 40, 70);
  } else if (chosen == 4) {
    if (isSelected) {
      bgColor = const Color.fromARGB(255, 25, 28, 35);
    } else {
      bgColor = const Color.fromARGB(220, 42, 48, 59);
    }
    borderColor = const Color.fromARGB(140, 15, 18, 25);
  } else {
    // Fallback (Green)
    if (isSelected) {
      bgColor = const Color.fromARGB(255, 30, 90, 55);
    } else {
      bgColor = const Color.fromARGB(221, 52, 133, 79);
    }
    borderColor = const Color.fromARGB(78, 7, 48, 23);
  }

  return AnimatedContainer(
    duration: const Duration(milliseconds: 300),
    margin: const EdgeInsets.all(6),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: bgColor,
      border: Border.all(color: borderColor, width: 3),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      title,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
    ),
  );
}
