import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme.dart';
import 'features/client_home.dart';
import 'features/booking.dart';
import 'features/artists_tab.dart';
import 'features/gallery.dart';
import 'features/marketplace.dart';
import 'features/journey.dart';
import 'features/profile.dart';
import 'features/admin_shell.dart';

void main() => runApp(const SalonApp());

class SalonApp extends StatelessWidget {
  const SalonApp({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (_) => Store(),
        child: MaterialApp(
          title: 'سالن عروس',
          debugShowCheckedModeBanner: false,
          theme: appTheme(),
          home: const RoleGate(),
          routes: {
            '/client': (_) => const ClientShell(),
            '/admin': (_) => const AdminShell(),
            '/booking': (_) => const BookingFlow(),
            '/journey': (_) => const JourneyPage(),
            '/gallery': (_) => const GalleryPage(),
            '/market': (_) => const MarketPage(),
            '/profile': (_) => const ProfilePage(),
            '/artists': (_) => const ArtistsPage(),
            '/artist': (_) => const AdminShell(roleArtist: true),
          },
          builder: (c, child) => Directionality(textDirection: TextDirection.rtl, child: child!),
        ),
      );
}

/// درایور دمو: انتخاب نقش. در نسخه واقعی فقط مشتری این را می‌بیند و
/// پنل هنرمند/مدیر در اپی دیگر با لاگین می‌آید.
class RoleGate extends StatelessWidget {
  const RoleGate({super.key});

  Widget _tile(BuildContext c, String t, String s, IconData ic, String route, Color col) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => Navigator.pushNamed(c, route),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(children: [
                CircleAvatar(backgroundColor: col.withOpacity(.15), foregroundColor: col, radius: 26, child: Icon(ic, size: 26)),
                const SizedBox(width: 14),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(t, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: brandWine)),
                  const SizedBox(height: 3),
                  Text(s, style: const TextStyle(fontSize: 12, color: inkSoft, height: 1.6)),
                ])),
                const Icon(Icons.chevron_left)
              ]),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: ListView(padding: const EdgeInsets.all(22), children: [
            const SizedBox(height: 30),
            const Icon(Icons.auto_awesome, color: gold, size: 44),
            const SizedBox(height: 12),
            const Text('سالن عروس', textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: brandWine)),
            Text('یک بار بیلد کنید، با برند هر سالن منتشر کنید', textAlign: TextAlign.center, style: const TextStyle(color: inkSoft, fontSize: 13)),
            const SizedBox(height: 28),
            _tile(context, 'اپ مشتری', 'رزرو، گالری، مارکت‌پلیس، چت دستیار', Icons.menu_book, '/client', brandWine),
            _tile(context, 'پنل مدیر (همراه با رول)', 'نوبت‌ها، کمیسیون، انبار، منابع جذب', Icons.space_dashboard_rounded, '/admin', const Color(0xFF8F6A35)),
            _tile(context, 'پنل هنرمند', 'نقشهٔ ساعت کاری، درآمد سهم و پروفایل', Icons.brush_rounded, '/artist', const Color(0xFF4F6A55)),
            const SizedBox(height: 14),
            const Text('نکته: داده‌ها دمو هستند؛ نقطة اتصال بک‌اند در فایل‌ها کامنت شده.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: inkSoft)),
          ]),
        ),
      );
}
