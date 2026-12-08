import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:url_launcher/url_launcher.dart";

Future<void> openMobilePostLink(
  BuildContext context,
  String? url, {
  required String linkName,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final value = url?.trim() ?? "";

  if (value.isEmpty) {
    messenger.showSnackBar(
      SnackBar(content: Text("$linkName is currently unavailable.")),
    );
    return;
  }

  final uri = Uri.tryParse(value);
  if (uri == null ||
      !uri.hasAuthority ||
      (uri.scheme != "https" && uri.scheme != "http")) {
    messenger.showSnackBar(
      SnackBar(content: Text("$linkName link is not a valid web URL.")),
    );
    return;
  }

  try {
    final didOpen = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (messenger.mounted) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            didOpen
                ? "Opening $linkName link."
                : "Couldn't open the $linkName link.",
          ),
        ),
      );
    }
  } on PlatformException {
    if (messenger.mounted) {
      messenger.showSnackBar(
        SnackBar(content: Text("Couldn't open the $linkName link.")),
      );
    }
  }
}
