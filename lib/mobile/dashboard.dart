import "package:flutter/material.dart";

class Dashboard extends StatefulWidget {
  Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  String? _selectedvalue;
  String? page = "unselected";
  String? value = "free";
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
          Text(
            "  Messages",
            textAlign: TextAlign.left,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 43, 88, 49),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(4.0),
            child: SizedBox(
              height: screen.height * 0.3,

              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Container(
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
                          "sleepypanda@gmail.com",
                          style: TextStyle(fontSize: 12),
                        ),

                        Divider(height: 10),

                        Text(
                          "hi i was just getting in contact to thank you for ",
                        ),
                      ],
                    ),
                  ),
                  Container(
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
                          "sleepypanda@gmail.com",
                          style: TextStyle(fontSize: 12),
                        ),

                        Divider(height: 10),

                        Text(
                          "hi i was just getting in contact to thank you for ",
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(10),
                    width: screen.width * 0.4,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(width: 3, color: Colors.black45),
                    ),
                    child: Text("hi"),
                  ),
                ],
              ),
            ),
          ),

          //bottom half
          Container(
            color: const Color.fromARGB(162, 4, 54, 42),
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
                            value: value,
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
                              setState(() {
                                _selectedvalue = value!;
                                page = value;
                              });
                            },
                          ),
                          DropdownButton(
                            value: _selectedvalue,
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
                              setState(() {
                                _selectedvalue = value!;
                                page = value;
                              });
                            },
                          ),
                          Container(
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
