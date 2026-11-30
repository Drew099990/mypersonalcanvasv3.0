import "package:flutter/material.dart";

class RCourse extends StatelessWidget {
  RCourse({super.key});
  bool _paid = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(248, 234, 244, 248),
                  Color.fromARGB(255, 220, 243, 226),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Icon(Icons.arrow_back, size: 30),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        padding: EdgeInsets.fromLTRB(5, 0, 5, 0),
                        width: 120,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(width: 2, color: Colors.black38),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(_paid ? "Paid Access" : "Free Access"),
                            Icon(Icons.school, size: 30),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.9,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 20,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: EdgeInsets.fromLTRB(100, 15, 100, 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.black87,
                            ),
                            child: Text(
                              "Access Learning Material for the Course",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.fromLTRB(150, 15, 150, 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.black87,
                            ),
                            child: Text(
                              "Access My Demo Code",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          Text('OR'),
                          Container(
                            width: MediaQuery.of(context).size.width * 0.3,
                            padding: EdgeInsets.fromLTRB(30, 15, 30, 15),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),

                              color: const Color.fromARGB(174, 0, 0, 0),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "Leave a Question",
                                  style: TextStyle(color: Colors.white54),
                                ),
                                SizedBox(height: 20),
                                Text(
                                  "Email",
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                Text(
                                  "Message",
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextField(
                                  maxLines: 4,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                SizedBox(height: 20),

                                Container(
                                  padding: EdgeInsets.fromLTRB(30, 15, 30, 15),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: Colors.black87,
                                  ),
                                  child: Text(
                                    "Submit",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
