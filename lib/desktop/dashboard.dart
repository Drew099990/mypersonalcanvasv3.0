import "package:flutter/material.dart";
import "package:firebase_database/firebase_database.dart";
import "package:flutter/services.dart";

class Ddashboard extends StatefulWidget {
  const Ddashboard({super.key});

  @override
  State<Ddashboard> createState() => _DdashboardState();
}

class _DdashboardState extends State<Ddashboard> {
  late final Stream<DatabaseEvent> _messageStream;

  @override
  void initState() {
    super.initState();
    _messageStream = FirebaseDatabase.instance
        .ref("Sleepypanda/contact_messages")
        .onValue;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F3),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(162, 4, 54, 42),
        title: const Text(
          "Dashboard",
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 4,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 1000;
          return SingleChildScrollView(
            padding: EdgeInsets.all(constraints.maxWidth < 600 ? 12 : 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1500),
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 9, child: _messagesSection()),
                          const SizedBox(width: 24),
                        ],
                      )
                    : Column(
                        children: [
                          _messagesSection(),
                          const SizedBox(height: 18),
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _messagesSection() {
    return StreamBuilder<DatabaseEvent>(
      stream: _messageStream,
      builder: (context, snapshot) {
        final messages = snapshot.data?.snapshot.children;
        final messageCount = messages?.length ?? 0;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8, bottom: 8),
              child: Badge(
                isLabelVisible: snapshot.hasData,
                label: Text("$messageCount"),
                backgroundColor: const Color.fromARGB(162, 4, 54, 42),
                child: const Text(
                  "Messages",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 43, 88, 49),
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 280,
              child: snapshot.hasError
                  ? Center(
                      child: Text("Unable to load messages: ${snapshot.error}"),
                    )
                  : !snapshot.hasData
                  ? const Center(child: CircularProgressIndicator())
                  : messageCount == 0
                  ? const Center(child: Text("No messages yet"))
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: messageCount,
                      itemBuilder: (context, index) {
                        final data =
                            messages!.elementAt(index).value
                                as Map<dynamic, dynamic>?;
                        if (data == null) return const SizedBox.shrink();

                        return _messageCard(
                          email: data["email"]?.toString() ?? "",
                          message: data["message"]?.toString() ?? "",
                          timestamp: data["timestamp"]?.toString() ?? "",
                          app: data["app"]?.toString() ?? "here",
                        );
                      },
                    ),
            ),

            Text(
              "End of messages",
              style: TextStyle(fontSize: 10, color: Colors.black45),
            ),

            SizedBox(height: 100),

            Center(
              child: Row(
                spacing: 20,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: () {
                      FirebaseDatabase.instance
                          .ref("Sleepypanda/contact_messages")
                          .remove();
                    },
                    child: Container(
                      padding: EdgeInsets.fromLTRB(20, 10, 20, 10),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(132, 17, 73, 56),

                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(width: 2, color: Colors.black45),
                      ),
                      child: Text(
                        "Clear Messages",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: const Color.fromARGB(179, 39, 39, 39),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _messageCard({
    required String email,
    required String message,
    required String timestamp,
    required String app,
  }) {
    final visibleTimestamp = timestamp.isEmpty
        ? "Unknown"
        : timestamp.substring(0, timestamp.length < 19 ? timestamp.length : 19);

    return Container(
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.all(10),
      width: 300,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          width: 3,
          color: const Color.fromARGB(162, 4, 54, 42),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                email,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12),
              ),
              InkWell(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: email)).then((_) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Email copied")),
                    );
                  });
                },
                child: Icon(Icons.copy, size: 15, color: Colors.black45),
              ),
            ],
          ),
          const Divider(height: 18),
          Expanded(
            child: SingleChildScrollView(
              child: Text(message, style: const TextStyle(height: 1.4)),
            ),
          ),
          const Divider(height: 18),
          Text(
            "from $app",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: Colors.black45),
          ),
          Text(
            "Sent at: $visibleTimestamp",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10, color: Colors.black45),
          ),
        ],
      ),
    );
  }
}
