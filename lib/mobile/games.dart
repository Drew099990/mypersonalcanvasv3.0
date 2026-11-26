import "package:flutter/material.dart";

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _WaitlistState();
}

class _WaitlistState extends State<Game> {
  bool playable = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(176, 11, 99, 58),
        title: Text(
          "plug and play",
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
                  "our thrilling web and downloadable games Below ^0^",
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
                              playable
                                  ? Container(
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
                                      child: Text("Click and Play"),
                                    )
                                  : Container(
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
                                      child: Text("Download"),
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
    );
  }
}
