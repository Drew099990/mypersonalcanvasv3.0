import "package:flutter/material.dart";
import "package:firebase_database/firebase_database.dart";

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String? _selectedPage;
  String? page = "unselected";
  String? _priceType = "free";
  late final Stream<DatabaseEvent> _messageStream;
  final TextEditingController _Title = TextEditingController();
  final TextEditingController _Description = TextEditingController();

  @override
  void initState() {
    super.initState();
    _messageStream = loadMessages.onValue;
  }

  DatabaseReference get loadMessages =>
      FirebaseDatabase.instance.ref("Sleepypanda/contact_messages");

  DatabaseReference addPost(String location) {
    return FirebaseDatabase.instance.ref("Sleepypanda/Posts/$location");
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
              Text(
                "  Messages",
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 43, 88, 49),
                ),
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
                      Text("  Clear Messages  "),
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
                            return Container(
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
                                  Text(email, style: TextStyle(fontSize: 12)),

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 100,
                        width: 100,
                        padding: EdgeInsets.all(20),
                        margin: EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(
                            width: 3,
                            color: const Color.fromARGB(179, 63, 62, 61),
                          ),
                        ),
                        child: Icon(Icons.add_a_photo_outlined),
                      ),
                      SizedBox(
                        height: 60,
                        width: screen.width * 0.7,
                        child: TextField(
                          controller: _Title,
                          enabled: true,
                          decoration: InputDecoration(
                            counterText: "Title",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      SizedBox(
                        height: 70,
                        width: screen.width * 0.6,
                        child: TextField(
                          controller: _Description,
                          maxLines: 3,
                          enabled: true,
                          decoration: InputDecoration(
                            counterText: "Description",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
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
                            onTap: () {
                              addPost(_selectedPage ?? "unselected").set({
                                "title": _Title.text,
                                "description": _Description.text,
                                "priceType": _priceType,
                              });
                            },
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
                                "Submit",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
