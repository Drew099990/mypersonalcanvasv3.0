import "package:flutter/material.dart";
import "package:firebase_database/firebase_database.dart";

import "firebase_post_grid.dart";
import "hover_effect.dart";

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
          FirebasePostGrid(
            postType: "Waitlist",
            emptyMessage: "No waitlist available.",
            itemBuilder: (context, post) => _WaitlistPostCard(post: post),
          ),
        ],
      ),
    );
  }
}

class _WaitlistPostCard extends StatelessWidget {
  const _WaitlistPostCard({required this.post});

  final FirebasePost post;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              colors: [
                Color.fromARGB(255, 78, 131, 110),
                Color.fromARGB(146, 57, 122, 97),
              ],
            ),
            border: Border.all(width: 3, color: Colors.black26),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Container(
                  width: double.infinity,
                  height: constraints.maxHeight * 0.42,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("lib/assets/logo.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          post.title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                            color: Color.fromARGB(157, 0, 0, 0),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            post.description,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontStyle: FontStyle.italic,
                              fontWeight: FontWeight.w300,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: DesktopHoverEffect(
                          child: InkWell(
                            onTap: () => showDialog<void>(
                              context: context,
                              builder: (context) =>
                                  _BetaSignupDialog(appName: post.title),
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white54,
                                border: Border.all(
                                  color: Colors.black54,
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Text(
                                "become a Beta Tester?",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(197, 0, 0, 0),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BetaSignupDialog extends StatefulWidget {
  const _BetaSignupDialog({required this.appName});

  final String appName;

  @override
  State<_BetaSignupDialog> createState() => _BetaSignupDialogState();
}

class _BetaSignupDialogState extends State<_BetaSignupDialog> {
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
    return AlertDialog(
      insetPadding: const EdgeInsets.all(24),
      title: const Text(
        "Become a Beta Tester",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(197, 16, 44, 28),
        ),
      ),
      content: SizedBox(
        width: 360,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Enter your email to signup for ${widget.appName} (～￣▽￣)～."),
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
                  if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$").hasMatch(email)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      actions: [
        DesktopHoverEffect(
          child: TextButton(
            onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
            child: const Text(
              "Cancel",
              style: TextStyle(color: Colors.black54),
            ),
          ),
        ),
        DesktopHoverEffect(
          child: FilledButton(
            onPressed: _isSubmitting ? null : _submit,
            style: FilledButton.styleFrom(
              backgroundColor: const Color.fromARGB(166, 11, 81, 99),
            ),
            child: _isSubmitting
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color.fromARGB(160, 65, 111, 138),
                    ),
                  )
                : const Text("Submit"),
          ),
        ),
      ],
    );
  }
}
