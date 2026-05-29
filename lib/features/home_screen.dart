import 'package:amresh_kumar/features/core/utils/app_text_style.dart';
import 'package:amresh_kumar/features/widgets/add_money_btn.dart';
import 'package:amresh_kumar/features/widgets/circle_button.dart';
import 'package:amresh_kumar/features/widgets/feature_card.dart';
import 'package:amresh_kumar/features/widgets/gift_card.dart';
import 'package:amresh_kumar/features/widgets/wallet_icon.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late List<Animation<double>> _cardAnimations;
  late Animation<double> _buttonAnim;

  final List<FeatureItem> _features = [
    FeatureItem(
      icon: Icons.phone_android_rounded,
      iconBg: const Color(0xFF2A2A2A),
      title: 'Single tap payments',
      subtitle: 'Enjoy seamless payments without the wait for OTPs',
      accent: const Color(0xFFF6C700),
    ),
    FeatureItem(
      icon: Icons.wifi_rounded,
      iconBg: const Color(0xFF2A2A2A),
      title: 'Zero failures',
      subtitle: 'Zero payment failures ensure you never miss an order',
      accent: const Color(0xFF4CAF50),
    ),
    FeatureItem(
      icon: Icons.replay_rounded,
      iconBg: const Color(0xFF2A2A2A),
      title: 'Real-time refunds',
      subtitle:
          'No need to wait for refunds. Blinkit Money refunds are instant!',
      accent: const Color(0xFF2196F3),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _cardAnimations = List.generate(3, (i) {
      final start = 0.1 + i * 0.15;
      return Tween(begin: 0.0, end: 1.0)
          .chain(
            CurveTween(
              curve: Interval(start, start + 0.4, curve: Curves.easeOut),
            ),
          )
          .animate(_animController);
    });

    _buttonAnim = Tween(begin: 0.0, end: 1.0)
        .chain(
          CurveTween(curve: const Interval(0.7, 1.0, curve: Curves.easeOut)),
        )
        .animate(_animController);

    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFF1A1A1A),
      body: Center(
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.fitHeight,
                  alignment: Alignment.topCenter,
                  image: AssetImage('assets/png/app_bg.png'),
                ),
                // gradient: LinearGradient(
                //   begin: Alignment.topCenter,
                //   end: Alignment.bottomCenter,
                //   colors: [
                //     Color(0xFF2A2410),
                //     Color(0xFF1A1A1A),
                //     Color(0xFF111111),
                //   ],
                // ),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: top + 8, left: 16, right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleButton(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () {},
                        ),
                        CircleButton(icon: Icons.settings_outlined, onTap: () {}),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          const SizedBox(height: 16),

                          const WalletIcon(size: 95),
                          const SizedBox(height: 16),

                          const Text(
                            'blinkit',
                            style: TextStyle(
                              fontFamily: AppTextStyle.fontFamily,

                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 1,
                            ),
                          ),
                          const Text(
                            'MONEY',
                            style: TextStyle(
                              fontFamily: AppTextStyle.fontFamily,
                              color: Colors.white,
                              fontSize: 44,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                              height: 1.0,
                            ),
                          ),
                          const SizedBox(height: 28),

                          ...List.generate(_features.length, (i) {
                            return AnimatedBuilder(
                              animation: _cardAnimations[i],
                              builder: (_, __) => Opacity(
                                opacity: _cardAnimations[i].value,
                                child: Transform.translate(
                                  offset: Offset(
                                    0,
                                    20 * (1 - _cardAnimations[i].value),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: FeatureCard(feature: _features[i]),
                                  ),
                                ),
                              ),
                            );
                          }),

                          const SizedBox(height: 8),

                          AnimatedBuilder(
                            animation: _buttonAnim,
                            builder: (_, __) => Opacity(
                              opacity: _buttonAnim.value,
                              child: Transform.translate(
                                offset: Offset(0, 20 * (1 - _buttonAnim.value)),
                                child: AddMoneyButton(onTap: () {}),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),
                          AnimatedBuilder(
                            animation: _buttonAnim,
                            builder: (_, __) => Opacity(
                              opacity: _buttonAnim.value,
                              child: GiftCardRow(onTap: () {}),
                            ),
                          ),

                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureItem {
  final IconData icon;
  final Color iconBg;
  final String title;
  final String subtitle;
  final Color accent;

  const FeatureItem({
    required this.icon,
    required this.iconBg,
    required this.title,
    required this.subtitle,
    required this.accent,
  });
}
