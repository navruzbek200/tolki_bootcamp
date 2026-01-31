import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppColors {
  static const primary = Color(0xFF5B6CFF);
  static const pill = Color(0xFFF1F2F7);
  static const stroke = Color(0x14000000);
}

class AppBg extends StatelessWidget {
  final Widget child;
  const AppBg({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.2, -0.9),
          radius: 1.4,
          colors: [
            Color(0xFFEAE7FF),
            Color(0xFFF7F7FF),
          ],
        ),
      ),
      child: child,
    );
  }
}

class TolkiBrand extends StatelessWidget {
  final bool compact;
  const TolkiBrand({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: compact ? MainAxisAlignment.start : MainAxisAlignment.center,
      children: const [
        Icon(Icons.chat_bubble_rounded, color: AppColors.primary),
        SizedBox(width: 10),
        Text("Tolki", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class BackBtn extends StatelessWidget {
  final VoidCallback onTap;
  const BackBtn({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkResponse(
      onTap: onTap,
      radius: 22,
      child: const Padding(
        padding: EdgeInsets.all(8),
        child: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.primary),
      ),
    );
  }
}

class PrimaryBtn extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool enabled;

  const PrimaryBtn({
    super.key,
    required this.text,
    required this.onTap,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: enabled ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          disabledBackgroundColor: AppColors.primary.withOpacity(0.35),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900)),
      ),
    );
  }
}

class PhonePill extends StatelessWidget {
  final TextEditingController controller;
  const PhonePill({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.pill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black.withOpacity(0.06)),
            ),
            child: const Text("🇮🇩"),
          ),
          const SizedBox(width: 10),
          const Text("+62", style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: "_____________",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class OtpInputBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? next;
  final FocusNode? prev;

  const OtpInputBox({
    super.key,
    required this.controller,
    required this.focusNode,
    this.next,
    this.prev,
  });

  @override
  Widget build(BuildContext context) {
    final active = focusNode.hasFocus || controller.text.isNotEmpty;

    return Container(
      width: 62,
      height: 58,
      margin: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.pill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black.withOpacity(0.06)),
      ),
      child: Center(
        child: RawKeyboardListener(
          focusNode: FocusNode(skipTraversal: true),
          onKey: (e) {
            if (e is RawKeyDownEvent &&
                e.logicalKey == LogicalKeyboardKey.backspace &&
                controller.text.isEmpty &&
                prev != null) {
              prev!.requestFocus();
            }
          },
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            inputFormatters: [
                LengthLimitingTextInputFormatter(1),
              FilteringTextInputFormatter.digitsOnly,
            ],
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: active ? Colors.white : Colors.black,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              counterText: "",
            ),
            onChanged: (v) {
              if (v.isNotEmpty && next != null) next!.requestFocus();
              if (v.isEmpty && prev != null) prev!.requestFocus();
            },
          ),
        ),
      ),
    );
  }
}
