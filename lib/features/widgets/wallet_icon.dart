import 'package:amresh_kumar/features/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class WalletIcon extends StatelessWidget {
  final double size;
  const WalletIcon({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.9,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFD000), Color(0xFFF5A800), Color(0xFFD4860A)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFF5A800).withOpacity(0.35),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: size * 0.22,
              decoration: BoxDecoration(
                color: const Color(0xFF2D5A1B),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(size * 0.18),
                  topRight: Radius.circular(size * 0.18),
                  bottomLeft: const Radius.circular(8),
                  bottomRight: const Radius.circular(8),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Center(
              child: Text(
                '₹',
                style: TextStyle(
                  fontFamily: AppTextStyle.fontFamily,
                  color: Colors.white,
                  fontSize: size * 0.42,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
