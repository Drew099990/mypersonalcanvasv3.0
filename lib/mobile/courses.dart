import "package:flutter/material.dart";

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _WaitlistState();
}

class _WaitlistState extends State<Courses> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "Courses",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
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
                    "Learn from our vast categories Below ^_~",
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: Colors.black45,
                    ),
                  ),
                ),
              ),
              Divider(color: const Color.fromARGB(141, 25, 114, 28)),
              SizedBox(height: 10),
              Container(
                height: MediaQuery.of(context).size.height * 0.8,
                width: MediaQuery.of(context).size.width * 0.9,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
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
                                "( Huddle )",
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
                                "  Summary of app i am the one ",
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
                                  padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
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
                                InkWell(
                                  onTap: () {
                                    showDialog(
                                      context: context,
                                      builder: (_) => AlertDialog(
                                        content: Container(
                                          height: 480,
                                          child: Column(
                                            children: [
                                              Text("Create an Account"),
                                              Expanded(
                                                child: Center(
                                                  child: Container(
                                                    child: SingleChildScrollView(
                                                      child: Column(
                                                        children: [
                                                          Text("Email"),
                                                          SizedBox(height: 10),
                                                          TextField(
                                                            decoration:
                                                                InputDecoration(
                                                                  border:
                                                                      OutlineInputBorder(),
                                                                ),
                                                          ),
                                                          Text("Password"),
                                                          SizedBox(height: 10),
                                                          TextField(
                                                            decoration:
                                                                InputDecoration(
                                                                  border:
                                                                      OutlineInputBorder(),
                                                                ),
                                                          ),
                                                          Text("re-Password"),
                                                          SizedBox(height: 10),
                                                          TextField(
                                                            decoration:
                                                                InputDecoration(
                                                                  border:
                                                                      OutlineInputBorder(),
                                                                ),
                                                          ),
                                                          Container(
                                                            margin:
                                                                EdgeInsets.all(
                                                                  15,
                                                                ),
                                                            padding:
                                                                EdgeInsets.fromLTRB(
                                                                  20,
                                                                  7,
                                                                  20,
                                                                  7,
                                                                ),
                                                            decoration:
                                                                BoxDecoration(
                                                                  border:
                                                                      Border.all(
                                                                        width:
                                                                            3,
                                                                      ),
                                                                ),
                                                            child: Text(
                                                              "Create",
                                                            ),
                                                          ),
                                                          Text(
                                                            "Note: accounts can be created on Mobile but Access to the courses is only Available on Desktop",
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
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
                                    child: Text("Enroll in"),
                                  ),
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
