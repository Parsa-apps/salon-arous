import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';
import 'booking.dart';
import 'marketplace.dart';
import 'chat_sheet.dart';
import 'journey.dart';

/// پوسته اپ مشتری + ناوبری پایین. همه‌چیز همین‌جا config می‌شود تا
/// وایت‌لیبل (نام برند، رنگ، شماره) فقط با dart-define عوض شود.
class ClientShell extends StatefulWidget {
  const ClientShell({super.key});
  @override
  State<ClientShell> createState() => _ClientShellState();
}

class _ClientShellState extends State<ClientShell> {
  int tab = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [const HomePage(), const BookingTab(), const Center(child: Text('گالری — صفحه GalleryPage را از routes باز کنید', textDirection: TextDirection.rtl)), const MarketTab(), const Center(child: Text('پروفایل — از دکمه پایین باز کنید', textDirection: TextDirection.rtl))];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: FloatingActionButton.small(
          heroTag: 'chat',
          onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => const ChatSheet()),
          backgroundColor: brandWine,
          child: const Icon(Icons.auto_awesome, color: goldLight),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        height: 74,
        indicatorColor: brandWine.withOpacity(.1),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (i) {
          if (i == 2 || i == 4) {
            Navigator.pushNamed(context, i == 2 ? '/gallery' : '/profile');
            return;
          }
          setState(() => tab = i);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'خانه'),
          NavigationDestination(icon: Icon(Icons.event_outlined), selectedIcon: Icon(Icons.event), label: 'رزرو'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), label: 'گالری'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'بازار'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'من'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    final jDone = st.checklist.where((c) => c.done).length;
    return Scaffold(
      backgroundColor: const Color(0xFFFBF7F1),
      body: ListView(padding: const EdgeInsets.only(bottom: 34), children: [
        BrandArch(
          action: FilledButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/booking'),
            label: const Text('رزرو نوبت عروسی'),
            icon: const Icon(Icons.schedule, size: 18),
            style: FilledButton.styleFrom(backgroundColor: goldLight, foregroundColor: brandWine),
          ),
        ),
        const SectionTitle('پکیج پیشنهادی هفته', trailing: 'تخفیف ۱۵٪'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Card(
            child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: const CircleAvatar(backgroundColor: cream, foregroundColor: brandWine, child: Icon(Icons.card_giftcard)),
                title: Text(st.svc('pkg').name, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text(st.svc('pkg').desc, style: const TextStyle(fontSize: 12)),
                trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(fa(12064000), style: const TextStyle(fontWeight: FontWeight.w900, color: brandWine)),
                  const Text('تومان · ۱۸۰ دقیقه', style: TextStyle(fontSize: 9.5, color: Color(0xFF8f6a35))),
                ]),
                onTap: () => Navigator.pushNamed(context, '/booking')),
          ),
        ),
        const SectionTitle('هنرمندان', trailing: 'همه · ۹ نفر'),
        SizedBox(
          height: 118,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: st.artists.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) {
              final a = st.artists[i];
              return Card(
                color: paper,
                child: SizedBox(
                  width: 138,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Icon(Icons.badge_outlined, size: 22, color: gold),
                      const Spacer(),
                      Text(a.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
                      Text(a.role, style: const TextStyle(fontSize: 11, color: inkSoft)),
                      Text('امتیاز ${fa(a.rating)} · ${fa(a.reviews)} نظر', style: const TextStyle(fontSize: 10, color: Color(0xFF8f6a35))),
                    ]),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Card(
            color: const Color(0xFF2A121C),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: const BorderSide(color: gold),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => Navigator.pushNamed(context, '/journey'),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Row(children: [
                    Icon(Icons.flag_rounded, color: goldLight, size: 22),
                    SizedBox(width: 10),
                    Text('مسیر تا روز عروسی', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: goldLight)),
                    Spacer(),
                    Text('۵۳ روز مانده', style: TextStyle(fontSize: 11, color: Colors.white70)),
                  ]),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(99),
                    child: LinearProgressIndicator(value: jDone / st.checklist.length, minHeight: 8, backgroundColor: const Color(0xFF3A1B28), valueColor: const AlwaysStoppedAnimation<Color>(gold)),
                  ),
                  const SizedBox(height: 8),
                  Text('${fa(jDone)} از ${fa(st.checklist.length)} قدم انجام شد — بازکردن چک‌لیست و یادآورها', style: const TextStyle(fontSize: 11.5, color: Colors.white60)),
                ]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(children: [
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent, builder: (_) => const ChatSheet()),
                icon: const Icon(Icons.auto_awesome, size: 18),
                label: const Text('دستیار آرا'),
                style: FilledButton.styleFrom(backgroundColor: cream, foregroundColor: brandWine),
                // REAL: بازکردن صفحه AR (تست موی مجازی) با دوربین
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.tonalIcon(
                onPressed: () => Navigator.pushNamed(context, '/market'),
                icon: const Icon(Icons.storefront),
                label: const Text('مارکت‌پلیس'),
                style: FilledButton.styleFrom(backgroundColor: cream, foregroundColor: brandWine),
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}
