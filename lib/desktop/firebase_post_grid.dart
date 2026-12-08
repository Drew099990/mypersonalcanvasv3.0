import "dart:convert";

import "package:firebase_database/firebase_database.dart";
import "package:flutter/material.dart";

class FirebasePost {
  const FirebasePost({
    required this.key,
    required this.title,
    required this.description,
    required this.image,
    required this.downloadLink,
    required this.websiteLink,
    required this.googleDriveLink,
    required this.githubLink,
  });

  factory FirebasePost.fromSnapshot(DataSnapshot snapshot) {
    String read(String field) => snapshot.child(field).value?.toString() ?? "";

    final title = read("title").trim();
    return FirebasePost(
      key: snapshot.key ?? "",
      title: title.isEmpty ? snapshot.key ?? "( App Name )" : title,
      description: read("description"),
      image: read("img"),
      downloadLink: read("downloadLink"),
      websiteLink: read("websiteLink"),
      googleDriveLink: read("googleDriveLink"),
      githubLink: read("githubLink"),
    );
  }

  final String key;
  final String title;
  final String description;
  final String image;
  final String downloadLink;
  final String websiteLink;
  final String googleDriveLink;
  final String githubLink;
}

class FirebasePostGrid extends StatelessWidget {
  const FirebasePostGrid({
    required this.postType,
    required this.emptyMessage,
    required this.itemBuilder,
    super.key,
  });

  final String postType;
  final String emptyMessage;
  final Widget Function(BuildContext context, FirebasePost post) itemBuilder;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DatabaseEvent>(
      stream: FirebaseDatabase.instance
          .ref("Sleepypanda/Posts/$postType")
          .onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Text("Error loading $postType: ${snapshot.error}"),
          );
        }
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: CircularProgressIndicator(
                color: Color.fromARGB(159, 0, 0, 0),
              ),
            ),
          );
        }

        final root = snapshot.data!.snapshot;
        final posts = <FirebasePost>[
          if (root.child("title").exists) FirebasePost.fromSnapshot(root),
          ...root.children
              .where((post) => post.value is Map)
              .map(FirebasePost.fromSnapshot),
        ];
        if (posts.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Text(emptyMessage),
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
                  itemBuilder(context, posts[index]),
            );
          },
        );
      },
    );
  }
}

class FirebasePostImage extends StatelessWidget {
  const FirebasePostImage({required this.data, super.key});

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
