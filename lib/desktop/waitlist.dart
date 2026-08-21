import "package:flutter/material.dart";

class Dwaitlist extends StatelessWidget {
  const Dwaitlist({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const Text(
            "--- Share your thoughts on currently available apps for Beta testing in development, lets build together ^_~ ---",
          ),
          GridView.builder(
            padding: const EdgeInsets.all(20),
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(), // important inside SingleChildScrollView
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
              mainAxisSpacing: 12,
            ),
            itemCount: 10,
            itemBuilder: (BuildContext context, int index) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final double parentHeight = constraints.maxHeight;

                  return Container(
                    margin: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: AlignmentGeometry.topCenter,
                        colors: [
                          const Color.fromARGB(255, 72, 128, 106),
                          Color.fromARGB(146, 69, 128, 105),
                        ],
                      ),
                      border: Border.all(width: 3, color: Colors.black26),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        // Image takes half the height
                        Container(
                          width: double.infinity,
                          height: parentHeight * 0.6,
                          decoration: BoxDecoration(
                            border: Border.symmetric(
                              horizontal: BorderSide(width: 2),
                            ),
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                            image: const DecorationImage(
                              image: AssetImage("lib/assets/logo.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        // Rest of the content
                        const SizedBox(height: 8),
                        Container(
                          padding: EdgeInsets.all(4),
                          width: parentHeight * 0.7,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),

                          child: Container(
                            width: parentHeight * 0.7,
                            color: const Color.fromARGB(220, 222, 233, 223),
                            child: const Text(
                              "Title of app",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.all(10),
                          width: parentHeight * 0.8,
                          height: parentHeight * 0.1,

                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(0),
                          ),
                          child: const Text(
                            "i was a random taste word",
                            style: TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w300,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(15, 10, 15, 10),
                              decoration: BoxDecoration(
                                color: Colors.white54,
                                border: Border.all(
                                  color: const Color.fromARGB(181, 29, 71, 40),
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                "watch demo",
                                style: TextStyle(fontWeight: FontWeight.w400),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white54,
                                border: Border.all(
                                  color: Colors.black54,
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Text(
                                "become a Beta Tester?",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: const Color.fromARGB(197, 0, 0, 0),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
