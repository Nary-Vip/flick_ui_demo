import 'package:flutter/material.dart';
import '../../core/constants/app_assets.dart';

class DottedGridBackground extends StatelessWidget {
  final double height;

  const DottedGridBackground({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: Image.asset(
        AppAssets.dottedPatternBg,
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      ),
    );
  }
}
