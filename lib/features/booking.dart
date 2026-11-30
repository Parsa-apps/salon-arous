import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

class BookingTab extends StatelessWidget {
  const BookingTab({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFFBF7F1),
        appBar: AppBar(title: const Text('رزرو نوبت')),
        body: const BookingBody(),
      );
}

class BookingFlow extends StatelessWidget {
  const BookingFlow({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFFBF7F1),
        appBar: AppBar(title: const Text('رزرو نوبت')),
        body: const BookingBody(),
      );
}

class BookingBody extends StatelessWidget {
  const BookingBody({super.key});

  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return Stack(children: [
      ListView(padding: const EdgeInsets.only(bottom: 120), children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Row(children: [
            _step('سرویس', Icons.checkroom, st.picked.isNotEmpty),
            const Expanded(child: Divider(color: cream)),
            _step('هنرمند', Icons.person, st.artist != null),
            const Expanded(child: Divider(color: cream)),
            _step('زمان', Icons.schedule, st.slot != null),
          ]),
        ),
        const SectionTitle('سرویس‌ها — انتخاب چندتایی مجاز'),
        for (final s in st.services)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: st.picked.contains(s) ? gold : brandWine.withValues(alpha: .14), width: st.picked.contains(s) ? 1.6 : 1),
              ),
              child: SwitchListTile(
                value: st.picked.contains(s),
                onChanged: (_) => st.toggle(s),
                activeThumbColor: brandWine,
                secondary: const CircleAvatar(backgroundColor: cream, foregroundColor: brandWine, child: Icon(Icons.spa, size: 20)),
                title: Text(s.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                subtitle: Text('${s.desc} · ${fa(s.minutes)} دقیقه · ${faPrice(s.price)}', style: const TextStyle(fontSize: 11.5)),
              ),
            ),
          ),
        const SectionTitle('هنرمند ثابت من'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (final a in st.artists)
              ChoiceChip(
                label: Text(a.name, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                selected: st.artist?.id == a.id,
                onSelected: (_) => st.setArtist(a),
                backgroundColor: paper,
                selectedColor: brandWine,
                labelStyle: TextStyle(color: st.artist?.id == a.id ? goldLight : null),
                shape: const StadiumBorder(side: BorderSide(color: brandWine)),
              ),
            ChoiceChip(
                label: const Text('بدون ترجیح', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                selected: st.artist == null,
                onSelected: (_) => st.setArtist(null),
                backgroundColor: paper, selectedColor: brandWine,
                shape: const StadiumBorder(side: BorderSide(color: brandWine))),
          ]),
        ),
        const SectionTitle('روز (تقویم زنده — اتصال: GET /roster/free)'),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            itemCount: 10,
            separatorBuilder: (_, __) => const SizedBox(width: 9),
            itemBuilder: (_, i) {
              final d = DateTime.now().add(Duration(days: i));
              final sel = st.day == i;
              final name = ['دوشنبه', 'سه‌شنبه', 'چهارشنبه', 'پنجشنبه', 'جمعه', 'شنبه', 'یکشنبه'][d.weekday % 7];
              return InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => st.setDay(i),
                child: Container(
                  width: 68,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: sel ? brandWine : paper,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: sel ? brandWine : brandWine.withValues(alpha: .14)),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(i == 0 ? 'امروز' : i == 1 ? 'فردا' : name, style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: sel ? goldLight : inkSoft)),
                    Text(fa(d.day), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: sel ? goldLight : brandWine)),
                    Text(['ژانویه', 'فوریه', 'مارس', 'آوریل', 'مه', 'ژوئن', 'ژوئیه', 'اوت', 'سپتامبر', 'اکتبر', 'نوامبر', 'دسامبر'][d.month - 1], style: const TextStyle(fontSize: 9.5, color: inkSoft)),
                  ]),
                ),
              );
            },
          ),
        ),
        SectionTitle('ساعت', trailing: '${fa(st.slotsFor(st.day).where((s) => !s.busy).length)} اسلات آزاد'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: GridView.count(
            crossAxisCount: 4, mainAxisSpacing: 8, crossAxisSpacing: 8, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
            children: [
              for (final s in st.slotsFor(st.day))
                OutlinedButton(
                  onPressed: s.busy ? null : () => st.pickSlot(s.time),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    side: BorderSide(color: st.slot == s.time ? gold : brandWine.withValues(alpha: .14), width: st.slot == s.time ? 1.8 : 1),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    backgroundColor: s.busy ? cream.withValues(alpha: .5) : (st.slot == s.time ? const Color(0xFFF9EFDC) : paper),
                    foregroundColor: brandWine,
                  ),
                  child: Text('${fa(int.parse(s.time.substring(0, 2)))}:۰۰', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: s.busy ? Colors.black26 : null)),
                ),
            ],
          ),
        ),
      ]),
      if (st.picked.isNotEmpty)
        Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Container(
              decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF7C2237), Color(0xFF3B0F1D)]), borderRadius: BorderRadius.circular(22)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(faPrice(st.discounted.round()), style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: goldLight)),
                  const Text('با تخفیف عضویت · بیعانه ۲٬۰۰۰٬۰۰۰', style: TextStyle(fontSize: 10.5, color: Colors.white70)),
                ])),
                FilledButton(onPressed: () => _book(context, st), child: const Text('تأیید و بیعانه')),
              ]),
            ),
          ),
        ),
    ]);
  }

  Widget _step(String t, IconData ic, bool done) => Row(children: [
        Icon(ic, size: 17, color: done ? brandWine : Colors.black26),
        const SizedBox(width: 4),
        Text(t, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: done ? brandWine : Colors.black26)),
      ]);

  void _book(BuildContext context, Store st) {
    if (st.slot == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ساعت را انتخاب کنید')));
      return;
    }
    // REAL: 1) /slots/lock  2) درگاه زرین‌پال/آیدی‌پی  3) webhook → ثبت نهایی
    final b = st.confirm(st);
    if (b == null) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text('رزرو شما ثبت شد 🎉', style: TextStyle(color: brandWine, fontWeight: FontWeight.w900, fontSize: 18)),
        content: Text(
          '${st.svc(b.serviceIds.split('+').first).name}${b.serviceIds.contains('+') ? ' + سرویس‌های دیگر' : ''}\n'
          'هنرمند: ${st.arts(b.artistId)?.name ?? 'سالن'}\n${b.dayLabel} · ساعت ${b.time}\n'
          'پرداخت: ${faPrice(b.price)} — پیامک تأیید ارسال شد.',
          style: const TextStyle(height: 2, fontSize: 13),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('باشه')),
          FilledButton(onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/profile', (r) => false), child: const Text('نوبت‌های من')),
        ],
      ),
    );
  }
}
