import 'package:flutter/material.dart';
import 'phone_page.dart';
import 'widgets.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBg(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Column(
              children: [
                const TolkiBrand(),
                const Spacer(),
                Image.asset('assets/tolki.png', height: 280),
                const SizedBox(height: 22),
                const Text(
                  "Let’s start the chat!",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Connect with friends and family securely\nand and private, enjoy!",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54, height: 1.35),
                ),
                const Spacer(),
                PrimaryBtn(
                  text: "Get started",

                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PhonePage()),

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
