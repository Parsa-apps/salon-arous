import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

/// صفحه «مسیر تا روز عروسی»: شمارش معکوس + حلقه پیشرفت + چک‌لیست.
/// یادآوری‌ها سمت سرور زمان‌بندی می‌شوند (POST /user/prefs) — اینجا تریگر دمو است.
class JourneyPage extends StatelessWidget {
  const JourneyPage({super.key});
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    final done = st.checklist.where((c) => c.done).length;
    final p = done / st.checklist.length;
    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      appBar: AppBar(title: const Text('تا روز بزرگ')),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 6, 18, 40), children: [
        SizedBox(
          height: 160,
          child: Stack(alignment: Alignment.center, children: [
            SizedBox(
              width: 132, height: 132,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: p),
                duration: const Duration(milliseconds: 900),
                builder: (_, v, __) => CircularProgressIndicator(
                  value: v, strokeWidth: 7, strokeCap: StrokeCap.round,
                  backgroundColor: cream, valueColor: const AlwaysStoppedAnimation<Color>(gold),
                ),
              ),
            ),
            Column(mainAxisSize: MainAxisSize.min, children: [
              Text(fa(53), style: const TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: brandWine)),
              const Text('روز باقی تا عروسی', style: TextStyle(fontSize: 11, color: inkSoft)),
            ]),
          ]),
        ),
        Text('${fa(done)} از ${fa(st.checklist.length)} قدم انجام شد — تیم شما: سارا، نگار، لیلا، رها',
            textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Color(0xFF8f6a35), fontWeight: FontWeight.w700)),
        const SectionTitle('چک‌لیست خودکار سالن'),
        Card(
          child: Column(children: [
            for (var i = 0; i < st.checklist.length; i++)
              CheckboxListTile(
                value: st.checklist[i].done,
                activeColor: brandWine,
                title: Text(st.checklist[i].title, style: TextStyle(
                  fontSize: 13.5, fontWeight: FontWeight.w700,
                  color: st.checklist[i].done ? inkSoft : const Color(0xFF28191F),
                  decoration: st.checklist[i].done ? TextDecoration.lineThrough : null,
                )),
                subtitle: Text(st.checklist[i].sub, style: const TextStyle(fontSize: 11.5)),
                secondary: Text(st.checklist[i].done ? 'انجام شد' : st.checklist[i].due,
                    style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, color: Color(0xFF8f6a35))),
                onChanged: (v) => st.setCheck(i, v ?? false),
              ),
          ]),
        ),
        const SizedBox(height: 16),
        Center(
          child: FilledButton.icon(
            icon: const Icon(Icons.notifications_active_outlined, size: 20),
            label: const Text('یادآوری‌های هوشمند را روشن کنید'),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('فعال شد: یادآوری ۱۴ روز، ۱ هفته و ۴۸ ساعت قبل'))),
          ),
        ),
      ]),
    );
  }
}
