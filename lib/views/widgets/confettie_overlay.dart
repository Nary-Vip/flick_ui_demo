import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../core/constants/app_assets.dart';

class ConfettiOverlay extends StatelessWidget {
  final AnimationController controller;
  final double walletCenterY;

  const ConfettiOverlay({
    super.key,
    required this.controller,
    required this.walletCenterY,
  });

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double confettiHeight = screenHeight * 0.40;

    return Positioned(
      left: 0,
      right: 0,
      top: (screenHeight - confettiHeight) / 2.0 - 100,
      height: confettiHeight,
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: controller,
          builder: (context, child) {
            final double value = controller.value;
            if (value <= 0.0 || value >= 0.99) {
              return const SizedBox.shrink();
            }
            return Lottie.asset(
              AppAssets.confetti,
              controller: controller,
              fit: BoxFit.contain,
            );
          },
        ),
      ),
    );
  }
}
