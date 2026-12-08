import "dart:convert";

import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";
import "package:firebase_database/firebase_database.dart";

import "hover_effect.dart";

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

void _showDownloadDialog(BuildContext context, _AppPost post) {
  showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text(
        "Proceed to Download",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(143, 8, 48, 116),
        ),
      ),
      content: Container(
        width: 200,
        child: Text(
          "Download is only available for the Android version of ${post.title}. use Web version instead?",
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text(
            "Cancel",
            style: TextStyle(color: Color.fromARGB(143, 8, 48, 116)),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(dialogContext).pop();
            _openConfiguredUrl(
              context,
              post.downloadLink,
              notConfiguredMessage: "The download link hasn't been added yet.",
              openFailedMessage: "Could not open the download link.",
            );
          },
          child: const Text(
            "Download",
            style: TextStyle(color: Color.fromARGB(143, 8, 48, 116)),
          ),
        ),
        FilledButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(
              const Color.fromARGB(143, 8, 48, 116),
            ),
          ),
          onPressed: () {
            Navigator.of(dialogContext).pop();
            _openConfiguredUrl(
              context,
              post.websiteLink,
              notConfiguredMessage: "The website link hasn't been added yet.",
              openFailedMessage: "Could not open the website link.",
            );
          },
          child: const Text("Open website"),
        ),
      ],
    ),
  );
}

DatabaseReference get _postRef =>
    FirebaseDatabase.instance.ref("Sleepypanda/Posts/Apps");

class Dapps extends StatelessWidget {
  const Dapps({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            "--- try out our currently available apps, we hope they help make life easier and better ^_~ ---",
          ),
          StreamBuilder<DatabaseEvent>(
            stream: _postRef.onValue,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text("Error loading apps: ${snapshot.error}"),
                );
              }
              if (!snapshot.hasData) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(
                    color: Color.fromARGB(159, 0, 0, 0),
                  ),
                );
              }

              final posts = snapshot.data!.snapshot.children
                  .where((post) => post.value is Map)
                  .map(_AppPost.fromSnapshot)
                  .toList(growable: false);
              if (posts.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(24),
                  child: Text("No apps available."),
                );
              }

              return LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth >= 1100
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
                    itemCount: posts.length,
                    itemBuilder: (context, index) =>
                        _AppPostCard(post: posts[index]),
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

class _AppPost {
  const _AppPost({
    required this.title,
    required this.description,
    required this.image,
    required this.downloadLink,
    required this.websiteLink,
  });

  factory _AppPost.fromSnapshot(DataSnapshot snapshot) {
    String read(String key) => snapshot.child(key).value?.toString() ?? "";

    return _AppPost(
      title: read("title").trim().isEmpty
          ? snapshot.key ?? "( App Name )"
          : read("title"),
      description: read("description"),
      image: read("img"),
      downloadLink: read("downloadLink"),
      websiteLink: read("websiteLink"),
    );
  }

  final String title;
  final String description;
  final String image;
  final String downloadLink;
  final String websiteLink;
}

class _AppPostCard extends StatelessWidget {
  const _AppPostCard({required this.post});

  final _AppPost post;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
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
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: constraints.maxHeight * 0.42,
                  child: _AppPostImage(data: post.image),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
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
                        child: Text(
                          post.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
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
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            post.description,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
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
                            child: _AppActionButton(
                              label: "watch demo",
                              onPressed: () => _openConfiguredUrl(
                                context,
                                post.websiteLink,
                                notConfiguredMessage:
                                    "The website link hasn't been added yet.",
                                openFailedMessage:
                                    "Could not open the website link.",
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: _AppActionButton(
                              label: "Download",
                              onPressed: () =>
                                  _showDownloadDialog(context, post),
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
  }
}

class _AppActionButton extends StatelessWidget {
  const _AppActionButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return DesktopHoverEffect(
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white54,
            border: Border.all(color: Colors.black54, width: 3),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
        ),
      ),
    );
  }
}

class _AppPostImage extends StatelessWidget {
  const _AppPostImage({required this.data});

  final String data;

  @override
  Widget build(BuildContext context) {
    final value = data.trim();
    if (value.startsWith("http://") || value.startsWith("https://")) {
      return Image.network(
        value,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) => _fallbackImage(),
      );
    }

    if (value.isNotEmpty) {
      try {
        final comma = value.indexOf(",");
        final base64 = value.startsWith("data:") && comma >= 0
            ? value.substring(comma + 1)
            : value;
        return Image.memory(
          base64Decode(base64),
          fit: BoxFit.cover,
          width: double.infinity,
          errorBuilder: (context, error, stackTrace) => _fallbackImage(),
        );
      } on FormatException {
        return _fallbackImage();
      }
    }
    return _fallbackImage();
  }

  Widget _fallbackImage() => Image.asset(
    "lib/assets/logo.jpg",
    fit: BoxFit.cover,
    width: double.infinity,
    errorBuilder: (context, error, stackTrace) =>
        const Center(child: Icon(Icons.broken_image_outlined)),
  );
}
