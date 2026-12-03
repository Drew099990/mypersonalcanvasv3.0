import "package:flutter/material.dart";

import "post_cards.dart";

class Courses extends StatelessWidget {
  const Courses({super.key});

  @override
  Widget build(BuildContext context) {
    return MobilePostPage(
      appBarTitle: "Courses",
      introText: "Learn from our vast categories Below ^_~",
      postType: "Courses",
      actionLabel: "Enroll in",
      onAction: (context, _) => _showCreateAccountDialog(context),
    );
  }

  void _showCreateAccountDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [],
        ),
      ),
    );
  }
}
