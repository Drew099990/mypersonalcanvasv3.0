import "package:firebase_database/firebase_database.dart";
import "package:flutter/material.dart";

class Waitlist extends StatefulWidget {
  const Waitlist({super.key});

  @override
  State<Waitlist> createState() => _WaitlistState();
}

class _WaitlistState extends State<Waitlist> {
  late final Stream<DatabaseEvent> _waitlistStream;

  @override
  void initState() {
    super.initState();
    _waitlistStream = FirebaseDatabase.instance
        .ref("Sleepypanda/Posts/Waitlist")
        .onValue;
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
            Expanded(
              child: StreamBuilder<DatabaseEvent>(
                stream: _waitlistStream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text("Error loading waitlist: ${snapshot.error}"),
                    );
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final root = snapshot.data!.snapshot;
                  if (root.value == null) {
                    return const Center(child: Text("No waitlist available."));
                  }
                  final posts = <DataSnapshot>[
                    if (root.child("title").exists) root,
                    ...root.children.where((post) => post.value is Map),
                  ];

                  return SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    child: ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        final title =
                            post.child("title").value?.toString() ??
                            "( App Name )";
                        final description =
                            post.child("description").value?.toString() ??
                            "App Description";

                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            clipBehavior: Clip.antiAlias,
                            width: 280,
                            decoration: BoxDecoration(
                              color: Colors.transparent,
                              border: Border.all(
                                width: 2,
                                color: const Color.fromARGB(66, 2, 51, 36),
                              ),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Column(
                              children: [
                                Opacity(
                                  opacity: 0.7,
                                  child: Container(
                                    clipBehavior: Clip.antiAlias,
                                    height: 250,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: const Color.fromARGB(
                                          158,
                                          1,
                                          22,
                                          17,
                                        ),
                                      ),
                                      image: DecorationImage(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                          "lib/assets/logo.jpg",
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 5),
                                ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    15,
                                  ),
                                  child: Text(
                                    " $title ".toUpperCase(),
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
                                SizedBox(height: 20),
                                ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    15,
                                  ),
                                  child: Container(
                                    color: Colors.white54,
                                    child: Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Text(
                                        description,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.black87,
                                          background: Paint()
                                            ..color = const Color.fromARGB(
                                              164,
                                              252,
                                              253,
                                              253,
                                            ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 30),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 10,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                              const SnackBar(
                                                backgroundColor: Color.fromARGB(
                                                  111,
                                                  3,
                                                  31,
                                                  25,
                                                ),
                                                content: Text(
                                                  "Demo is not available yet!",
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
                                              138,
                                              161,
                                              152,
                                            ),
                                            width: 3,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Text("Watch Demo"),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) =>
                                              BetaSignupDialog(appName: title),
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
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Text("Become beta Tester"),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 15),
                              ],
                            ),
                          ),
                        );
                      },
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

class BetaSignupDialog extends StatefulWidget {
  const BetaSignupDialog({super.key, required this.appName});

  final String appName;

  @override
  State<BetaSignupDialog> createState() => _BetaSignupDialogState();
}

class _BetaSignupDialogState extends State<BetaSignupDialog> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      await FirebaseDatabase.instance
          .ref("Sleepypanda/contact_messages")
          .push()
          .set({
            "email": _emailController.text.trim(),
            "message": "User signed up for beta waitlist",
            "app": widget.appName,
            "timestamp": DateTime.now().toIso8601String(),
          });

      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text("You're on the ${widget.appName} beta waitlist!"),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      messenger.showSnackBar(
        const SnackBar(
          content: Text("Could not submit your email. Please try again."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.8,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Become a Beta Tester",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(197, 16, 44, 28),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  "Enter your email to sign up for ${widget.appName} (～￣▽￣)～.",
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _emailController,
                  enabled: !_isSubmitting,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    hintText: "sleepy@panda.com",
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  validator: (value) {
                    final email = value?.trim() ?? "";
                    if (email.isEmpty) return "Email is required";
                    if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$")
                        .hasMatch(email)) {
                      return "Enter a valid email";
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    TextButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ),
                    FilledButton(
                      onPressed: _isSubmitting ? null : _submit,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color.fromARGB(166, 11, 81, 99),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text("Submit"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
