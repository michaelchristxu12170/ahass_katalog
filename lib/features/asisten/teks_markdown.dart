import 'package:material_ui/material_ui.dart';

/// Renderer ringan: heading, bullet, divider, **tebal**, *miring*, `kode`.
class TeksMarkdown extends StatelessWidget {
  const TeksMarkdown(this.teks, {super.key});

  final String teks;

  static final _pola = RegExp(r'\*\*(.+?)\*\*|`([^`]+)`|\*([^*\s][^*]*)\*');

  List<InlineSpan> _sebaris(String s) {
    final hasil = <InlineSpan>[];
    var awal = 0;
    for (final m in _pola.allMatches(s)) {
      hasil.add(TextSpan(text: s.substring(awal, m.start)));
      hasil.add(
        TextSpan(
          text: m[1] ?? m[2] ?? m[3],
          style: m[1] != null
              ? const TextStyle(fontWeight: FontWeight.bold)
              : m[2] != null
              ? const TextStyle(
                  fontFamily: 'monospace',
                  fontFamilyFallback: ['Consolas', 'Courier New'],
                  backgroundColor: Color(0x22CC0000),
                )
              : const TextStyle(fontStyle: FontStyle.italic),
        ),
      );
      awal = m.end;
    }
    hasil.add(TextSpan(text: s.substring(awal)));
    return hasil;
  }

  @override
  Widget build(BuildContext context) {
    const judul = TextStyle(fontWeight: FontWeight.bold, fontSize: 16);
    final baris = teks.split('\n');
    final spans = <InlineSpan>[];
    for (final (i, b) in baris.indexed) {
      final h = RegExp(r'^#{1,4}\s+(.*)').firstMatch(b);
      final butir = RegExp(r'^(\s*)[-*]\s+(.*)').firstMatch(b);
      if (h != null) {
        spans.add(TextSpan(style: judul, children: _sebaris(h[1]!)));
      } else if (RegExp(r'^\s*-{3,}\s*$').hasMatch(b)) {
        spans.add(const TextSpan(text: '────────────'));
      } else if (butir != null) {
        spans.add(TextSpan(text: '${butir[1]}  •  '));
        spans.addAll(_sebaris(butir[2]!));
      } else {
        spans.addAll(_sebaris(b));
      }
      if (i < baris.length - 1) spans.add(const TextSpan(text: '\n'));
    }
    return SelectableText.rich(TextSpan(children: spans));
  }
}
