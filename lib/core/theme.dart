import 'package:flutter/material.dart';
import 'models.dart';

/// برند وایت‌لیبل: هنگام بیلد با --dart-define مقدار را عوض کنید
/// flutter build apk --dart-define=BRAND_NAME="آرا" --dart-define=WINE=0xFF5A162B
const brandName = String.fromEnvironment('BRAND_NAME', defaultValue: 'آرا');
const brandLatin = String.fromEnvironment('BRAND_LATIN', defaultValue: 'ARA BRIDAL ATELIER');
const brandPhone = String.fromEnvironment('BRAND_PHONE', defaultValue: '۰۲۱–۲۲۸۸۴۴۵۵');
const brandCity = String.fromEnvironment('BRAND_CITY', defaultValue: 'تهران · زعفرانیه');
const brandWine = Color(int.fromEnvironment('WINE', defaultValue: 0xFF5A162B));

const cream = Color(0xFFF2E7D8);
const paper = Color(0xFFFFFDF9);
const gold = Color(0xFFB98F52);
const goldLight = Color(0xFFE4C891);
const inkSoft = Color(0xFF8C7469);
const surfaceDark = Color(0xFF200D16);

ThemeData appTheme() {
  final base = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: const Color(0xFFFBF7F1),
    colorScheme: ColorScheme.fromSeed(seedColor: brandWine, primary: brandWine, secondary: gold),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(bodyColor: const Color(0xFF28191F), displayColor: brandWine),
    cardTheme: CardThemeData(
      elevation: 0,
      color: paper,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: brandWine.withOpacity(.14)),
      ),
      margin: EdgeInsets.zero,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(color: brandWine, fontWeight: FontWeight.w800, fontSize: 17),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: brandWine,
        foregroundColor: goldLight,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: surfaceDark,
      contentTextStyle: const TextStyle(color: goldLight),
      shape: const StadiumBorder(),
    ),
  );
}

/// هدر قوسی برند (امضای بصری اپ)
class BrandArch extends StatelessWidget {
  final String subtitle;
  final Widget? action;
  const BrandArch({super.key, this.subtitle = 'سالن تخصصی عروس', this.action});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      padding: const EdgeInsets.fromLTRB(20, 46, 20, 24),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.elliptical(160, 120))
            .copyWith(bottomLeft: const Radius.circular(28), bottomRight: const Radius.circular(28)),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF7C2237), brandWine, Color(0xFF3B0F1D)]),
      ),
      child: Column(
        children: [
          Text(brandName, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xFFF7E9DA), letterSpacing: -1)),
          const SizedBox(height: 2),
          Text(brandLatin, style: const TextStyle(fontFamily: 'serif', fontStyle: FontStyle.italic, fontSize: 12, color: goldLight, letterSpacing: 4)),
          const SizedBox(height: 8),
          Text('$subtitle · $brandCity', textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.white70)),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  final String? trailing;
  final VoidCallback? onTap;
  const SectionTitle(this.text, {super.key, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 10),
        child: Row(children: [
          Text(text, style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: brandWine)),
          const Spacer(),
          if (trailing != null)
            GestureDetector(onTap: onTap, child: Text(trailing!, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF8f6a35))))
        ]),
      );
}
