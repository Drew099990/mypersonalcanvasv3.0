import "package:flutter/material.dart";

import "post_cards.dart";
import "post_link.dart";

class Courses extends StatelessWidget {
  const Courses({super.key});

  @override
  Widget build(BuildContext context) {
    return MobilePostPage(
      appBarTitle: "Courses",
      introText: "Learn from our vast categories Below ^_~",
      postType: "Courses",
      actionLabel: "Enroll in",
      onActionUrl: (context, driveUrl, githubUrl) =>
          _showCourseLinksDialog(context, driveUrl, githubUrl),
    );
  }

  Future<void> _showCourseLinksDialog(
    BuildContext pageContext,
    String? driveUrl,
    String? githubUrl,
  ) {
    return showDialog<void>(
      context: pageContext,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        content: SizedBox(
          height: 300,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 10,
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Choose an option:",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  openMobilePostLink(
                    pageContext,
                    driveUrl,
                    linkName: "Google Drive",
                  );
                },
                child: Container(
                  padding: EdgeInsets.fromLTRB(20, 4, 20, 4),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(143, 39, 106, 117),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color.fromARGB(135, 45, 105, 56),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    "Learning Materials",
                    maxLines: 1,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
              Text("or"),
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  openMobilePostLink(
                    pageContext,
                    githubUrl,
                    linkName: "GitHub",
                  );
                },
                child: Container(
                  padding: EdgeInsets.fromLTRB(20, 4, 20, 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color.fromARGB(136, 48, 104, 58),
                      width: 1,
                    ),
                    color: const Color.fromARGB(143, 48, 113, 124),
                  ),
                  child: Text(
                    "Access Demo Code",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 13),
              Icon(Icons.school_outlined, size: 48, color: Colors.black54),
            ],
          ),
        ),
      ),
    );
  }
}
