/// مدل‌های داده — نسخه دمو (این مدل‌ها کپی API واقعی هستند،
/// وقتی به SQLite/فایر‌بییس/Supabase وصلشان کنیم همان API DTO می‌مانند).
library;

/// تبدیل ارقام لاتین به فارسی + هزارگان
String fa(Object n) {
  const map = {'0': '۰', '1': '۱', '2': '۲', '3': '۳', '4': '۴', '5': '۵', '6': '۶', '7': '۷', '8': '۸', '9': '۹'};
  var s = n.toString();
  final i = s.indexOf('.');
  if (i > 0) s = s.substring(0, i);
  final parts = <String>[];
  var rest = s;
  while (rest.length > 3) {
    parts.insert(0, rest.substring(rest.length - 3));
    rest = rest.substring(0, rest.length - 3);
  }
  parts.insert(0, rest);
  final out = parts.join('٬');
  return out.split('').map((c) => map[c] ?? c).join();
}

class Service {
  final String id, name, desc, icon;
  final int price; // تومان
  final int minutes;
  final String category; // mk, ha, sk, nl, pkg
  const Service(this.id, this.name, this.desc, this.price, this.minutes, this.icon, this.category);
}

class Artist {
  final String id, name, role;
  final double rating;
  final int reviews;
  final int commissionPercent;
  const Artist(this.id, this.name, this.role, this.rating, this.reviews, this.commissionPercent);
}

class Slot {
  final String time; // HH:mm
  final bool busy;
  const Slot(this.time, this.busy);
}

class Booking {
  final String id, client, serviceIds, artistId, dayLabel, time;
  final int price;
  final String category;
  const Booking({required this.id, required this.client, required this.serviceIds, required this.artistId, required this.dayLabel, required this.time, required this.price, required this.category});
}

class Product {
  final String id, name, seller, size;
  final int rentPrice, buyPrice, commissionPercent;
  final String kind; // dress, accessory, makeup
  const Product(this.id, this.name, this.seller, this.size, this.rentPrice, this.buyPrice, this.commissionPercent, this.kind);
}

class Job {
  final String clientId, serviceName;
  final int startHour, minutes; // از 9:00
  final String barColor;
  const Job(this.clientId, this.serviceName, this.startHour, this.minutes, this.barColor);
}

class ChecklistItem {
  final String title, sub, due;
  bool done;
  ChecklistItem(this.title, this.sub, this.due, this.done);
}

class ChatMsg {
  final bool fromUser;
  final String text;
  ChatMsg(this.fromUser, this.text);
}

String faPrice(int v) => '${fa(v)} تومان';
