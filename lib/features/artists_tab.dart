import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

class ArtistsPage extends StatelessWidget {
  const ArtistsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      appBar: AppBar(title: const Text('تیم هنرمندان')),
      body: ListView.separated(
        padding: const EdgeInsets.all(18),
        itemCount: st.artists.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (_, i) {
          final a = st.artists[i];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  CircleAvatar(radius: 24, backgroundColor: brandWine, foregroundColor: goldLight, child: Text(a.name.substring(0, 1), style: const TextStyle(fontWeight: FontWeight.w800))),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(a.name, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: brandWine)),
                    Text('${a.role} · ${fa(a.reviews)} نظر تأییدشده', style: const TextStyle(fontSize: 11.5, color: inkSoft)),
                  ])),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: const Color(0xFFF9EFDC), borderRadius: BorderRadius.circular(99)),
                      child: Text('★ ${fa(a.rating)}', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: Color(0xFF8f6a35)))),
                ]),
                const SizedBox(height: 12),
                Text(i % 2 == 0 ? '«پوستم حساسه، میکاپش اصلاً اذیتم نکرد.»' : '«چهره‌ام را با همان سبلی که تمرین کردیم زد — مو به مو.»', style: const TextStyle(fontSize: 12, color: Color(0xFF5d4a45), fontStyle: FontStyle.italic)),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(child: OutlinedButton.icon(style: OutlinedButton.styleFrom(side: const BorderSide(color: brandWine), foregroundColor: brandWine, shape: const StadiumBorder()),
                      icon: const Icon(Icons.portrait_rounded, size: 17), label: const Text('نمونه‌کارها', style: TextStyle(fontSize: 12)),
                      onPressed: () => Navigator.pushNamed(context, '/gallery'))),
                  const SizedBox(width: 10),
                  Expanded(child: FilledButton.icon(style: FilledButton.styleFrom(shape: const StadiumBorder()),
                      icon: const Icon(Icons.event, size: 17), label: const Text('رزرو با این هنرمند', style: TextStyle(fontSize: 12)),
                      onPressed: () => Navigator.pushNamed(context, '/booking'))),
                ]),
              ]),
            ),
          );
        },
      ),
    );
  }
}
