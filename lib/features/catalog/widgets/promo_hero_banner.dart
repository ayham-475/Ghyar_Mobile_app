import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
/// مكون عرض فقط للبانر الترويجي الرئيسي (بدون أي منطق داخلي)
class PromoHeroBanner extends StatelessWidget {
  const PromoHeroBanner({
    super.key,
    this.titleLine1 = 'أقوى العروض',
    this.titleLine2 = 'لقطع الغيار',
    this.ctaText = 'اكتشف العروض',
    this.ctaIcon = Icons.arrow_forward_rounded,
    this.imageAssetPath,
    this.height = 176,
    this.borderRadius = 20,
    this.onCtaPressed,
  });

  final String titleLine1;
  final String titleLine2;
  final String ctaText;
  final IconData ctaIcon;
  final String? imageAssetPath;
  final double height;
  final double borderRadius;

  /// نقطة ربط المنطق مستقبلاً (يمكن تركها null الآن)
  final VoidCallback? onCtaPressed;

  static const Color _navyDeep = Color(0xFF0B2242);
  static const Color _navyMid = Color(0xFF154275);
  static const Color _skyBlue = Color(0xFF4B81B6);
  static const Color _brandOrange = Color(0xFFFF6B00);
  static const Color _orangeShadow = Color(0x66FF6B00);
  static const Color _cardShadow = Color(0x210B2242);

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);

    return  Directionality(
        textDirection: TextDirection.ltr,
        child: Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: _cardShadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // الخلفية (صورة قطع الغيار أو التدرج اللوني البديل)
            if (imageAssetPath != null)
              Image.asset(
                imageAssetPath!,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const _BannerFallbackBackground(
                  navyDeep: _navyDeep,
                  navyMid: _navyMid,
                  skyBlue: _skyBlue,
                ),
              )
            else
              const _BannerFallbackBackground(
                navyDeep: _navyDeep,
                navyMid: _navyMid,
                skyBlue: _skyBlue,
              ),

            // تظليل متدرج لوضوح النص الأبيض في جهة اليمين (RTL)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: AlignmentDirectional.centerStart,
                  end: AlignmentDirectional.centerEnd,
                  colors: [
                    Color(0xD90A1F3D),
                    Color(0x880D2950),
                    Color(0x10154275),
                  ],
                  stops: [0.0, 0.42, 0.78],
                ),
              ),
            ),

            // العنوان الرئيسي
            PositionedDirectional(
              top: 26,
              start: 18,
              end: 118,
              child: Text(
                '$titleLine1\n$titleLine2',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 1.28,
                ),
              ),
            ),

            // زر اكتشف العروض
            PositionedDirectional(
              bottom: 14,
              start: 14,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: _orangeShadow,
                      blurRadius: 14,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Material(
                  color: _brandOrange,
                  borderRadius: BorderRadius.circular(12),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onCtaPressed,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            ctaText,
                            style: const TextStyle(
                              fontFamily: 'Cairo',
                              color: Colors.white,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            ctaIcon,
                            color: Colors.white,
                            size: 18,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      )
    );
  }
}

class _BannerFallbackBackground extends StatelessWidget {
  const _BannerFallbackBackground({
    required this.navyDeep,
    required this.navyMid,
    required this.skyBlue,
  });

  final Color navyDeep;
  final Color navyMid;
  final Color skyBlue;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: AlignmentDirectional.topEnd,
              end: AlignmentDirectional.bottomStart,
              colors: [skyBlue, navyMid, navyDeep],
              stops: const [0.0, 0.45, 1.0],
            ),
          ),
        ),
        const PositionedDirectional(
          end: -20,
          bottom: -24,
          child: Icon(
            Icons.settings_rounded,
            size: 170,
            color: Color(0x1FFFFFFF),
          ),
        ),
        const PositionedDirectional(
          end: 95,
          bottom: 10,
          child: Icon(
            Icons.disc_full_outlined,
            size: 92,
            color: Color(0x26FFFFFF),
          ),
        ),
      ],
    );
  }
}