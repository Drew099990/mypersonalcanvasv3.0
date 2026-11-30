import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

class Dgame extends StatelessWidget {
  const Dgame({super.key});

  static const String _androidDownloadUrl = "";
  static const String _webVersionUrl = "";

  Future<void> _openConfiguredUrl(
    BuildContext context,
    String url, {
    required String notConfiguredMessage,
    required String openFailedMessage,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final trimmedUrl = url.trim();

    if (trimmedUrl.isEmpty) {
      messenger.showSnackBar(SnackBar(content: Text(notConfiguredMessage)));
      return;
    }

    final uri = Uri.tryParse(trimmedUrl);
    if (uri == null ||
        !uri.hasAuthority ||
        (uri.scheme != "https" && uri.scheme != "http")) {
      messenger.showSnackBar(
        const SnackBar(content: Text("The link is not a valid web URL.")),
      );
      return;
    }

    try {
      final didOpen = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!didOpen) {
        messenger.showSnackBar(SnackBar(content: Text(openFailedMessage)));
      }
    } on PlatformException {
      messenger.showSnackBar(SnackBar(content: Text(openFailedMessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            "--- Share your thoughts on currently available apps for Beta testing in development, lets build together ^_~ ---",
          ),
          GridView.builder(
            padding: const EdgeInsets.all(20),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // important inside SingleChildScrollView
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              childAspectRatio: 0.65,
              mainAxisSpacing: 12,
            ),
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final double parentHeight = constraints.maxHeight;

                  return Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color.fromARGB(146, 71, 98, 136),
                          const Color.fromARGB(255, 94, 122, 165),
                        ],
                      ),
                      border: Border.all(width: 3, color: Colors.black26),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        // Image takes half the height
                        Container(
                          width: double.infinity,
                          height: parentHeight * 0.55,
                          decoration: BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(width: 2),
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            image: const DecorationImage(
                              image: AssetImage("lib/assets/logo.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        // Rest of the content
                        const SizedBox(height: 8),
                        Container(
                          padding: EdgeInsets.all(4),
                          width: parentHeight * 0.7,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: Container(
                            width: parentHeight * 0.7,
                            color: const Color.fromARGB(220, 222, 233, 223),
                            child: const Text(
                              "Gym Bros",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                fontSize: 20,
                                color: Color.fromARGB(157, 0, 0, 0),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Container(
                          padding: EdgeInsets.all(10),
                          width: parentHeight * 0.8,
                          height: parentHeight * 0.15,

                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(0),
                          ),
                          child: const Text(
                            "i was a random taste word",
                            style: TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w300,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () => ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Currently unavailable, please check back later",
                                      ),
                                    ),
                                  ),

                              child: Container(
                                padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                                decoration: BoxDecoration(
                                  color: Colors.white54,
                                  border: Border.all(
                                    color: const Color.fromARGB(
                                      129,
                                      29,
                                      71,
                                      40,
                                    ),
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  "watch demo",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: const Text(
                                      "Proceed to Download",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color.fromARGB(143, 8, 48, 116),
                                      ),
                                    ),
                                    content: SizedBox(
                                      width: 200,
                                      child: const Text(
                                        "Huddle is currently available for mobile only but is accessible using web version for Desktop",
                                        maxLines: 3,
                                      ),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.of(dialogContext).pop(),
                                        child: const Text(
                                          "Cancel",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              160,
                                              8,
                                              48,
                                              116,
                                            ),
                                          ),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(dialogContext).pop();
                                          _openConfiguredUrl(
                                            context,
                                            _androidDownloadUrl,
                                            notConfiguredMessage: "The Android download link hasn't been added yet.",
                                            openFailedMessage: "Could not open the Android download link.",
                                          );
                                        },
                                        child: const Text(
                                          "Download for Android",
                                          style: TextStyle(
                                            color: Color.fromARGB(
                                              160,
                                              8,
                                              48,
                                              116,
                                            ),
                                          ),
                                        ),
                                      ),
                                      FilledButton(
                                        style: FilledButton.styleFrom(
                                          backgroundColor: const Color.fromARGB(
                                            147,
                                            13,
                                            57,
                                            133,
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.of(dialogContext).pop();
                                          _openConfiguredUrl(
                                            context,
                                            _webVersionUrl,
                                            notConfiguredMessage: "The web version link hasn't been added yet.",
                                            openFailedMessage: "Could not open the web version.",
                                          );
                                        },
                                        child: const Text("Go to web"),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white54,
                                  border: Border.all(
                                    color: Colors.black54,
                                    width: 3,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text(
                                  "Download",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: const Color.fromARGB(197, 0, 0, 0),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
