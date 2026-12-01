import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets.dart';

/// Tab Katalog — katalog penjualan merch Nihongo Santai (user 1 Des
/// 08:43 WIB: "Katalog nya ubah jadi penjualan design baju, totebag,
/// topi, sweater yang kemarin saja").
///
/// Produk = desain streetwear yang dibuat 30 Nov 2026 di chat
/// "Desain Merch Nihongo Santai" (gambar di assets/images/merch-*).
/// Jujur di layar: gambar adalah mockup desain, dijual pre-order
/// lewat toko Lynk — harga belum ditetapkan user (tambahkan nanti).
class KatalogScreen extends StatelessWidget {
  const KatalogScreen({super.key});

  static const _storeUrl = 'https://lynk.id/nihongosantai';

  static const _products = [
    _Product(
      image: 'assets/images/merch-hoodie.jpg',
      name: 'Hoodie Nihongo',
      desc: 'Sweater hoodie hitam oversize — 日本語 + NIHONGO SANTAI, sakura di lengan.',
      tag: 'Sweater',
    ),
    _Product(
      image: 'assets/images/merch-kaos-kana-putih.jpg',
      name: 'Kaos Kana',
      desc: 'Kaos putih — あいうえお + NIHONGO SANTAI. Belajar hiragana sambil tampil keren.',
      tag: 'Baju',
    ),
    _Product(
      image: 'assets/images/merch-kaos-kana-hitam.jpg',
      name: 'Kaos Kana Hitam',
      desc: 'Kaos hitam oversize — tulisan putih あいうえお + NIHONGO SANTAI.',
      tag: 'Baju',
    ),
    _Product(
      image: 'assets/images/merch-kaos-tokyo-tower.jpg',
      name: 'Kaos Tokyo Tower',
      desc: 'Kaos hitam — Tokyo Tower oranye + kelopak sakura + 日本語.',
      tag: 'Baju',
    ),
    _Product(
      image: 'assets/images/merch-totebag-topi.jpg',
      name: 'Totebag Sakura + Topi N5',
      desc: 'Totebag hitam 日本語サンタライ + sakura, sepasang dengan topi bordir N5.',
      tag: 'Totebag & Topi',
    ),
    _Product(
      image: 'assets/images/merch-full-look.jpg',
      name: 'Full Look Shibuya',
      desc: 'Set lengkap: hoodie + topi N5 + totebag sakura — gaya Tokyo malam.',
      tag: 'Set Lengkap',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        const Text(
          'Merch Nihongo Santai',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Desain asli Nihongo Santai — pre-order lewat toko Lynk.',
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
        const Text(
          'Gambar adalah mockup desain — warna dan detail akhir bisa sedikit berbeda saat produksi.',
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
                child: const Text(
                  'PRE-ORDER',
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

  void _showDetail(BuildContext context, _Product p) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: EdgeInsets.zero,
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
                child: Image.asset(
                  p.image,
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(p.desc, style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 12),
                    const Text(
                      'Pre-order lewat toko Lynk:',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    const SelectableText(
                      _storeUrl,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Tutup'),
          ),
          FilledButton(
            onPressed: () {
              Clipboard.setData(const ClipboardData(text: _storeUrl));
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Link toko disalin')),
              );
            },
            child: const Text('Salin link toko'),
          ),
        ],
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
