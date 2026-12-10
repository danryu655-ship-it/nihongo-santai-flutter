import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../widgets.dart';
import '../data/ui_strings.dart';

/// Tab Katalog — katalog penjualan merch Nihongo Santai (user 1 Des
/// 08:43 WIB: "Katalog nya ubah jadi penjualan design baju, totebag,
/// topi, sweater yang kemarin saja").
///
/// Produk = desain streetwear yang dibuat 30 Nov 2026 di chat
/// "Desain Merch Nihongo Santai" (gambar di assets/images/merch-*).
/// Jujur di layar: gambar adalah mockup desain, dijual pre-order.
/// TANPA harga (user 1 Des 08:55 WIB: "tdak usah pake harga,
/// langsung hubungi aja ke 085694464530") — detail produk gaya
/// checkout video FB (reel 2048421992523017) dengan stepper jumlah
/// + tombol WhatsApp ke nomor itu.
class KatalogScreen extends StatelessWidget {
  const KatalogScreen({super.key});

  /// Nomor WhatsApp pemesanan merch (user 1 Des 08:55 WIB).
  static const _waNumber = '6285694464530';
  static const _waDisplay = '0856-9446-4530';

  static final _products = [
    _Product(
      image: 'assets/images/merch-hoodie.jpg',
      name: 'Hoodie Nihongo',
      desc: 'Sweater hoodie hitam oversize — 日本語 + NIHONGO SANTAI, sakura di lengan.',
      tag: tr('cat_sweater'),
    ),
    _Product(
      image: 'assets/images/merch-kaos-kana-putih.jpg',
      name: 'Kaos Kana',
      desc: 'Kaos putih — あいうえお + NIHONGO SANTAI. Belajar hiragana sambil tampil keren.',
      tag: tr('cat_shirt'),
    ),
    _Product(
      image: 'assets/images/merch-kaos-kana-hitam.jpg',
      name: 'Kaos Kana Hitam',
      desc: 'Kaos hitam oversize — tulisan putih あいうえお + NIHONGO SANTAI.',
      tag: tr('cat_shirt'),
    ),
    _Product(
      image: 'assets/images/merch-kaos-tokyo-tower.jpg',
      name: 'Kaos Tokyo Tower',
      desc: 'Kaos hitam — Tokyo Tower oranye + kelopak sakura + 日本語.',
      tag: tr('cat_shirt'),
    ),
    _Product(
      image: 'assets/images/merch-totebag-topi.jpg',
      name: 'Totebag Sakura + Topi N5',
      desc: 'Totebag hitam 日本語サンタライ + sakura, sepasang dengan topi bordir N5.',
      tag: tr('cat_tote_hat'),
    ),
    _Product(
      image: 'assets/images/merch-full-look.jpg',
      name: 'Full Look Shibuya',
      desc: 'Set lengkap: hoodie + topi N5 + totebag sakura — gaya Tokyo malam.',
      tag: tr('cat_fullset'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: navScrollPadding(context),
      children: [
        Text(
          tr('merch_title'),
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          tr('merch_desc'),
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.62,
          ),
          itemCount: _products.length,
          itemBuilder: (context, i) => _productCard(context, _products[i]),
        ),
        const SizedBox(height: 16),
        Text(
          tr('mockup_note'),
          style: TextStyle(color: Colors.grey, fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _productCard(BuildContext context, _Product p) {
    return AppCard(
      onTap: () => _showDetail(context, p),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              p.image,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            p.name,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Text(
              p.desc,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: brandLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  p.tag,
                  style: TextStyle(
                    color: brand,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: brand,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  tr('preorder'),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Gambar produk ukuran penuh: ketuk gambar kecil di pop-up detail
  /// untuk melihat gambar besar; ketuk gambar besar untuk menutup.
  void _showFullImage(BuildContext context, _Product p) {
    showDialog(
      context: context,
      builder: (context) => GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(p.image, fit: BoxFit.contain),
          ),
        ),
      ),
    );
  }

  /// Detail produk gaya checkout video FB (reel 2048421992523017):
  /// thumbnail + stepper jumlah + tombol aksi gradient — tanpa harga,
  /// tombol membuka WhatsApp dengan pesan berisi produk + jumlah.
  void _showDetail(BuildContext context, _Product p) {
    var qty = 1;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          final waText = Uri.encodeComponent(
            'Halo, saya mau pesan ${p.name} x$qty (Nihongo Santai)',
          );
          return Dialog(
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                      gradient: LinearGradient(
                        colors: [Color(0xFFE0E7FF), Color(0xFFF3E8FF)],
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => _showFullImage(context, p),
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.asset(
                                  p.image,
                                  width: 64,
                                  height: 64,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                right: 2,
                                bottom: 2,
                                child: Container(
                                  padding: const EdgeInsets.all(2),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.55),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(
                                    Icons.zoom_in,
                                    size: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                p.tag,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.desc, style: const TextStyle(fontSize: 14)),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Text(
                              tr('qty'),
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 18),
                                    onPressed: qty > 1
                                        ? () => setDialogState(() => qty--)
                                        : null,
                                  ),
                                  Text(
                                    '$qty',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 18),
                                    onPressed: () =>
                                        setDialogState(() => qty++),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: const LinearGradient(
                                colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(
                                    0xFF2563EB,
                                  ).withValues(alpha: 0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () async {
                                final uri = Uri.parse(
                                  'https://wa.me/$_waNumber?text=$waText',
                                );
                                final ok = await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );
                                if (!ok && context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        tr('wa_fail'),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: 13),
                                child: Text(
                                  tr('contact_wa'),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Center(
                          child: GestureDetector(
                            onTap: () {
                              Clipboard.setData(
                                const ClipboardData(text: '085694464530'),
                              );
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(tr('number_copied')),
                                ),
                              );
                            },
                            child: Text(
                              tr('contact_or', {'wa': _waDisplay}),
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Product {
  const _Product({
    required this.image,
    required this.name,
    required this.desc,
    required this.tag,
  });

  final String image;
  final String name;
  final String desc;
  final String tag;
}
