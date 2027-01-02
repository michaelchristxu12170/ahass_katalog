import 'package:material_ui/material_ui.dart';

import 'draf.dart';

const _label = {
  'kode_part': 'Kode Part',
  'nama_resmi': 'Nama Resmi',
  'nama_pasaran': 'Nama Pasaran',
  'harga_cdn': 'Harga CDN',
  'harga_jual': 'Harga Jual',
  'nama': 'Nama Motor',
  'sub_varian': 'Sub-varian',
  'kode_model': 'Kode Model',
  'tahun_mulai': 'Tahun Mulai',
  'tahun_selesai': 'Tahun Selesai',
  'kategori': 'Kategori',
  'catatan': 'Catatan',
};

class KartuDraf extends StatelessWidget {
  const KartuDraf(this.draf, {super.key, required this.onBuka});

  final Draf draf;
  final VoidCallback onBuka;

  @override
  Widget build(BuildContext context) {
    final merah = Theme.of(context).colorScheme.primary;
    final moving = draf.isi['moving'];
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: merah.withValues(alpha: 0.4)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.edit_note, color: merah),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    draf.motor ? 'Draf Motor' : 'Draf Sparepart',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (moving != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: moving == 'fast' ? merah : const Color(0xFF555555),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${moving.toUpperCase()} MOVING',
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
              ],
            ),
            if (draf.ada != null)
              Container(
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF4CC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.warning_amber, size: 18),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Kode sudah ada di database. Data lama tidak ditimpa.',
                      ),
                    ),
                  ],
                ),
              ),
            for (final e in _label.entries)
              if ((draf.isi[e.key] ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.value,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                      SelectableText(draf.isi[e.key]!),
                    ],
                  ),
                ),
            if (draf.motorTeks.isNotEmpty)
              ExpansionTile(
                tilePadding: EdgeInsets.zero,
                shape: const Border(),
                title: Text(
                  '${draf.motorTeks.length} motor cocok • Lihat daftar',
                ),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final m in draf.motorTeks)
                    Text('• ${m.replaceFirst(RegExp(r'^#\d+ '), '')}'),
                ],
              ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: onBuka,
              icon: const Icon(Icons.open_in_new, size: 18),
              label: Text(
                draf.ada == null ? 'Buka di Form' : 'Buka data yang ada',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
