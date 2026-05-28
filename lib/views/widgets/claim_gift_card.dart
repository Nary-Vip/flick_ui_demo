import 'package:flutter/material.dart';
import 'package:naresh_payment/core/theme/text_styles.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_assets.dart';

class ClaimGiftCardTile extends StatefulWidget {
  const ClaimGiftCardTile({super.key});

  @override
  State<ClaimGiftCardTile> createState() => _ClaimGiftCardTileState();
}

class _ClaimGiftCardTileState extends State<ClaimGiftCardTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scaleController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _scaleController.forward(),
      onTapUp: (_) {
        _scaleController.reverse();
      },
      onTapCancel: () => _scaleController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(scale: _scaleAnimation.value, child: child);
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.cardBorder, width: 1.2),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.giftCardIconBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.giftCardIconBorder,
                    width: 1,
                  ),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  AppAssets.claimGiftCardIcon,
                  width: 32,
                  height: 32,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppStrings.giftCardTitle,
                      style: AppTypography.sans15Bold.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      AppStrings.giftCardDesc,
                      style: AppTypography.sans12Regular.copyWith(
                        color: AppColors.textSecondary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.arrowIcon,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
