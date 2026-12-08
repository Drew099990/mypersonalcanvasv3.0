import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

import "firebase_post_grid.dart";

class Dgame extends StatelessWidget {
  const Dgame({super.key});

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

  void _showDownloadDialog(BuildContext context, FirebasePost post) {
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
                notConfiguredMessage:
                    "The download link hasn't been added yet.",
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

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            "--- try out our currently available Games, we hope they help make life easier and more entertaining ^_~ ---",
          ),
          FirebasePostGrid(
            postType: "Games",
            emptyMessage: "No games available.",
            itemBuilder: (context, post) => _GamePostCard(
              post: post,
              onWatchDemo: () => _openConfiguredUrl(
                context,
                post.websiteLink,
                notConfiguredMessage: "The website link hasn't been added yet.",
                openFailedMessage: "Could not open the website link.",
              ),
              onDownload: () => _showDownloadDialog(context, post),
            ),
          ),
        ],
      ),
    );
  }
}

class _GamePostCard extends StatelessWidget {
  const _GamePostCard({
    required this.post,
    required this.onWatchDemo,
    required this.onDownload,
  });

  final FirebasePost post;
  final VoidCallback onWatchDemo;
  final VoidCallback onDownload;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color.fromARGB(146, 71, 98, 136),
                Color.fromARGB(255, 94, 122, 165),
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
                  child: FirebasePostImage(data: post.image),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(4),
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
                            child: _HoverActionButton(
                              label: "watch demo",
                              textColor: Colors.black54,
                              borderColor: const Color.fromARGB(
                                129,
                                29,
                                71,
                                40,
                              ),
                              onPressed: onWatchDemo,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: _HoverActionButton(
                              label: "Download",
                              textColor: const Color.fromARGB(197, 0, 0, 0),
                              borderColor: Colors.black54,
                              onPressed: onDownload,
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

class _HoverActionButton extends StatefulWidget {
  const _HoverActionButton({
    required this.label,
    required this.textColor,
    required this.borderColor,
    required this.onPressed,
  });

  final String label;
  final Color textColor;
  final Color borderColor;
  final VoidCallback onPressed;

  @override
  State<_HoverActionButton> createState() => _HoverActionButtonState();
}

class _HoverActionButtonState extends State<_HoverActionButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1,
        duration: const Duration(milliseconds: 160),
        child: InkWell(
          onTap: widget.onPressed,
          borderRadius: BorderRadius.circular(15),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: _isHovered ? Colors.white70 : Colors.white54,
              border: Border.all(color: widget.borderColor, width: 3),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: widget.textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
