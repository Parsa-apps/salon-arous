import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../core/models.dart';

class GalleryPage extends StatelessWidget {
  const GalleryPage({super.key});
  static final items = [
    ('میکاپ نچرال عروس', const [Color(0xFFEFCFC0), Color(0xFFB07C74), Color(0xFF5A162B)]),
    ('شینیون مرواریدی', const [Color(0xFFE8D5BD), Color(0xFF8F6A35), Color(0xFF3B0F1D)]),
    ('ناخن مینیمال', const [Color(0xFFF6EDEF), Color(0xFFCBA6B4), Color(0xFF7C2237)]),
    ('قبل/بعد فیشیال', const [Color(0xFFF2E7D8), Color(0xFF9C6B4A), Color(0xFF3A2118)]),
    ('بالیاژ کاراملی', const [Color(0xFFEBD9B9), Color(0xFFA86B3C), Color(0xFF2E1A12)]),
    ('میکاپ شب عروسی', const [Color(0xFFF4DDE2), Color(0xFF94485E), Color(0xFF2A121C)]),
  ];
  @override
  Widget build(BuildContext context) {
    const cats = ['همه', 'میکاپ', 'شینیون', 'پوست', 'ناخن'];
    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      appBar: AppBar(title: const Text('گالری نمونه‌کار'), actions: const [Icon(Icons.verified_outlined)]),
      body: Column(children: [
        SizedBox(height: 44, child: ListView.separated(
          scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 18),
          itemCount: cats.length, separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (_, i) => Padding(
            padding: const EdgeInsets.only(left: 8),
            child: ChoiceChip(selected: i == 0, onSelected: (_) {}, label: Text(cats[i], style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                backgroundColor: paper, selectedColor: brandWine, shape: const RoundedRectangleBorder()),
          ),
        )),
        Expanded(child: GridView.builder(
          padding: const EdgeInsets.all(18), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .78),
          itemCount: items.length * 2,
          itemBuilder: (_, i) {
            final it = items[i % items.length];
            return ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(fit: StackFit.expand, children: [
                DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: it.$2, begin: Alignment.topLeft, end: Alignment.bottomRight))),
                PositionedDirectionality(direction: TextDirection.rtl, child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(color: const Color(0xCE1C0A12), borderRadius: BorderRadius.circular(12)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.verified, color: goldLight, size: 14),
                    const SizedBox(width: 5),
                    Flexible(child: Text(it.$1, style: const TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700), overflow: TextOverflow.ellipsis)),
                  ]),
                ), end: 10, bottom: 10),
              ]),
            );
          },
        )),
      ]),
    );
  }
}
