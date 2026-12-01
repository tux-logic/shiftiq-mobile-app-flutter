import 'package:flutter/material.dart';
import 'package:shiftiq_mobile_app_flutter/core/theme.dart';

enum LogoSize {
  small(52, 34, 12),
  medium(72, 46, 14),
  large(96, 58, 16);

  final double boxSize;
  final double bannerHeight;
  final double subtitleSize;

  const LogoSize(this.boxSize, this.bannerHeight, this.subtitleSize);
}

/// Official ShiftIQ Workshop branded logo using the official app icon
/// and ShiftIQ company logo assets.
class ShiftIqLogo extends StatelessWidget {
  static const String appIconAsset = 'assets/images/app_icon.png';
  static const String companyLogoAsset = 'assets/images/shiftiq_company_logo.png';

  final LogoSize size;
  final bool showText;
  final bool isDark;

  const ShiftIqLogo({
    super.key,
    this.size = LogoSize.medium,
    this.showText = true,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final iconBox = Container(
      width: size.boxSize,
      height: size.boxSize,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size.boxSize * 0.24),
        boxShadow: [
          BoxShadow(
            color: ShiftIQColors.accentSkyBlue.withAlpha(45),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
          BoxShadow(
            color: Colors.black.withAlpha(40),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size.boxSize * 0.24),
        child: Image.asset(
          appIconAsset,
          width: size.boxSize,
          height: size.boxSize,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: ShiftIQColors.primaryBlue,
            alignment: Alignment.center,
            child: Icon(
              Icons.car_repair,
              color: Colors.white,
              size: size.boxSize * 0.55,
            ),
          ),
        ),
      ),
    );

    if (!showText) return iconBox;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        iconBox,
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(35),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              companyLogoAsset,
              height: size.bannerHeight,
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) => const SizedBox.shrink(),
            ),
          ),
        ),
      ],
    );
  }
}
