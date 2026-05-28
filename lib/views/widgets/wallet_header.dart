import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';

class WalletHeader extends StatelessWidget {
  const WalletHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.15,
      child: Image.asset(
        AppAssets.blinkitWallet,
        width: 120,
        height: 100,
        fit: BoxFit.contain,
      ),
    );
  }
}
