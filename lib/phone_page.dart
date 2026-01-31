import 'package:flutter/material.dart';
import 'otp_page.dart';
import 'widgets.dart';

class PhonePage extends StatefulWidget {
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  final phoneC = TextEditingController();

  @override
  void dispose() {
    phoneC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    BackBtn(onTap: () => Navigator.pop(context)),
                    const SizedBox(width: 8),
                    const TolkiBrand(compact: true),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  "Hi! welcome to Tolki",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                const Text("Create your account",
                    style: TextStyle(color: Colors.black54)),
                const SizedBox(height: 28),
                const Text("Enter your phone number",
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),

                PhonePill(controller: phoneC),

                const SizedBox(height: 10),
                const Text(
                  "Securing your personal information is our priority.",
                  style: TextStyle(color: Colors.black54, fontSize: 12),
                ),
                const Spacer(),
                PrimaryBtn(
                  text: "Next",
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OtpPage()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
