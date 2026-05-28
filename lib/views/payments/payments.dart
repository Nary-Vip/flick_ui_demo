import 'package:flutter/material.dart';
import 'package:naresh_payment/views/widgets/action_button.dart';
import 'package:naresh_payment/views/widgets/claim_gift_card.dart';
import 'package:naresh_payment/views/widgets/confettie_overlay.dart';
import 'package:naresh_payment/views/widgets/dotted_bg.dart';
import 'package:naresh_payment/views/widgets/header_icon_button.dart';

class AddMoneyPage extends StatefulWidget {
  const AddMoneyPage({super.key});

  @override
  State<AddMoneyPage> createState() => _AddMoneyPageState();
}

class _AddMoneyPageState extends State<AddMoneyPage>
    with TickerProviderStateMixin {
  late final AnimationController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..addListener(() => setState(() {}));

    _confettiController.forward();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    final bool isSmallScreen = screenHeight < 700;
    final double walletCenterY =
        screenHeight / 2.0 - (isSmallScreen ? 90.0 : 110.0);
    return Scaffold(
      body: Stack(
        children: [
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: DottedGridBackground(height: 400),
          ),
          SafeArea(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    HeaderIconButton(
                      icon: Icons.arrow_back_ios_new,
                      onTap: () {},
                    ),
                    HeaderIconButton(
                      icon: Icons.settings_outlined,
                      onTap: () {},
                    ),
                  ],
                ),
                PrimaryButton(),
                SizedBox(height: 20),
                ClaimGiftCardTile(),
              ],
            ),
          ),
          ConfettiOverlay(
            controller: _confettiController,
            walletCenterY: walletCenterY,
          ),
        ],
      ),
    );
  }
}
