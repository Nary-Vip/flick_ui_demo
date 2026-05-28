import 'package:flutter/material.dart';
import 'package:naresh_payment/core/theme/text_styles.dart';
import 'package:naresh_payment/views/widgets/action_button.dart';
import 'package:naresh_payment/views/widgets/claim_gift_card.dart';
import 'package:naresh_payment/views/widgets/confettie_overlay.dart';
import 'package:naresh_payment/views/widgets/content_transition.dart';
import 'package:naresh_payment/views/widgets/dotted_bg.dart';
import 'package:naresh_payment/views/widgets/header_icon_button.dart';
import 'package:naresh_payment/views/widgets/payment_feature_card.dart';
import 'package:naresh_payment/views/widgets/wallet_header.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/app_assets.dart';

class AddMoneyPage extends StatefulWidget {
  const AddMoneyPage({super.key});

  @override
  State<AddMoneyPage> createState() => _AddMoneyPageState();
}

class _AddMoneyPageState extends State<AddMoneyPage>
    with TickerProviderStateMixin {
  late final AnimationController _walletEntranceController;
  late final AnimationController _confettiController;
  late final AnimationController _logoEntranceController;
  late final AnimationController _walletSettleController;
  late final AnimationController _contentEntranceController;

  late final Animation<double> _walletEntranceProgress;
  late final Animation<double> _walletSettleProgress;

  late final ScrollController _scrollController;
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          _scrollOffset = _scrollController.offset;
        });
      });

    _walletEntranceController = AnimationController(
      duration: const Duration(milliseconds: 950),
      vsync: this,
    )..addListener(() => setState(() {}));

    _walletEntranceProgress = CurvedAnimation(
      parent: _walletEntranceController,
      curve: Curves.easeOutBack,
    );

    _confettiController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    )..addListener(() => setState(() {}));

    _logoEntranceController = AnimationController(
      duration: const Duration(milliseconds: 550),
      vsync: this,
    )..addListener(() => setState(() {}));

    _walletSettleController = AnimationController(
      duration: const Duration(milliseconds: 850),
      vsync: this,
    )..addListener(() => setState(() {}));

    _walletSettleProgress = CurvedAnimation(
      parent: _walletSettleController,
      curve: Curves.easeInOutCubic,
    );

    _contentEntranceController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    )..addListener(() => setState(() {}));

    _walletEntranceController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _confettiController.forward();
        _logoEntranceController.forward();
      }
    });

    _logoEntranceController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 600), () {
          if (mounted) {
            _walletSettleController.forward();
            _contentEntranceController.forward();
          }
        });
      }
    });

    _walletEntranceController.forward();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _walletEntranceController.dispose();
    _confettiController.dispose();
    _logoEntranceController.dispose();
    _walletSettleController.dispose();
    _contentEntranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;

    final double safeAreaTop = MediaQuery.of(context).padding.top;
    final bool isSmallScreen = screenHeight < 700;

    final double walletCenterY =
        screenHeight / 2.0 - (isSmallScreen ? 90.0 : 110.0);
    final double walletTopY = safeAreaTop + (isSmallScreen ? 40.0 : 60.0);

    double animatedWalletY;
    if (_walletEntranceController.value < 1.0) {
      animatedWalletY = Tween<double>(
        begin: -150.0,
        end: walletCenterY,
      ).transform(_walletEntranceProgress.value);
    } else {
      animatedWalletY = Tween<double>(
        begin: walletCenterY,
        end: walletTopY,
      ).transform(_walletSettleProgress.value);
    }
    final double finalWalletY = animatedWalletY - _scrollOffset;

    final double animatedLogoY =
        walletCenterY + (isSmallScreen ? 110.0 : 125.0);
    final double logoTargetY = walletTopY + (isSmallScreen ? 110.0 : 105.0);

    double currentLogoY;
    if (_walletSettleController.value > 0.0) {
      currentLogoY = Tween<double>(
        begin: animatedLogoY,
        end: logoTargetY,
      ).transform(_walletSettleProgress.value);
    } else {
      currentLogoY = Tween<double>(
        begin: animatedLogoY + 12.0,
        end: animatedLogoY,
      ).transform(_logoEntranceController.value);
    }
    final double finalLogoY = currentLogoY - _scrollOffset;
    final double logoOpacityValue = _logoEntranceController.value;

    final double logoBlinkSize = isSmallScreen ? 20.0 : 26.0;
    final double logoMoneySize = isSmallScreen ? 30.0 : 40.0;
    final double topSpacerHeight = isSmallScreen ? 200.0 : 290.0;
    final double cardGap = isSmallScreen ? 6.0 : 12.0;
    final double buttonGap = isSmallScreen ? 10.0 : 20.0;
    final double postButtonGap = isSmallScreen ? 10.0 : 18.0;
    final double footerGap = isSmallScreen ? 14.0 : 40.0;
    final double watermarkFontSize = isSmallScreen ? 24.0 : 32.0;
    final double watermarkHeight = isSmallScreen ? 1.1 : 1.2;
    final double bottomGap = isSmallScreen ? 12.0 : 24.0;

    final double centerSpacerHeight =
        animatedLogoY + (isSmallScreen ? 70.0 : 85.0) - safeAreaTop;
    final double currentSpacerHeight = _walletSettleController.value > 0.0
        ? Tween<double>(
            begin: centerSpacerHeight,
            end: topSpacerHeight,
          ).transform(_walletSettleProgress.value)
        : centerSpacerHeight;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundStart, AppColors.backgroundEnd],
          ),
        ),
        child: Stack(
          children: [
            const Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: DottedGridBackground(height: 380),
            ),

            SafeArea(
              child: SingleChildScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    SizedBox(height: currentSpacerHeight),
                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.20,
                      delayEnd: 0.30,
                      child: const PaymentFeatureCard(
                        assetPath: AppAssets.singleTapIcon,
                        title: AppStrings.card1Title,
                        description: AppStrings.card1Desc,
                      ),
                    ),
                    SizedBox(height: cardGap),

                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.30,
                      delayEnd: 0.52,
                      child: const PaymentFeatureCard(
                        assetPath: AppAssets.zeroFailuresIcon,
                        title: AppStrings.card2Title,
                        description: AppStrings.card2Desc,
                      ),
                    ),
                    SizedBox(height: cardGap),

                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.52,
                      delayEnd: 0.74,
                      child: const PaymentFeatureCard(
                        assetPath: AppAssets.realTimeRefundsIcon,
                        title: AppStrings.card3Title,
                        description: AppStrings.card3Desc,
                      ),
                    ),
                    SizedBox(height: buttonGap),

                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.75,
                      delayEnd: 0.88,
                      child: PrimaryButton(),
                    ),
                    SizedBox(height: postButtonGap),

                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.81,
                      delayEnd: 0.94,
                      child: ClaimGiftCardTile(),
                    ),
                    SizedBox(height: footerGap),

                    ContentEntranceTransition(
                      animation: _contentEntranceController,
                      delayStart: 0.87,
                      delayEnd: 1.0,
                      child: Center(
                        child: Text(
                          AppStrings.footerWatermark,
                          textAlign: TextAlign.center,
                          style: AppTypography.sans32Black.copyWith(
                            color: AppColors.textTertiary,
                            fontSize: watermarkFontSize,
                            height: watermarkHeight,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: bottomGap),
                  ],
                ),
              ),
            ),

            Positioned(
              top: finalWalletY,
              left: 0,
              right: 0,
              child: const Center(child: WalletHeader()),
            ),

            if (logoOpacityValue > 0.01)
              Positioned(
                top: finalLogoY,
                left: 0,
                right: 0,
                child: Opacity(
                  opacity: logoOpacityValue,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppStrings.logoBlinkit,
                        style: AppTypography.sans26ExtraBold.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: logoBlinkSize,
                        ),
                      ),
                      Text(
                        AppStrings.logoMoney,
                        style: AppTypography.sans40Black.copyWith(
                          color: AppColors.textPrimary,
                          fontSize: logoMoneySize,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ConfettiOverlay(
              controller: _confettiController,
              walletCenterY: walletCenterY,
            ),

            if (_walletSettleController.value > 0.05)
              Positioned(
                top:
                    MediaQuery.of(context).padding.top +
                    (isSmallScreen ? 12.0 : 20.0),
                left: 16,
                right: 16,
                child: Opacity(
                  opacity: _walletSettleController.value,
                  child: Row(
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
                ),
              ),
          ],
        ),
      ),
    );
  }
}
