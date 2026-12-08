import "package:flutter/material.dart";

import "post_cards.dart";
import "post_link.dart";

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MobilePostPage(
      appBarTitle: "Apps",
      introText: "download up to as many Apps as you need Below :)",
      postType: "Apps",
      actionLabel: "download",
      onActionUrl: (context, url, _) =>
          openMobilePostLink(context, url, linkName: "Download"),
      onWatchDemoUrl: (context, url) =>
          openMobilePostLink(context, url, linkName: "Demo"),
    );
  }
}
