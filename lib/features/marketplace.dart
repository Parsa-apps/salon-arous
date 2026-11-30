import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

/// مارکت‌پلیس: اجاره لباس/اکسسوری + فروش مواد انبار.
/// مدل درآمدی: کمیسیون هر تراکنش + اجاره‌های تکراری بعد از هر عروسی.
class MarketTab extends StatelessWidget {
  const MarketTab({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFFBF7F1),
        appBar: AppBar(title: const Text('بازار عروس')),
        body: const _MarketBody(),
      );
}

class MarketPage extends StatelessWidget {
  const MarketPage({super.key});
  @override
  Widget build(BuildContext context) => const MarketTab();
}

class _MarketBody extends StatefulWidget {
  const _MarketBody();
  @override
  State<_MarketBody> createState() => _MarketBodyState();
}

class _MarketBodyState extends State<_MarketBody> {
  String cat = 'all';
  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    final list = st.products.where((p) => cat == 'all' || p.kind == cat).toList();
    return Column(children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 10),
        child:
            Wrap(spacing: 7, children: [
          for (final c in [['all', 'همه'], ['dress', 'لباس'], ['accessory', 'اکسسوری'], ['makeup', 'پک میکاپ']])
            ChoiceChip(
              label: Text(c[1], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
              selected: cat == c[0],
              onSelected: (_) => setState(() => cat = c[0]),
              backgroundColor: paper, selectedColor: brandWine,
              labelStyle: TextStyle(color: cat == c[0] ? goldLight : null),
              shape: const RoundedRectangleBorder(side: BorderSide(color: brandWine, width: 0)),
            ),
        ]),
      ),
      Container(
        margin: const EdgeInsets.symmetric(horizontal: 18),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: const Color(0xFFF9EFDC), borderRadius: BorderRadius.circular(14), border: Border.all(color: gold.withValues(alpha: .5))),
        child: const Row(children: [
          Icon(Icons.verified_user_outlined, size: 18, color: Color(0xFF8f6a35)),
          SizedBox(width: 8),
          Expanded(child: Text('تأیید فروشنده + بیمه اجاره ۲٪ + پرو سایز در سالن قبل از تحویل', style: TextStyle(fontSize: 11, height: 1.7, color: Color(0xFF5d4a2b)))),
        ]),
      ),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.all(18),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: .72),
          itemCount: list.length,
          itemBuilder: (_, i) => _prod(context, st, list[i]),
        ),
      ),
      // نوار سبد خرید
      if (st.cart.isNotEmpty)
        Material(
          color: Colors.transparent,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: InkWell(
              onTap: () => _checkout(context, st),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF7C2237), Color(0xFF3B0F1D)]), borderRadius: BorderRadius.circular(20)),
                child: Row(children: [
                  const Icon(Icons.shopping_bag_outlined, color: goldLight, size: 20),
                  const SizedBox(width: 10),
                  Text('${fa(st.cart.length)} کالا · ${faPrice(st.cartTotal)}', style: const TextStyle(fontWeight: FontWeight.w800, color: Colors.white)),
                  const Spacer(),
                  const Text('تسویه و پرو', style: TextStyle(fontWeight: FontWeight.w800, color: goldLight)),
                ]),
              ),
            ),
          ),
        ),
    ]);
  }

  static const _g = [
    [Color(0xFFEFD9C6), Color(0xFFB08968), Color(0xFF5A162B)],
    [Color(0xFFF4DDE2), Color(0xFF94485E), Color(0xFF2A121C)],
    [Color(0xFFE8D5BD), Color(0xFF8F6A35), Color(0xFF3B0F1D)],
    [Color(0xFFCBB9C4), Color(0xFF7C5B6B), Color(0xFF2A121C)],
    [Color(0xFFEBD9B9), Color(0xFFA86B3C), Color(0xFF2E1A12)],
    [Color(0xFFD8CDBF), Color(0xFF8C7469), Color(0xFF3B0F1D)],
  ];

  Widget _prod(BuildContext c, Store st, Product p) {
    final gi = st.products.indexOf(p) % _g.length;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(children: [
        Expanded(
          child: Stack(fit: StackFit.expand, children: [
            DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: _g[gi], begin: Alignment.topLeft, end: Alignment.bottomRight))),
            Positioned(top: 8, right: 8, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: Colors.white.withValues(alpha: .85), borderRadius: BorderRadius.circular(99)),
              child: Text('سایز ${p.size}', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: brandWine)),
            )),
            Positioned(bottom: 8, left: 8, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: const Color(0xCE1C0A12), borderRadius: BorderRadius.circular(99)),
              child: Text('کمیسیون سالن ${fa(p.commissionPercent)}٪', style: const TextStyle(fontSize: 9.5, color: goldLight)),
            )),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(11, 9, 11, 11),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(p.name, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text(p.seller, style: const TextStyle(fontSize: 10, color: inkSoft)),
            const SizedBox(height: 6),
            Row(children: [
              Expanded(child: Text(fa(p.rentPrice), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: brandWine))),
              const Text('/ شب', style: TextStyle(fontSize: 9.5, color: inkSoft)),
              SizedBox(
                height: 32, width: 34,
                child: FilledButton(
                  style: FilledButton.styleFrom(padding: EdgeInsets.zero, shape: const CircleBorder()),
                  onPressed: () { st.addCart(p); ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content: Text('به سبد اضافه شد'))); },
                  child: const Icon(Icons.add, size: 18),
                ),
              ),
            ]),
          ]),
        ),
      ]),
    );
  }

  void _checkout(BuildContext c, Store st) {
    // REAL: /orders/create → درگاه → فاکتور PDF + پیامک پرو
    showDialog(context: c, builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text('تکمیل اجاره 🛍️', style: TextStyle(color: brandWine)),
      content: Text('اجاره: ${faPrice(st.cartTotal)}\nخدمات پرو + شست‌وشو: رایگان (سالن)\nکمیسیون توزیع‌شده: ${faPrice(st.marketCommission)}', style: const TextStyle(height: 2.1, fontSize: 13)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c), child: const Text('انصراف')),
        FilledButton(onPressed: () { st.cart.clear(); Navigator.pop(c); ScaffoldMessenger.of(c).showSnackBar(const SnackBar(content: Text('رزرو پرو و اجاره نهایی شد — پیامک زمان تحویل ارسال می‌شود'))); }, child: const Text('پرداخت')),
      ],
    ));
  }
}
