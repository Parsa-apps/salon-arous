import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      appBar: AppBar(title: const Text('پروفایل من')),
      body: ListView(padding: const EdgeInsets.fromLTRB(18, 10, 18, 40), children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              const CircleAvatar(radius: 30, backgroundColor: brandWine, foregroundColor: goldLight, child: Text('م.ق', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16))),
              const SizedBox(width: 14),
              const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('مریم قربانی', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: brandWine)),
                SizedBox(height: 3),
                Text('عروس ۱۸ فروردین · کد ۴۱۰۲ · عضو نقره‌ای', style: TextStyle(fontSize: 11.5, color: inkSoft)),
              ])),
              OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(side: const BorderSide(color: gold), shape: const StadiumBorder()), child: const Icon(Icons.edit_outlined, size: 18, color: brandWine)),
            ]),
          ),
        ),
        const SectionTitle('نوبت‌ها'),
        if (st.bookings.isEmpty)
          const Card(child: Padding(padding: EdgeInsets.all(18), child: Text('هنوز رزروی نداری — از تب رزرو شروع کن. بیعانه = ۱۰٪ تخفیف 🎀', style: TextStyle(fontSize: 12.5, height: 1.9, color: inkSoft))))
        else
          for (final b in st.bookings)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22), side: const BorderSide(color: gold)),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                leading: const CircleAvatar(backgroundColor: cream, foregroundColor: brandWine, child: Icon(Icons.event_available)),
                title: Text('${st.svc(b.serviceIds.split("+").first).name} · ${st.arts(b.artistId)?.name ?? 'سالن'}', style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
                subtitle: Text('${b.dayLabel} · ساعت ${b.time} · ${faPrice(b.price)}', style: const TextStyle(fontSize: 11.5)),
                trailing: PopupMenuButton<String>(
                  color: paper,
                  onSelected: (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(v == 'cancel' ? 'درخواست لغو تا ۴۸ ساعت آزاد ثبت شد؛ بیعانه به کیف پول برمی‌گردد' : 'لینک رزرو برای همراه ارسال شد'))),
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'cancel', child: Text('لغو / جابه‌جایی')),
                    PopupMenuItem(value: 'share', child: Text('ارسال برای همراه')),
                  ],
                ),
              ),
            ),
        const SectionTitle('باشگاه مشتریان'),
        Card(
          child: ListTile(
            leading: const CircleAvatar(backgroundColor: cream, foregroundColor: gold, child: Icon(Icons.star_rounded, size: 22)),
            title: Text('${fa(240)} امتیاز = ${fa(240000)} تومان تخفیف بعدی', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            subtitle: Text('با هر معرفی: +${fa(150)} · با ثبت نظر + عکس: +${fa(60)}', style: const TextStyle(fontSize: 11.5)),
            trailing: FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لینک معرفی کپی شد — حالا بفرست!'))), child: const Text('معرفی دوست')),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: Column(children: [
            SwitchListTile(value: true, onChanged: (_) {}, title: const Text('رضایت انتشار عکس من (با نام مستعار)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)), subtitle: const Text('با هر انتشار: +۴۰ امتیاز', style: TextStyle(fontSize: 11)), activeThumbColor: brandWine),
            const Divider(height: 1, color: cream),
            SwitchListTile(value: false, onChanged: (_) {}, title: const Text('پیامک یادآوری مسیر عروسی', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)), subtitle: const Text('نسخه واقعی: /prefs + سرویس پیامک', style: TextStyle(fontSize: 11)), activeThumbColor: brandWine),
          ]),
        ),
      ]),
    );
  }
}
