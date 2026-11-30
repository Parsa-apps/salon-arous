import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../core/store.dart';
import '../core/models.dart';

/// دستیار گفتگوی سالن — قاعده‌محور در دمو؛ نسخه واقعی: LLM + RAG روی منوی همان سالن.
class ChatSheet extends StatefulWidget {
  const ChatSheet({super.key});
  @override
  State<ChatSheet> createState() => _ChatSheetState();
}

class _ChatSheetState extends State<ChatSheet> {
  final ctl = TextEditingController();
  static const quick = ['قیمت پکیج عروس؟', 'کی وقت خالیه؟', 'قانون لغو', 'آدرس سالن'];

  @override
  void dispose() { ctl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final st = context.watch<Store>();
    return DraggableScrollableSheet(
      initialChildSize: .78, minChildSize: .4, expand: false,
      builder: (_, dsc) => Container(
        decoration: const BoxDecoration(color: Color(0xFFFBF7F1), borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
        child: Column(children: [
          const SizedBox(height: 10),
          Container(width: 44, height: 4, decoration: BoxDecoration(color: brandWine.withValues(alpha: .25), borderRadius: BorderRadius.circular(9))),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 4),
            child: Row(children: [
              const CircleAvatar(backgroundColor: brandWine, child: Icon(Icons.auto_awesome, color: goldLight, size: 20)),
              const SizedBox(width: 10),
              const Expanded(child: Text('دستیار آرا · آنلاین ۲۴ ساعته', style: TextStyle(fontWeight: FontWeight.w800, color: brandWine, fontSize: 14.5))),
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded, color: inkSoft)),
            ]),
          ),
          Expanded(child: ListView(controller: dsc, reverse: true, padding: const EdgeInsets.all(16), children: [
            for (final m in st.chat.reversed) _bubble(m),
          ])),
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: quick.length, separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ActionChip(label: Text(quick[i], style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
                  backgroundColor: cream, shape: const RoundedRectangleBorder(side: BorderSide(color: brandWine)),
                  onPressed: () => st.send(quick[i])),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
            child: Row(children: [
              Expanded(child: TextField(
                controller: ctl, textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'سوال خود را بپرسید…', filled: true, fillColor: paper,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(99), borderSide: BorderSide(color: brandWine.withValues(alpha: .25))),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onSubmitted: (v) => _send(st, v),
              )),
              const SizedBox(width: 10),
              CircleAvatar(backgroundColor: brandWine, child: IconButton(icon: const Icon(Icons.send_rounded, color: goldLight, size: 18), onPressed: () => _send(st, ctl.text))),
            ]),
          ),
        ]),
      ),
    );
  }

  void _send(Store st, String v) { if (v.trim().isEmpty) return; st.send(v.trim()); ctl.clear(); }

  Widget _bubble(ChatMsg m) => Align(
        alignment: m.fromUser ? Alignment.centerLeft : Alignment.centerRight,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 5),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          constraints: const BoxConstraints(maxWidth: 310),
          decoration: BoxDecoration(
            color: m.fromUser ? brandWine : paper,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18), topRight: const Radius.circular(18),
              bottomLeft: m.fromUser ? Radius.zero : const Radius.circular(18),
              bottomRight: m.fromUser ? const Radius.circular(18) : Radius.zero,
            ),
            border: Border.all(color: brandWine.withValues(alpha: .12)),
          ),
          child: Text(m.text, style: TextStyle(fontSize: 12.5, height: 1.8, color: m.fromUser ? goldLight : null)),
        ),
      );
}
