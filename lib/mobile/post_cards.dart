import "dart:convert";
import "dart:typed_data";

import "package:firebase_database/firebase_database.dart";
import "package:flutter/material.dart";

class MobilePostPage extends StatelessWidget {
  const MobilePostPage({
    super.key,
    required this.appBarTitle,
    required this.introText,
    required this.postType,
    required this.actionLabel,
    this.onAction,
    this.onWatchDemo,
    this.onActionUrl,
    this.onWatchDemoUrl,
  });

  final String appBarTitle;
  final String introText;
  final String postType;
  final String actionLabel;
  final void Function(BuildContext context, String postTitle)? onAction;
  final VoidCallback? onWatchDemo;
  final Future<void> Function(
    BuildContext context,
    String? downloadUrl,
    String? websiteUrl,
  )?
  onActionUrl;
  final Future<void> Function(BuildContext context, String? url)?
  onWatchDemoUrl;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          appBarTitle,
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
          ),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(248, 234, 244, 248),
              Color.fromARGB(255, 220, 243, 226),
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                introText,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Colors.black45,
                ),
              ),
            ),
            const Divider(color: Color.fromARGB(141, 25, 114, 28)),
            const SizedBox(height: 10),
            Expanded(
              child: _FirebasePostCards(
                postType: postType,
                appBarTitle: appBarTitle,
                actionLabel: actionLabel,
                onAction: onAction,
                onWatchDemo: onWatchDemo,
                onActionUrl: onActionUrl,
                onWatchDemoUrl: onWatchDemoUrl,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FirebasePostCards extends StatefulWidget {
  const _FirebasePostCards({
    required this.postType,
    required this.appBarTitle,
    required this.actionLabel,
    this.onAction,
    this.onWatchDemo,
    this.onActionUrl,
    this.onWatchDemoUrl,
  });

  final String postType;
  final String appBarTitle;
  final String actionLabel;
  final void Function(BuildContext context, String postTitle)? onAction;
  final VoidCallback? onWatchDemo;
  final Future<void> Function(
    BuildContext context,
    String? downloadUrl,
    String? websiteUrl,
  )?
  onActionUrl;
  final Future<void> Function(BuildContext context, String? url)?
  onWatchDemoUrl;

  @override
  State<_FirebasePostCards> createState() => _FirebasePostCardsState();
}

class _FirebasePostCardsState extends State<_FirebasePostCards> {
  late final Stream<DatabaseEvent> _postStream;

  @override
  void initState() {
    super.initState();
    _postStream = FirebaseDatabase.instance
        .ref("Sleepypanda/Posts/${widget.postType}")
        .onValue;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DatabaseEvent>(
      stream: _postStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text(
              "Error loading ${widget.appBarTitle}: ${snapshot.error}",
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(
              color: Color.fromARGB(159, 27, 67, 87),
            ),
          );
        }

        final root = snapshot.data!.snapshot;
        if (root.value == null) {
          return Center(
            child: Text("No ${widget.appBarTitle.toLowerCase()} available."),
          );
        }

        final posts = <DataSnapshot>[
          if (root.child("title").exists) root,
          ...root.children.where((post) => post.value is Map),
        ];
        if (posts.isEmpty) {
          return Center(
            child: Text("No ${widget.appBarTitle.toLowerCase()} available."),
          );
        }

        return SizedBox(
          width: MediaQuery.sizeOf(context).width * 0.9,
          child: ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              final title =
                  post.child("title").value?.toString() ??
                  post.key ??
                  "( App Name )";
              final description =
                  post.child("description").value?.toString() ??
                  "App Description";
              final img = post.child("img").value?.toString() ?? "";
              final downloadUrl = post.child("downloadLink").value?.toString();
              final demoUrl = post.child("websiteLink").value?.toString();

              return _MobilePostCard(
                img: img,
                key: ValueKey(post.key),
                title: title,
                description: description,
                actionLabel: widget.actionLabel,
                onAction: widget.onActionUrl != null
                    ? () => widget.onActionUrl!(context, downloadUrl, demoUrl)
                    : widget.onAction == null
                    ? null
                    : () => widget.onAction!(context, title),
                onWatchDemo: widget.onWatchDemoUrl != null
                    ? () => widget.onWatchDemoUrl!(context, demoUrl)
                    : widget.onWatchDemo,
              );
            },
          ),
        );
      },
    );
  }
}

class _MobilePostCard extends StatelessWidget {
  const _MobilePostCard({
    super.key,
    required this.title,
    required this.description,
    required this.img,
    required this.actionLabel,
    this.onAction,
    this.onWatchDemo,
  });

  final String title;
  final String description;
  final String img;
  final String actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onWatchDemo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            width: 3,
            color: const Color.fromARGB(43, 2, 51, 36),
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(12),
                ),
                child: SizedBox(
                  width: 108,
                  child: _PostImage(data: img, height: 190),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        description,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFF536359),
                          height: 1.4,
                        ),
                      ),
                      Expanded(child: const SizedBox(height: 12)),
                      Row(
                        spacing: 15,
                        children: [
                          _PostActionButton(
                            label: actionLabel,
                            onTap: onAction,
                            isEnabled: onAction != null,
                          ),
                          _PostActionButton(
                            label: "Preview",
                            onTap: onWatchDemo,
                            isEnabled: onWatchDemo != null,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PostActionButton extends StatelessWidget {
  const _PostActionButton({
    required this.label,
    this.onTap,
    this.isEnabled = true,
  });
  final bool isEnabled;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
        decoration: BoxDecoration(
          color: Colors.white54,
          border: Border.all(
            color: isEnabled
                ? const Color.fromARGB(181, 66, 122, 120)
                : const Color.fromARGB(255, 163, 185, 187),
            width: 3,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isEnabled ? Colors.black54 : Colors.black45,
          ),
        ),
      ),
    );
  }
}

/// Shows a base64-encoded image (what the dashboard saves) or an http(s) URL.
class _PostImage extends StatefulWidget {
  const _PostImage({required this.data, this.height = 350});

  final String data;
  final double height;

  @override
  State<_PostImage> createState() => _PostImageState();
}

class _PostImageState extends State<_PostImage> {
  Uint8List? _bytes;

  @override
  void initState() {
    super.initState();
    _bytes = _decode(widget.data);
  }

  @override
  void didUpdateWidget(covariant _PostImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.data != widget.data) _bytes = _decode(widget.data);
  }

  // Decode once, not on every rebuild.
  Uint8List? _decode(String value) {
    final v = value.trim();
    if (v.isEmpty || v.startsWith("http")) return null;
    try {
      final comma = v.indexOf(",");
      return base64Decode(
        v.startsWith("data:") && comma != -1 ? v.substring(comma + 1) : v,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    const broken = Center(child: Icon(Icons.broken_image_outlined, size: 48));
    final url = widget.data.trim();

    Widget child;
    if (_bytes != null) {
      child = Image.memory(
        _bytes!,
        fit: BoxFit.cover,
        width: double.infinity,
        gaplessPlayback: true,
        errorBuilder: (context, error, stack) => broken,
      );
    } else if (url.startsWith("http")) {
      child = Image.network(
        url,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stack) => broken,
      );
    } else {
      child = broken;
    }

    return SizedBox(
      height: widget.height,
      width: double.infinity,
      child: child,
    );
  }
}
