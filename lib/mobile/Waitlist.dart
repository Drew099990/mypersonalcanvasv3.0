import "package:firebase_core/firebase_core.dart";
import "package:firebase_database/firebase_database.dart";
import "package:flutter/material.dart";

class Waitlist extends StatefulWidget {
  const Waitlist({super.key});

  @override
  State<Waitlist> createState() => _WaitlistState();
}

class _WaitlistState extends State<Waitlist> {
  static const String _databaseUrl =
      "https://my-personal-canvas-default-rtdb.firebaseio.com/";

  late final Stream<DatabaseEvent> _waitlistStream;

  @override
  void initState() {
    super.initState();
    _waitlistStream = FirebaseDatabase.instanceFor(
      app: Firebase.app(),
      databaseURL: _databaseUrl,
    ).ref("Sleepypanda/Posts/Waitlist").onValue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "Waitlists",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(248, 234, 244, 248),
              Color.fromARGB(255, 220, 243, 226),
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Sign up to be a Beta-Tester for any of the Apps Below",
                  style: TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.black45,
                  ),
                ),
              ),
            ),
            Divider(color: const Color.fromARGB(141, 25, 114, 28)),
            SizedBox(height: 10),
            StreamBuilder<DatabaseEvent>(
              stream: _waitlistStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Text("Error loading waitlist: ${snapshot.error}");
                }
                if (!snapshot.hasData) {
                  return const CircularProgressIndicator();
                }

                final post = snapshot.data!.snapshot;
                return Container(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: MediaQuery.of(context).size.width * 0.9,
                  child: ListView.builder(
                    itemCount: post.value == null ? 0 : 1,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final title =
                          post.child("title").value?.toString() ??
                          post.key ??
                          "( Studipal )";
                      final description =
                          post.child("description").value?.toString() ??
                          "Summary of app i am the one";
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          width: 280,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: AlignmentGeometry.bottomLeft,
                              colors: [
                                const Color.fromARGB(255, 87, 139, 119),
                                Color.fromARGB(146, 119, 160, 144),
                              ],
                            ),

                            border: Border.all(
                              width: 2,
                              color: const Color.fromARGB(66, 2, 51, 36),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            children: [
                              Container(
                                clipBehavior: Clip.antiAlias,
                                height: 250,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    width: 2,
                                    color: const Color.fromARGB(158, 1, 22, 17),
                                  ),

                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: AssetImage("lib/assets/logo.jpg"),
                                  ),
                                ),
                              ),
                              SizedBox(height: 5),
                              ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(15),

                                child: Text(
                                  title,
                                  style: TextStyle(
                                    color: Colors.black54,
                                    letterSpacing: 3,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    background: Paint()
                                      ..color = const Color.fromARGB(
                                        157,
                                        237,
                                        247,
                                        240,
                                      ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 15),
                              ClipRRect(
                                borderRadius: BorderRadiusGeometry.circular(15),
                                child: Text(
                                  description,
                                  style: TextStyle(
                                    color: Colors.black45,
                                    background: Paint()
                                      ..color = const Color.fromARGB(
                                        255,
                                        161,
                                        189,
                                        173,
                                      ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                spacing: 10,
                                children: [
                                  Container(
                                    padding: EdgeInsets.fromLTRB(
                                      15,
                                      10,
                                      15,
                                      10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white54,
                                      border: Border.all(
                                        color: const Color.fromARGB(
                                          181,
                                          29,
                                          71,
                                          40,
                                        ),
                                        width: 3,
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),

                                    child: Text("Watch Demo"),
                                  ),
                                  Container(
                                    padding: EdgeInsets.fromLTRB(
                                      15,
                                      10,
                                      15,
                                      10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white54,
                                      border: Border.all(
                                        color: const Color.fromARGB(
                                          181,
                                          29,
                                          71,
                                          40,
                                        ),
                                        width: 3,
                                      ),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: Text("Become beta Tester"),
                                  ),
                                ],
                              ),
                              SizedBox(height: 5),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
