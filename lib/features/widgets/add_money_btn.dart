import 'package:amresh_kumar/features/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AddMoneyButton extends StatefulWidget {
  final VoidCallback onTap;
  const AddMoneyButton({super.key, required this.onTap});

  @override
  State<AddMoneyButton> createState() => AddMoneyButtonState();
}

class AddMoneyButtonState extends State<AddMoneyButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: const Color(0xFF3D8B37),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF3D8B37).withOpacity(0.35),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: const Center(
            child: Text(
              'Add Money',
              style: TextStyle(
                fontFamily: AppTextStyle.fontFamily,
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
