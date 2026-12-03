import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import "package:firebase_database/firebase_database.dart";

import "hover_effect.dart";

class Dcontact extends StatefulWidget {
  const Dcontact({super.key});

  @override
  State<Dcontact> createState() => _DcontactState();
}

class _DcontactState extends State<Dcontact> {
  bool submitted = false;

  final emailController = TextEditingController();
  final messageController = TextEditingController();

  // Individual hover states
  bool isEmailHovered = false;
  bool isGithubHovered = false;
  bool isLinkedInHovered = false;

  @override
  void dispose() {
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  Future<void> _launchEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'home.sleepypanda@outlook.com',
      queryParameters: {
        'subject': 'Contact from SleepyPanda Website',
        'body': messageController.text.isNotEmpty
            ? messageController.text
            : 'Hello SleepyPanda team,',
      },
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open email client')),
        );
      }
    }
  }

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

    return Column(
      children: [
        const Text(
          'Get in Touch',
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(199, 4, 29, 19),
          ),
        ),
        const SizedBox(height: 40),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // LEFT SIDE - Form
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      height: screenHeight * 0.44,
                      width: screenWidth * 0.44,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 3,
                          color: const Color.fromARGB(174, 41, 16, 7),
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
                                color: Color.fromARGB(190, 63, 39, 8),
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
                    child: DesktopHoverEffect(
                      child: InkWell(
                        onTap: submitted ? null : _handleSubmit,
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          height: screenHeight * 0.08,
                          width: screenWidth * 0.44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            gradient: LinearGradient(
                              begin: AlignmentGeometry.topStart,
                              end: AlignmentGeometry.bottomStart,
                              colors: [
                                const Color.fromARGB(225, 242, 245, 243),
                                const Color.fromARGB(225, 242, 245, 243),

                                const Color.fromARGB(115, 59, 107, 65),
                              ],
                            ),
                            border: Border.all(
                              width: 3,
                              color: const Color.fromARGB(174, 41, 16, 7),
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            submitted
                                ? 'Submitted • Thanks for reaching out!'
                                : 'Submit',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: submitted
                                  ? const Color.fromARGB(255, 90, 122, 148)
                                  : const Color.fromARGB(174, 41, 16, 7),
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              // RIGHT SIDE - Socials
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  width: screenWidth * 0.44,
                  height: screenHeight * 0.54,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentGeometry.topStart,
                      end: AlignmentGeometry.bottomStart,
                      colors: [
                        const Color.fromARGB(228, 229, 230, 229),
                        const Color.fromARGB(115, 54, 114, 78),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      width: 3,
                      color: const Color.fromARGB(174, 41, 16, 7),
                    ),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text(
                        'Our Socials',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Email
                      MouseRegion(
                        onEnter: (_) => setState(() => isEmailHovered = true),
                        onExit: (_) => setState(() => isEmailHovered = false),
                        child: DesktopHoverEffect(
                          child: Socials(
                            icon: Icons.email_outlined,
                            text: 'home.sleepypanda@outlook.com',
                            isHovered: isEmailHovered,
                            onTap: _launchEmail,
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // GitHub (example)
                      MouseRegion(
                        onEnter: (_) => setState(() => isGithubHovered = true),
                        onExit: (_) => setState(() => isGithubHovered = false),
                        child: DesktopHoverEffect(
                          child: Socials(
                            icon: Icons.code,
                            text: 'github.com/sleepypanda',
                            isHovered: isGithubHovered,
                            onTap: () => launchUrl(
                              Uri.parse('https://github.com/sleepypanda'),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // LinkedIn (example)
                      MouseRegion(
                        onEnter: (_) =>
                            setState(() => isLinkedInHovered = true),
                        onExit: (_) =>
                            setState(() => isLinkedInHovered = false),
                        child: DesktopHoverEffect(
                          child: Socials(
                            icon: Icons.business,
                            text: 'linkedin.com/andrewmuyunda',
                            isHovered: isLinkedInHovered,
                            onTap: () => launchUrl(
                              Uri.parse(
                                'https://www.linkedin.com/in/andrew-muyunda-725a98312',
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
    );
  }
}

class Socials extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isHovered;
  final VoidCallback? onTap;

  const Socials({
    super.key,
    required this.icon,
    required this.text,
    required this.isHovered,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        decoration: BoxDecoration(
          color: isHovered
              ? Colors.white.withValues(alpha: 0.12)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: isHovered ? 26 : 22),
            const SizedBox(width: 12),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: isHovered ? 18 : 15,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              child: Text(text),
            ),
          ],
        ),
      ),
    );
  }
}
