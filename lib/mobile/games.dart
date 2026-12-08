import "package:flutter/material.dart";

import "post_cards.dart";
import "post_link.dart";

class Game extends StatelessWidget {
  const Game({super.key});

  @override
  Widget build(BuildContext context) {
    return MobilePostPage(
      appBarTitle: "plug and play",
      introText: "our thrilling web and downloadable games Below ^0^",
      postType: "Games",
      actionLabel: "Download",
      onActionUrl: (context, url, _) =>
          openMobilePostLink(context, url, linkName: "Download"),
      onWatchDemoUrl: (context, url) =>
          openMobilePostLink(context, url, linkName: "Demo"),
    );
  }
}
