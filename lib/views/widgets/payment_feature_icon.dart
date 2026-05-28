import 'package:flutter/material.dart';

class PaymentFeatureLeadingIcon extends StatelessWidget {
  final String assetPath;

  const PaymentFeatureLeadingIcon({super.key, required this.assetPath});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: 62,
        height: 62,
        child: Image.asset(
          assetPath,
          width: 36,
          height: 36,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
