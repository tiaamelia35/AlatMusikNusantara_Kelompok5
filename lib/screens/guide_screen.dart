
import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const Color darkGreen = Color(0xFF1E3F30);
  static const Color cream = Color(0xFFF7F3E8);
  static const Color gold = Color(0xFFE6C98C);
  static const Color textBrown = Color(0xFF514638);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Panduan Aplikasi',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang di Nada Nusantara!',
              style: TextStyle(
                color: darkGreen,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Ikuti panduan berikut untuk mengenal berbagai fitur '
                  'dan menjelajahi alat musik tradisional Indonesia.',
              style: TextStyle(
                color: textBrown,
                fontSize: 13,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 24),

            _buildGuideItem(
              number: '01',
              icon: Icons.home_rounded,
              title: 'Halaman Beranda',
              description:
              'Pada halaman beranda, pengguna dapat melihat '
                  'informasi pengenalan alat musik, klasifikasi '
                  'organologi, serta katalog alat musik tradisional.',
            ),

            _buildGuideItem(
              number: '02',
              icon: Icons.search_rounded,
              title: 'Pencarian Alat Musik',
              description:
              'Gunakan fitur pencarian untuk menemukan alat '
                  'musik berdasarkan nama atau informasi yang tersedia.',
            ),

            _buildGuideItem(
              number: '03',
              icon: Icons.library_music_rounded,
              title: 'Detail Alat Musik',
              description:
              'Pilih tombol detail pada alat musik untuk melihat '
                  'informasi lebih lengkap, seperti nama, asal daerah, '
                  'jenis, dan deskripsinya.',
            ),

            _buildGuideItem(
              number: '04',
              icon: Icons.volume_up_rounded,
              title: 'Mendengarkan Audio',
              description:
              'Tekan tombol dengar untuk memutar suara alat musik. '
                  'Gunakan tombol jeda jika ingin menghentikan '
                  'pemutaran sementara.',
            ),

            _buildGuideItem(
              number: '05',
              icon: Icons.favorite_rounded,
              title: 'Daftar Favorit',
              description:
              'Tekan ikon hati pada alat musik untuk menambahkannya '
                  'ke daftar favorit. Buka halaman Favorit untuk '
                  'melihat alat musik yang telah disimpan.',
            ),

            const SizedBox(height: 16),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: darkGreen,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.lightbulb_outline_rounded,
                    color: gold,
                    size: 30,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Selamat Menjelajahi!',
                    style: TextStyle(
                      color: gold,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Temukan keunikan suara dan cerita dari '
                        'berbagai alat musik tradisional Indonesia '
                        'bersama Nada Nusantara.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideItem({
    required String number,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFECE8D9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: darkGreen,
                  size: 23,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                number,
                style: const TextStyle(
                  color: Color(0xFFB28B4D),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  description,
                  style: const TextStyle(
                    color: textBrown,
                    fontSize: 12,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
