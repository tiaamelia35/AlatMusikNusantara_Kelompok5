
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
          'Tentang Kami',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: darkGreen,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Icon(
                  Icons.graphic_eq_rounded,
                  color: gold,
                  size: 48,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Center(
              child: Text(
                'Nada Nusantara',
                style: TextStyle(
                  color: darkGreen,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Kenali Bunyi, Lestarikan Budaya',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textBrown,
                  fontSize: 13,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            const SizedBox(height: 28),

            _buildSectionTitle('Tentang Aplikasi'),
            const SizedBox(height: 10),
            _buildDescription(
              'Nada Nusantara merupakan aplikasi edukasi yang '
                  'memperkenalkan berbagai alat musik tradisional '
                  'Indonesia. Melalui aplikasi ini, pengguna dapat '
                  'mengenal nama, asal daerah, jenis, serta informasi '
                  'mengenai alat musik tradisional dari berbagai '
                  'wilayah di Indonesia.',
            ),

            const SizedBox(height: 24),
            _buildSectionTitle('Tujuan Kami'),
            const SizedBox(height: 10),
            _buildDescription(
              'Aplikasi Nada Nusantara dikembangkan sebagai media '
                  'pembelajaran digital untuk meningkatkan pengetahuan '
                  'dan ketertarikan masyarakat terhadap keberagaman '
                  'alat musik tradisional Indonesia serta mendukung '
                  'upaya pelestarian warisan budaya Nusantara.',
            ),

            const SizedBox(height: 24),
            _buildSectionTitle('Fitur Aplikasi'),
            const SizedBox(height: 12),

            _buildFeature(
              Icons.library_music_rounded,
              'Katalog Alat Musik',
              'Menjelajahi berbagai alat musik tradisional Indonesia.',
            ),
            _buildFeature(
              Icons.search_rounded,
              'Pencarian',
              'Memudahkan pengguna menemukan alat musik yang dicari.',
            ),
            _buildFeature(
              Icons.volume_up_rounded,
              'Audio',
              'Mendengarkan suara alat musik tradisional.',
            ),
            _buildFeature(
              Icons.favorite_rounded,
              'Favorit',
              'Menyimpan alat musik yang disukai.',
            ),

            const SizedBox(height: 28),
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
                    Icons.favorite_rounded,
                    color: gold,
                    size: 28,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Mari Lestarikan Budaya Indonesia',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: gold,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Setiap nada memiliki cerita, setiap alat musik '
                        'memiliki warisan budaya.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.5,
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: darkGreen,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildDescription(String text) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: const TextStyle(
        color: textBrown,
        fontSize: 13,
        height: 1.7,
      ),
    );
  }

  Widget _buildFeature(
      IconData icon,
      String title,
      String description,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFECE8D9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: darkGreen,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: darkGreen,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: textBrown,
                    fontSize: 12,
                    height: 1.4,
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
