import 'package:flutter/material.dart';
import 'models.dart';

/// استور مرکزی دمو. در نسخه واقعی هر بخش پشت یک سرویس است:
/// Roster API (نوبت‌ها) · Pay (درگاه) · SMS · Market API · Chatbot LLM
class Store extends ChangeNotifier {
  // ---------- داده‌ها ----------
  final services = const [
    Service('pkg', 'پکیج کامل عروس', 'میکاپ HD + شینیون + مژه + ترمیم شب مراسم', 12800000, 180, 'card_giftcard', 'pkg'),
    Service('mk', 'میکاپ HD مجلسی', 'پوست نرم‌الایت + مژه طبیعی', 6500000, 75, 'face_retouching', 'mk'),
    Service('ha', 'شینیون و مدل مو', 'با تاج و اکسسوری سالن', 4200000, 90, 'content_cut', 'ha'),
    Service('nl', 'ژلیش و ناخن عروس', 'طرح مینیمال + مانیکور', 1450000, 60, 'nails', 'nl'),
    Service('sk', 'فیشیال و آماده‌سازی پوست', 'پیشنهادی ۱۴ روز قبل مراسم', 2100000, 60, 'spa', 'sk'),
  ];
  final artists = const [
    Artist('a1', 'سارا محمدی', 'میکاپ', 4.9, 312, 45),
    Artist('a2', 'نگار رستمی', 'شینیون و رنگ', 4.8, 204, 40),
    Artist('a3', 'رها امینی', 'پوست و لیزر', 4.7, 151, 38),
    Artist('a4', 'لیلا کاظمی', 'ناخن', 4.8, 96, 35),
  ];
  final products = const [
    Product('p1', 'لباس عروس A-لاین دست‌دوم', 'بوتیک رویا', '۳۸', 4500000, 39000000, 20, 'dress'),
    Product('p2', 'تاج مروارید دست‌ساز', 'کارگاه آرا', 'فری', 900000, 8500000, 25, 'accessory'),
    Product('p3', 'کیف شب رز‌گلد', 'بوتیک رویا', 'فری', 650000, 5200000, 20, 'accessory'),
    Product('p4', 'پالت میکاپ عروس (نو)', 'انبار سالن', '-', 3200000, 3200000, 0, 'makeup'),
    Product('p5', 'رقابی دانتل مشکی', 'استودیو نگار', 'فری', 4800000, 52000000, 20, 'dress'),
    Product('p6', 'وشیال گیپور فرانسوی', 'بوتیک رویا', 'فری', 780000, 6900000, 25, 'accessory'),
  ];
  final checklist = [
    ChecklistItem('تست میکاپ با هنرمند', 'هماهنگ رنگ با لباس و گل', 'انجام شد', true),
    ChecklistItem('فیشیال آماده‌سازی پوست', 'پروتکل ۴ جلسه‌ای', 'انجام شد', true),
    ChecklistItem('مشاوره رنگ و مدل مو', 'استودیوی مجازی', 'انجام شد', true),
    ChecklistItem('پرو نهایی لباس و اکسسوری', 'هماهنگی تاج با فرم شینیون', '۷ روز', false),
    ChecklistItem('اپیلاسیون و موز بدن', 'حداقل ۴۸ ساعت قبل از مراسم', '۳ روز', false),
    ChecklistItem('ژلیش و مانیکور عروس', 'مروارید مینیمال', '۲ روز', false),
    ChecklistItem('رزرو ریتاچ شب مراسم', 'کیف ترمیم + کمک‌میکاپ', '۴۸ ساعت', false),
  ];
  // نوبت‌های امروز هنرمند a1 (برای پنل هنرمند و مدیر)
  final jobsA1 = const [
    Job('مریم قربانی', 'پکیج کامل عروس', 0, 150, '0xFF7C2237'),
    Job('شبنم زارع', 'میکاپ مجلسی', 6, 60, '0xFF8F6A35'),
    Job('الناز صبری', 'ترمیم شب مراسم', 10, 90, '0xFF4a3a63'),
  ];

  // ---------- وضعیت رزرو ----------
  final picked = <Service>[];
  Artist? artist;
  int day = 0;
  String? slot;

  double get discounted => (total * (total >= 18000000 ? .90 : .95));
  int get total => picked.fold(0, (s, e) => s + e.price);
  int get totalMinutes => picked.fold(0, (s, e) => s + e.minutes);
  Service svc(String id) => services.firstWhere((x) => x.id == id);
  Artist? arts(String id) {
    for (final a in artists) {
      if (a.id == id) return a;
    }
    return null;
  }

  void toggle(Service s) {
    picked.contains(s) ? picked.remove(s) : picked.add(s);
    notifyListeners();
  }

  List<Slot> slotsFor(int d) => List.generate(12, (i) => Slot('${(9 + i).toString().padLeft(2, '0')}:۰۰', (d * 37 + i * 13) % 7 < 2));

  void pickSlot(String t) { slot = t; notifyListeners(); }
  void setArtist(Artist? a) { artist = a; notifyListeners(); }
  void setDay(int d) { day = d; notifyListeners(); }

  final bookings = <Booking>[];
  Booking? confirm(Store st) {
    if (st.slot == null || st.picked.isEmpty) return null;
    final b = Booking(
      id: 'B${1000 + bookings.length}',
      client: 'مریم قربانی',
      serviceIds: st.picked.map((e) => e.id).join('+'),
      artistId: st.artist?.id ?? 'a1',
      dayLabel: 'امروز',
      time: st.slot!,
      price: st.discounted.round(),
      category: st.picked.first.category,
    );
    bookings.insert(0, b);
    picked.clear(); slot = null; artist = null;
    notifyListeners();
    return b;
  }

  // ---------- مارکت‌پلیس ----------
  final cart = <Product>[];
  int get cartTotal => cart.fold(0, (s, e) => s + e.rentPrice);
  int get marketCommission => cart.fold(0, (s, e) => s + (e.rentPrice * e.commissionPercent / 100).round());
  void setCheck(int i, bool v) { checklist[i].done = v; notifyListeners(); }

  void addCart(Product p) { cart.add(p); notifyListeners(); }
  void removeCart(Product p) { cart.remove(p); notifyListeners(); }

  // ---------- چت‌باتر (قاعدمحور؛ در نسخه واقعی: LLM + بافت رزروها) ----------
  final chat = <ChatMsg>[ChatMsg(false, 'سلام مریم جان 🌸 من «آرا» هستم، دستیار سالن. از قیمت پکیج تا رزرو لغو — در خدمتم.')];
  void send(String text) {
    chat.add(ChatMsg(true, text));
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 650), () {
      chat.add(ChatMsg(false, reply(text.toLowerCase())));
      notifyListeners();
    });
  }

  String reply(String t) {
    if (t.contains('قیمت') || t.contains('هزینه') || t.contains('چنده')) {
      return 'پکیج کامل عروس ${faPrice(12800000)} با ۱۵٪ تخفیف معرفی این ماه. میکاپ HD ${faPrice(6500000)}، شینیون ${faPrice(4200000)}. بیعانه ۲ میلیون، باقیمانده در سالن 💛';
    }
    if (t.contains('رزرو') || t.contains('نوبت') || t.contains('وقت')) {
      return 'بهترین روز برای هفتهٔ آینده پنجشنبه‌است؛ همین حالا در بخش «رزرو» ساعت سبز (آزاد) را انتخاب کن. اگر عروس هستی پیشنهادم پکیج کامل + ریتاچ شب مراسم است.';
    }
    if (t.contains('لغو') || t.contains('کنسل')) {
      return 'لغو تا ۴۸ ساعت قبل آزاد است؛ بیعانه به کیف پول برمی‌گردد. بعد از آن، بیعانه به‌عنوان ریتاچ رایگان تبدیل می‌شود 😊';
    }
    if (t.contains('آدرس') || t.contains('ساعت') || t.contains('کجاست')) return 'زعفرانیه، خیابان فرشته، پلاک ۱۲ · هر روز ۹ تا ۲۱ (جمعه‌ها فقط با وقت قبلی).';
    if (t.contains('میکاپ') || t.contains('مژه') || t.contains('طرح')) return 'اینستاگرام را ببین — یا در اپ «تست موی مجازی» را امتحان کن تا قبل از رزرو نتیجه را روی عکس خودت ببینی!';
    if (t.contains('سلام') || t.contains('درود')) return 'سلام! چطور کمکت کنم؟ قیمت، رزرو یا لغو؟';
    return 'این را ثبت کردم 👌 اگر پاسخ دقیق را برایت SMS کنم؟ یک شماره در پروفایل بگذار یا از منوی پایین یکی از موضوع‌ها را انتخاب کن.';
  }

  // ---------- پنل مدیر · KPI ----------
  double get occupancy => .86;
  int get todayRevenue => 48600000;
  int commissionFor(String artistId) =>
      bookings.where((b) => b.artistId == artistId).fold(0, (s, b) => s + (b.price * (arts(artistId)?.commissionPercent ?? 40) / 100).round());
}
