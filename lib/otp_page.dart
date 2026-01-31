import 'package:flutter/material.dart';
import 'widgets.dart';

class OtpPage extends StatefulWidget {
  const OtpPage({super.key});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final c1 = TextEditingController();
  final c2 = TextEditingController();
  final c3 = TextEditingController();
  final c4 = TextEditingController();

  final f1 = FocusNode();
  final f2 = FocusNode();
  final f3 = FocusNode();
  final f4 = FocusNode();

  bool get filled =>
      c1.text.isNotEmpty && c2.text.isNotEmpty && c3.text.isNotEmpty && c4.text.isNotEmpty;

  @override
  void initState() {
    super.initState();
    // UI refresh when typing
    for (final c in [c1, c2, c3, c4]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [c1, c2, c3, c4]) {
      c.dispose();
    }
    for (final f in [f1, f2, f3, f4]) {
      f.dispose();
    }
    super.dispose();
  }

  void verify() {
    FocusScope.of(context).unfocus();
    // demo
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Code: ${c1.text}${c2.text}${c3.text}${c4.text}")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: BackBtn(onTap: () => Navigator.pop(context)),
                ),
                const SizedBox(height: 18),
                const Text("Verify Phone",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                const Text(
                  "Code has been sent to +6281375112234",
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 22),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OtpInputBox(controller: c1, focusNode: f1, next: f2),
                    OtpInputBox(controller: c2, focusNode: f2, prev: f1, next: f3),
                    OtpInputBox(controller: c3, focusNode: f3, prev: f2, next: f4),
                    OtpInputBox(controller: c4, focusNode: f4, prev: f3),
                  ],
                ),

                const SizedBox(height: 22),
                const Text("Didn't get OTP Code ?",
                    style: TextStyle(color: Colors.black87)),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Resend Code",
                    style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800),
                  ),
                ),

                const Spacer(),
                PrimaryBtn(
                  text: "Verify",
                  enabled: filled,
                  onTap: filled ? verify : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
