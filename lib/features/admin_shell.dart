import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

/// پنل مدیر/هنرمند روی موبایل — نسخه سبک‌شده پنل وب. نقش‌ها ایزوله (RBAC سمت سرور).
class AdminShell extends StatefulWidget {
  final bool roleArtist;
  const AdminShell({super.key, this.roleArtist = false});
  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    final artist = widget.roleArtist;
    final tabs = artist
        ? [const _ShiftTab(), const _IncomeTab(), const _WorksTab()]
        : [const _DashTab(), const _ShiftTab(), const _StockTab()];
    const titles = ['داشبورد', 'امروز', 'انبار'];
    const atitles = ['شیفت من', 'درآمد', 'نمونه‌کارها'];
    return Scaffold(
      backgroundColor: surfaceDark,
      appBar: AppBar(
        backgroundColor: const Color(0xFF160810),
        title: Text(artist ? 'پنل هنرمند · سارا محمدی' : 'پنل مالک · $brandName',
            style: const TextStyle(color: goldLight, fontWeight: FontWeight.w800, fontSize: 15.5)),
        centerTitle: false,
        actions: [if (!artist) IconButton(icon: const Icon(Icons.add_circle_outline, color: goldLight), tooltip: 'رزرو تلفنی', onPressed: () => _snack(context, 'رزرو دستی برای مشتری تلفنی ثبت شد'))],
      ),
      body: tabs[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        backgroundColor: const Color(0xFF160810),
        indicatorColor: gold.withOpacity(.22),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          NavigationDestination(icon: const Icon(Icons.dashboard_outlined, color: Colors.white54), selectedIcon: const Icon(Icons.dashboard, color: goldLight), label: artist ? atitles[0] : titles[0]),
          NavigationDestination(icon: const Icon(Icons.calendar_month_outlined, color: Colors.white54), selectedIcon: const Icon(Icons.calendar_month, color: goldLight), label: artist ? atitles[1] : titles[1]),
          NavigationDestination(icon: const Icon(Icons.inventory_2_outlined, color: Colors.white54), selectedIcon: const Icon(Icons.inventory_2, color: goldLight), label: artist ? atitles[2] : titles[2]),
        ],
      ),
    );
  }
}

void _snack(BuildContext c, String t) => ScaffoldMessenger.of(c).showSnackBar(SnackBar(content: Text(t)));

Widget _pcard(String title, String value, String delta, IconData ic) => Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF2E1522), Color(0xFF24101B)]), borderRadius: BorderRadius.circular(18), border: Border.all(color: gold.withOpacity(.25))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [Icon(ic, color: gold.withOpacity(.8), size: 18), const SizedBox(width: 6), Flexible(child: Text(title, style: const TextStyle(fontSize: 10.5, color: Color(0xFFB3949E), fontWeight: FontWeight.w600)))]),
          const SizedBox(height: 8),
          Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Color(0xFFF7E9DA))),
          const SizedBox(height: 4),
          Text(delta, style: const TextStyle(fontSize: 10, color: Color(0xFFBFE7C9), fontWeight: FontWeight.w700)),
        ]),
      ),
    );

class _DashTab extends StatelessWidget {
  const _DashTab();
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return ListView(padding: const EdgeInsets.all(14), children: [
      Row(children: [
        _pcard('فروش امروز', fa(st.todayRevenue), '↑ ۱۲٪ هفته قبل', Icons.payments_outlined),
        const SizedBox(width: 10),
        _pcard('پرشدن ظرفیت', '${fa(86)}٪', 'هدف: ۹۰٪', Icons.donut_small_rounded),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        _pcard('رزرو از اپ', fa(27), '۶۲٪ غیراینستاگرامی', Icons.phone_android_rounded),
        const SizedBox(width: 10),
        _pcard('نرخ no-show', '${fa(4)}٪', 'قبلی ۱۸٪ ← بیعانه', Icons.block_rounded),
      ]),
      const SizedBox(height: 18),
      const Text('کمیسیون امروز (خودکار)', style: TextStyle(color: goldLight, fontWeight: FontWeight.w800, fontSize: 13.5)),
      const SizedBox(height: 8),
      for (final a in st.artists)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFF2A121F), borderRadius: BorderRadius.circular(16), border: Border.all(color: gold.withOpacity(.15))),
            child: Row(children: [
              CircleAvatar(radius: 14, backgroundColor: brandWine, child: Text(a.name.substring(0, 1), style: const TextStyle(fontSize: 11, color: goldLight))),
              const SizedBox(width: 10),
              Text('${a.name} · ${fa(a.commissionPercent)}٪', style: const TextStyle(fontSize: 12.5, color: Color(0xFFEADFE4), fontWeight: FontWeight.w700)),
              const Spacer(),
              Text(fa(st.commissionFor(a.id) + [9400000, 5100000, 2800000, 1600000][st.artists.indexOf(a)]), style: const TextStyle(color: goldLight, fontWeight: FontWeight.w800, fontSize: 12.5)),
            ]),
          ),
        ),
      const SizedBox(height: 10),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(foregroundColor: goldLight, side: const BorderSide(color: gold), shape: const StadiumBorder()),
        onPressed: () => _snack(context, 'فیش‌های ماهانه ساخته شد — صف پرداخت'),
        icon: const Icon(Icons.request_quote_outlined, size: 18), label: const Text('تسویه و فیش هنرمندان'),
      ),
    ]);
  }
}

class _ShiftTab extends StatelessWidget {
  const _ShiftTab();
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Text('پنجشنبه ۹ آذر', style: TextStyle(color: goldLight, fontWeight: FontWeight.w800, fontSize: 14)),
          const Spacer(),
          Text('${fa(st.bookings.length + 3)} نوبت از ${fa(6)} ظرفیت', style: const TextStyle(color: Color(0xFFA98D97), fontSize: 11.5)),
        ]),
        const SizedBox(height: 14),
        for (final j in st.jobsA1)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: const Color(0xFF2A121F), borderRadius: BorderRadius.circular(18), border: Border.all(color: Color(int.parse(j.barColor.substring(2), radix: 16)).withOpacity(.6))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(width: 10, height: 10, decoration: BoxDecoration(color: Color(int.parse(j.barColor.substring(2), radix: 16)), borderRadius: BorderRadius.circular(3))),
                  const SizedBox(width: 8),
                  Flexible(child: Text('${fa(9 + j.startHour)}:۰۰ — ${j.serviceName}', style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: Color(0xFFF7E9DA)))),
                  const SizedBox(width: 6),
                  Text('${fa(j.minutes)} دقیقه', style: const TextStyle(fontSize: 11, color: Color(0xFFA98D97))),
                ]),
                const SizedBox(height: 6),
                Row(children: [
                  Text('مشتری: ${j.clientId}', style: const TextStyle(fontSize: 11.5, color: Color(0xFFB3949E))),
                  const Spacer(),
                  ActionChip(visualDensity: VisualDensity.compact,
                      label: const Text('شروع', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
                      backgroundColor: const Color(0xFF3A1B28), shape: const RoundedRectangleBorder(side: BorderSide(color: gold, width: 0)),
                      onPressed: () => _snack(context, 'زمان شروع ثبت شد')),
                  const SizedBox(width: 6),
                  ActionChip(visualDensity: VisualDensity.compact, avatar: const Icon(Icons.done_all, size: 14, color: goldLight),
                      label: const Text('اتمام', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
                      backgroundColor: const Color(0xFF3A1B28), shape: const RoundedRectangleBorder(side: BorderSide(color: gold, width: 0)),
                      onPressed: () => _snack(context, 'نوبت تکمیل شد؛ کمیسیون نهایی شد')),
                ]),
              ]),
            ),
          ),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(foregroundColor: goldLight, side: const BorderSide(color: gold, width: .6), shape: const StadiumBorder()),
          onPressed: () => _snack(context, 'درخواست مرخصی ثبت شد (در انتظار تأیید مالک)'),
          icon: const Icon(Icons.beach_access_outlined, size: 16),
          label: const Text('ثبت نوبت / مرخصی'),
        ),
      ]),
    );
  }
}

class _IncomeTab extends StatelessWidget {
  const _IncomeTab();
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return ListView(padding: const EdgeInsets.all(14), children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF7C2237), Color(0xFF3B0F1D)]), borderRadius: BorderRadius.circular(22), border: Border.all(color: gold.withOpacity(.4))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('قابل تسویه این هفته', style: TextStyle(fontSize: 11.5, color: Color(0xFFD0A9A0))),
          const SizedBox(height: 6),
          const Text('۹٬۴۰۰٬۰۰۰ تومان', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFFF7E9DA))),
          const SizedBox(height: 4),
          Text('کمیسیون ${fa(st.artists.first.commissionPercent)}٪ از ۱۳ سرویس اجراشده', style: const TextStyle(fontSize: 11, color: Color(0xFFD0A9A0))),
        ]),
      ),
      const SizedBox(height: 12),
      Container(
        decoration: BoxDecoration(color: const Color(0xFF2A121F), borderRadius: BorderRadius.circular(16), border: Border.all(color: gold.withOpacity(.15))),
        child: Column(children: [
          for (final r in [['پکیج عروس قربانی', '+۵٬۷۶۰٬۰۰۰'], ['میکاپ مجلسی زارع', '+۲٬۰۱۵٬۰۰۰'], ['ترمیم شب مراسم', '+۱٬۶۲۵٬۰۰۰'], ['هدیه معرفی مشتری', '+۲۴۰٬۰۰۰']])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(children: [
                Expanded(child: Text(r[0], style: const TextStyle(fontSize: 12.5, color: Color(0xFFCBB3BC)))),
                Text(r[1], style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, color: goldLight)),
              ]),
            ),
        ]),
      ),
      const SizedBox(height: 14),
      Row(children: [
        Expanded(child: OutlinedButton(onPressed: () => _snack(context, 'درخواست تسویه زودتر ارسال شد — تأیید مالک لازم است'), style: OutlinedButton.styleFrom(foregroundColor: goldLight, side: const BorderSide(color: gold, width: .6), shape: const StadiumBorder()), child: const Text('تسویه زودتر', style: TextStyle(fontSize: 12)))),
        const SizedBox(width: 10),
        Expanded(child: FilledButton(onPressed: () => _snack(context, 'فیش ماهانه PDF ساخته و ارسال شد'), style: FilledButton.styleFrom(shape: const StadiumBorder()), child: const Text('فیش این ماه', style: TextStyle(fontSize: 12)))),
      ]),
    ]);
  }
}

class _StockTab extends StatelessWidget {
  const _StockTab();
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(14), children: const [
    _Row2(Icons.warning_amber_rounded, 'ثابت‌کننده مو — ۲ عدد', 'نقطه سفارش ۵ · مصرف ۱۰/روز', true),
    _Row2(Icons.water_drop_outlined, 'سرم ویتامین C', '۶ عدد — نرمال', false),
    _Row2(Icons.brush, 'ریسه مژه — ۳ پک', 'نقطه سفارش ۴', true),
    _Row2(Icons.sell_outlined, 'نوار اپیلاسیون', '۱۲ عدد — نرمال', false),
    _Row2(Icons.local_laundry_service_rounded, 'ست ریتاچ (کیف مراسم)', '۲ جعبه — کافی', false),
  ]);
}

class _Row2 extends StatelessWidget {
  final IconData ic; final String t; final String s; final bool low;
  const _Row2(this.ic, this.t, this.s, this.low);
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(color: const Color(0xFF2A121F), borderRadius: BorderRadius.circular(16), border: Border.all(color: low ? const Color(0xFF94485E) : gold.withOpacity(.12))),
          child: Row(children: [
            Icon(ic, color: low ? Colors.orangeAccent : gold.withOpacity(.7), size: 20),
            const SizedBox(width: 11),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFFEADFE4))),
              Text(s, style: const TextStyle(fontSize: 10.5, color: Color(0xFFA98D97))),
            ])),
            if (low) OutlinedButton(onPressed: () => _snack(context, 'به لیست خرید هفته اضافه شد'), style: OutlinedButton.styleFrom(foregroundColor: goldLight, side: const BorderSide(color: gold, width: .6), shape: const StadiumBorder()), child: const Text('سفارش', style: TextStyle(fontSize: 11.5)))
            else const Icon(Icons.percent_rounded, color: Color(0xFF4F6A55), size: 18),
          ]),
        ),
      );
}

class _WorksTab extends StatelessWidget {
  const _WorksTab();
  static const _c = [Color(0xFF7C2237), Color(0xFF2A121C)];
  static const _t = ['میکاپ عروس', 'شینیون مروارید', 'بالیاژ', 'ژلیش'];
  @override
  Widget build(BuildContext context) => GridView.builder(
        padding: const EdgeInsets.all(14),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .82),
        itemCount: 5,
        itemBuilder: (_, i) => i == 0
            ? OutlinedButton.icon(style: OutlinedButton.styleFrom(
                foregroundColor: goldLight, side: const BorderSide(color: gold, width: 1.4), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                onPressed: () => _snack(context, 'انتخاب از گالری گوشی — پس از آپلود، وضعیت «بررسی مالک»'),
                icon: const Icon(Icons.add_a_photo_rounded), label: const Text('آپلود نمونه‌کار'))
            : Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: _c, begin: Alignment.topLeft, end: Alignment.bottomRight)),
                child: Stack(children: [
                  PositionedDirectionality(direction: TextDirection.rtl, bottom: 8, right: 8, child: Text(_t[i - 1], style: const TextStyle(color: goldLight, fontSize: 10.5, fontWeight: FontWeight.w700))),
                ]),
              ),
      );
}
