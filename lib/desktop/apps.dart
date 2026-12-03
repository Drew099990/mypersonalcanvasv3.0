import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

import "hover_effect.dart";

const String _androidDownloadUrl = "";
const String _webVersionUrl = "";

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
    final didOpen = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!didOpen) {
      messenger.showSnackBar(SnackBar(content: Text(openFailedMessage)));
    }
  } on PlatformException {
    messenger.showSnackBar(SnackBar(content: Text(openFailedMessage)));
  }
}

class Dapps extends StatelessWidget {
  const Dapps({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            "--- Share your thoughts on currently available apps for Beta testing in development, lets build together ^_~ ---",
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final int crossAxisCount = constraints.maxWidth >= 1100
                  ? 4
                  : constraints.maxWidth >= 800
                  ? 3
                  : constraints.maxWidth >= 520
                  ? 2
                  : 1;

              return GridView.builder(
                padding: const EdgeInsets.all(20),
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.72,
                  mainAxisSpacing: 12,
                ),
                itemCount: 10,
                itemBuilder: (context, index) {
                  return LayoutBuilder(
                    builder: (context, cardConstraints) {
                      final parentHeight = cardConstraints.maxHeight;

                      return Container(
                        margin: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color.fromARGB(255, 88, 115, 156),
                              Color.fromARGB(146, 81, 105, 141),
                            ],
                          ),
                          border: Border.all(width: 3, color: Colors.black26),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: double.infinity,
                              height: parentHeight * 0.42,
                              decoration: BoxDecoration(
                                border: const Border.symmetric(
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
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  10,
                                  8,
                                  10,
                                  8,
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Text(
                                        "Huddle",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 20,
                                          color: Color.fromARGB(157, 0, 0, 0),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Expanded(
                                      child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: Colors.white24,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: const Text(
                                          "i was a random taste word",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 3,
                                          style: TextStyle(
                                            fontStyle: FontStyle.italic,
                                            fontWeight: FontWeight.w300,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: DesktopHoverEffect(
                                            child: InkWell(
                                              onTap: () =>
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            "Currently unavailable, please check back later",
                                                          ),
                                                        ),
                                                      ),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 10,
                                                    ),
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
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                                child: const Text(
                                                  "watch demo",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.black54,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: DesktopHoverEffect(
                                            child: InkWell(
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (dialogContext) => AlertDialog(
                                                    title: const Text(
                                                      "Proceed to Download",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Color.fromARGB(
                                                          143,
                                                          8,
                                                          48,
                                                          116,
                                                        ),
                                                      ),
                                                    ),
                                                    content: const SizedBox(
                                                      width: 200,
                                                      child: Text(
                                                        "Huddle is currently available for mobile only but is accessible using web version for Desktop",
                                                        maxLines: 3,
                                                      ),
                                                    ),
                                                    actions: [
                                                      DesktopHoverEffect(
                                                        child: TextButton(
                                                          onPressed: () =>
                                                              Navigator.of(
                                                                dialogContext,
                                                              ).pop(),
                                                          child: const Text(
                                                            "Cancel",
                                                            style: TextStyle(
                                                              color:
                                                                  Color.fromARGB(
                                                                    160,
                                                                    8,
                                                                    48,
                                                                    116,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      DesktopHoverEffect(
                                                        child: TextButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                              dialogContext,
                                                            ).pop();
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
                                                              color:
                                                                  Color.fromARGB(
                                                                    160,
                                                                    8,
                                                                    48,
                                                                    116,
                                                                  ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      DesktopHoverEffect(
                                                        child: FilledButton(
                                                          style: FilledButton.styleFrom(
                                                            backgroundColor:
                                                                const Color.fromARGB(
                                                                  147,
                                                                  13,
                                                                  57,
                                                                  133,
                                                                ),
                                                          ),
                                                          onPressed: () {
                                                            Navigator.of(
                                                              dialogContext,
                                                            ).pop();
                                                            _openConfiguredUrl(
                                                              context,
                                                              _webVersionUrl,
                                                              notConfiguredMessage: "The web version link hasn't been added yet.",
                                                              openFailedMessage: "Could not open the web version.",
                                                            );
                                                          },
                                                          child: const Text(
                                                            "Go to web",
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                              child: Container(
                                                padding: const EdgeInsets.all(
                                                  10,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.white54,
                                                  border: Border.all(
                                                    color: Colors.black54,
                                                    width: 3,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(15),
                                                ),
                                                child: const Text(
                                                  "Download",
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    color: Color.fromARGB(
                                                      197,
                                                      0,
                                                      0,
                                                      0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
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
