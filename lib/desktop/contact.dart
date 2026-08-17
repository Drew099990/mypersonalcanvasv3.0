import "package:flutter/material.dart";

class Dcontact extends StatelessWidget {
  const Dcontact({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Get in Touch",
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(199, 4, 29, 19),
          ),
        ),
        SizedBox(height: 40),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.44,
                      width: MediaQuery.of(context).size.width * 0.44,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          width: 3,
                          color: const Color.fromARGB(174, 41, 16, 7),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Leave a message",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(190, 63, 39, 8),
                            ),
                          ),
                          SizedBox(height: 30),
                          Text(
                            "Email:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextField(
                            enabled: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "message:",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextField(
                            enabled: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.08,
                      width: MediaQuery.of(context).size.width * 0.44,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),

                        border: Border.all(
                          width: 3,
                          color: const Color.fromARGB(174, 41, 16, 7),
                        ),
                      ),
                      child: Text(
                        "Submit",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.44,
                  height: MediaQuery.of(context).size.height * 0.54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(115, 24, 71, 40),
                    border: Border.all(
                      width: 3,
                      color: const Color.fromARGB(174, 41, 16, 7),
                    ),
                  ),
                  child: Text("2"),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
