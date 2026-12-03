import "dart:convert";
import "dart:io";
import "dart:typed_data";

import "package:file_picker/file_picker.dart";
import "package:flutter/material.dart";
import "package:firebase_database/firebase_database.dart";
import "package:flutter/services.dart";
import "package:firebase_core/firebase_core.dart";
import "package:flutter/foundation.dart" show compute;
import "package:image/image.dart" as imglib;

/// Shrinks the image so it is small enough to store in Realtime Database.
Uint8List _resizeToJpeg(Uint8List bytes) {
  final decoded = imglib.decodeImage(bytes);
  if (decoded == null) throw Exception("Unsupported image format");
  final upright = imglib.bakeOrientation(decoded);
  final resized = upright.width > 600
      ? imglib.copyResize(upright, width: 600)
      : upright;
  return Uint8List.fromList(imglib.encodeJpg(resized, quality: 70));
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String? _selectedPage;
  String? page = "unselected";
  String? _priceType = "free";
  bool _isSubmittingPost = false;
  String? _filePath; // local path of the picked image (not saved to the DB)
  String? _fileName;

  late final Stream<DatabaseEvent> _messageStream;
  final TextEditingController _Title = TextEditingController();
  final TextEditingController _Description = TextEditingController();
  final TextEditingController _DownloadLink = TextEditingController();
  final TextEditingController _GithubLink = TextEditingController();
  final TextEditingController _GoogleDriveLink = TextEditingController();
  final TextEditingController _WebsiteLink = TextEditingController();

  @override
  void initState() {
    super.initState();
    _messageStream = loadMessages.onValue.asBroadcastStream();
  }

  DatabaseReference get loadMessages =>
      FirebaseDatabase.instance.ref("Sleepypanda/contact_messages");

  DatabaseReference addPost(String location) {
    return FirebaseDatabase.instance.ref("Sleepypanda/Posts/$location");
  }

  /// Reads the picked image, shrinks it, and returns it as a base64 string.
  Future<String> _encodeImage(String localPath) async {
    final file = File(localPath);
    if (!await file.exists()) {
      throw Exception("Picked file no longer exists: $localPath");
    }
    final bytes = await file.readAsBytes();
    final jpg = await compute(_resizeToJpeg, bytes);
    return base64Encode(jpg);
  }

  Future<void> _submitPost() async {
    final location = _selectedPage;
    final messenger = ScaffoldMessenger.of(context);
    if (location == null) {
      messenger.showSnackBar(
        const SnackBar(content: Text("Choose a page before submitting.")),
      );
      return;
    }

    setState(() => _isSubmittingPost = true);

    try {
      // Encode the image first, then store it in the post.
      String imageData = "";
      final localPath = _filePath;
      if (localPath != null) {
        imageData = await _encodeImage(localPath);
      }

      final post = <String, Object?>{
        "img": imageData,
        "title": _Title.text.trim(),
        "description": _Description.text.trim(),
        "downloadLink": _DownloadLink.text.trim(),
        "githubLink": _GithubLink.text.trim(),
        "googleDriveLink": _GoogleDriveLink.text.trim(),
        "websiteLink": _WebsiteLink.text.trim(),
        "priceType": _priceType,
      };

      await addPost(location).push().set(post);
      if (!mounted) return;

      _Title.clear();
      _Description.clear();
      _DownloadLink.clear();
      _GithubLink.clear();
      _GoogleDriveLink.clear();
      _WebsiteLink.clear();
      setState(() {
        _isSubmittingPost = false;
        _filePath = null;
        _fileName = null;
      });
      messenger.showSnackBar(
        SnackBar(content: Text("Post added to $location.")),
      );
    } on FirebaseException catch (error) {
      if (!mounted) return;
      setState(() => _isSubmittingPost = false);
      messenger.showSnackBar(
        SnackBar(
          content: Text("Could not add post: ${error.message ?? error.code}"),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSubmittingPost = false);
      messenger.showSnackBar(
        SnackBar(content: Text("Could not add post: $error")),
      );
    }
  }

  @override
  void dispose() {
    _Title.dispose();
    _Description.dispose();
    _DownloadLink.dispose();
    _GithubLink.dispose();
    _GoogleDriveLink.dispose();
    _WebsiteLink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size screen = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(162, 4, 54, 42),
        title: Text(
          "Dashboard",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: ListView(
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              StreamBuilder<DatabaseEvent>(
                stream: _messageStream,
                builder: (context, snapshot) {
                  final int messageCount =
                      snapshot.hasData && snapshot.data!.snapshot.value != null
                      ? snapshot.data!.snapshot.children.length
                      : 0;

                  return Badge(
                    isLabelVisible: messageCount > 0,
                    backgroundColor: const Color.fromARGB(255, 43, 88, 49),
                    label: Text(
                      messageCount.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        "Messages",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 43, 88, 49),
                        ),
                      ),
                    ),
                  );
                },
              ),
              Container(
                margin: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    width: 3,
                    color: const Color.fromARGB(29, 0, 0, 0),
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    loadMessages.remove();
                  },
                  child: Row(
                    children: [
                      Text(
                        "  Clear Messages  ",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                      Icon(Icons.clear_outlined, color: Colors.black45),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(4.0),
            child: SizedBox(
              height: screen.height * 0.3,

              child: StreamBuilder<DatabaseEvent>(
                stream: _messageStream,
                builder:
                    (
                      BuildContext context,
                      AsyncSnapshot<DatabaseEvent> snapshot,
                    ) {
                      if (snapshot.hasError) {
                        return Center(
                          child: Text(
                            "Unable to load messages: ${snapshot.error}",
                          ),
                        );
                      }
                      if (snapshot.data == null ||
                          snapshot.data!.snapshot.value == null) {
                        return const Center(
                          child: Text("No messages available."),
                        );
                      }

                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: snapshot.data!.snapshot.children.length,
                        itemBuilder: (context, index) {
                          final messageSnapshot = snapshot
                              .data!
                              .snapshot
                              .children
                              .elementAt(index);
                          final messageData =
                              messageSnapshot.value as Map<dynamic, dynamic>?;

                          if (messageData != null) {
                            final email = messageData['email'] ?? '';
                            final message = messageData['message'] ?? '';
                            final timestamp = messageData['timestamp'] ?? '';
                            final app = messageData['app'] ?? 'here';
                            return InkWell(
                              onTap: () {
                                Clipboard.setData(ClipboardData(text: email));

                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    backgroundColor: Color.fromARGB(
                                      29,
                                      4,
                                      20,
                                      4,
                                    ),
                                    content: Text("Email copied to clipboard!"),
                                  ),
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(10),
                                margin: EdgeInsets.all(10),
                                width: screen.width * 0.4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 3,
                                    color: const Color.fromARGB(162, 4, 54, 42),
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      email,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black54,
                                      ),
                                    ),

                                    Divider(height: 10),

                                    Text(message),
                                    Expanded(child: SizedBox(height: 0)),
                                    Text(
                                      "from $app",
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.black45,
                                      ),
                                    ),
                                    Text(
                                      "Sent at: $timestamp".substring(0, 19),
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: Colors.black45,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        },
                      );
                    },
              ),
            ),
          ),

          //bottom half
          Container(
            height: screen.height * 0.55,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentGeometry.bottomStart,
                colors: [
                  const Color.fromARGB(162, 4, 54, 42),
                  const Color.fromARGB(160, 74, 129, 115),
                ],
              ),
            ),
            child: Column(
              children: [
                Divider(
                  color: const Color.fromARGB(151, 0, 0, 0),
                  thickness: 2,
                  height: 2,
                ),
                Text(
                  "----entry to (${page!})---- ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                    background: Paint()
                      ..color = const Color.fromARGB(207, 222, 223, 213),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  margin: EdgeInsets.all(10),

                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 204, 207, 204),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      width: 3,
                      color: const Color.fromARGB(115, 52, 97, 59),
                    ),
                  ),
                  width: screen.width,
                  height: screen.height * 0.45,
                  child: SingleChildScrollView(
                    child: Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 6),
                        SizedBox(
                          height: 60,
                          width: screen.width * 0.6,
                          child: TextField(
                            controller: _Title,
                            enabled: true,
                            decoration: InputDecoration(
                              counterText: "Title",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 70,
                          width: screen.width * 0.6,
                          child: TextField(
                            controller: _Description,
                            maxLines: 6,
                            enabled: true,
                            decoration: InputDecoration(
                              counterText: "Description",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        _selectedPage == "Courses"
                            ? SizedBox(
                                height: 70,
                                width: screen.width * 0.6,
                                child: TextField(
                                  controller: _GoogleDriveLink,
                                  maxLines: 6,
                                  enabled: true,
                                  decoration: InputDecoration(
                                    counterText: "Google Drive Link",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              )
                            : SizedBox(
                                height: 70,
                                width: screen.width * 0.6,
                                child: TextField(
                                  controller: _DownloadLink,
                                  maxLines: 6,
                                  enabled: true,
                                  decoration: InputDecoration(
                                    counterText: "Download Link",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                        _selectedPage == "Courses"
                            ? SizedBox(
                                height: 70,
                                width: screen.width * 0.6,
                                child: TextField(
                                  controller: _GithubLink,
                                  maxLines: 6,
                                  enabled: true,
                                  decoration: InputDecoration(
                                    counterText: "Github Link",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              )
                            : SizedBox(
                                height: 70,
                                width: screen.width * 0.6,
                                child: TextField(
                                  controller: _WebsiteLink,
                                  maxLines: 6,
                                  enabled: true,
                                  decoration: InputDecoration(
                                    counterText: "Website Link",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                              ),
                        SizedBox(height: 5),
                        Row(
                          spacing: 7,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            InkWell(
                              onTap: () {
                                FilePicker.pickFiles(type: FileType.image)
                                    .then((result) {
                                      if (result != null && result.isNotEmpty) {
                                        final file = result.first;
                                        setState(() {
                                          _filePath = file.path;
                                          _fileName = file.name;
                                        });
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  "Selected file: ${file.name}",
                                                ),
                                              ),
                                            );
                                      } else {
                                        // User canceled the picker
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text("No file selected."),
                                          ),
                                        );
                                      }
                                    })
                                    .catchError((error) {
                                      print("Error picking file: $error");
                                    });
                              },
                              child: Container(
                                padding: EdgeInsets.all(6),
                                margin: EdgeInsets.fromLTRB(0, 0, 20, 0),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    width: 3,
                                    color: Colors.black45,
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Icon(
                                  _filePath == null
                                      ? Icons.add_a_photo_outlined
                                      : Icons.check_circle_outline,
                                  color: _filePath == null
                                      ? Colors.black45
                                      : const Color.fromARGB(141, 35, 78, 67),
                                ),
                              ),
                            ),

                            DropdownButton(
                              value: _priceType,
                              hint: Text("Text"),
                              items: [
                                DropdownMenuItem(
                                  value: "free",
                                  child: Text("Free"),
                                ),
                                DropdownMenuItem(
                                  value: "Paid",
                                  child: Text("Paid"),
                                ),
                              ],
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() {
                                  _priceType = value;
                                  page = value;
                                });
                              },
                            ),
                            DropdownButton(
                              value: _selectedPage,
                              hint: Text("choose page"),
                              items: [
                                DropdownMenuItem(
                                  value: "Apps",
                                  child: Text("Apps"),
                                ),
                                DropdownMenuItem(
                                  value: "Courses",
                                  child: Text("Courses"),
                                ),
                                DropdownMenuItem(
                                  value: "Games",
                                  child: Text("Games"),
                                ),
                                DropdownMenuItem(
                                  value: "Waitlist",
                                  child: Text("Wait List"),
                                ),
                              ],
                              onChanged: (value) {
                                if (value == null) return;
                                setState(() {
                                  _selectedPage = value;
                                  page = value;
                                });
                              },
                            ),
                            InkWell(
                              onTap: _isSubmittingPost ? null : _submitPost,
                              child: Container(
                                margin: EdgeInsets.fromLTRB(10, 0, 0, 0),
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 3,
                                    color: Colors.black45,
                                  ),
                                ),
                                child: Text(
                                  _isSubmittingPost
                                      ? "Submitting..."
                                      : "Submit",
                                  style: TextStyle(fontWeight: FontWeight.bold),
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
          ),
        ],
      ),
    );
  }
}
