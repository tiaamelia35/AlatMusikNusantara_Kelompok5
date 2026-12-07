
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color primaryGreen = Color(0xFF124C39);
  static const Color lightGreen = Color(0xFFD5F5E5);
  static const Color backgroundColor = Color(0xFFF7F9FD);
  static const Color textColor = Color(0xFF202B36);

  bool autoAudio = false;
  bool culturalReminder = true;
  String audioQuality = 'MP3 Hemat (96kbps)';
  int selectedIndex = 3;

  final List<Map<String, dynamic>> notes = [
    {
      'title': 'Sasando (Rote, NTT)',
      'date': '14 Okt',
      'description':
      '"Analisis perbedaan susunan senar Sasando gong vs biola. Resonansi dan lontar memberi..."',
      'tag': 'Kordofon • 28 Senar',
      'color': Color(0xFF174D3A),
    },
    {
      'title': 'Angklung (Jawa Barat)',
      'date': '08 Okt',
      'description':
      '"Rangkuman pergeseran tangga nada Slendro & Pelog tradisional menuju skala diatonis..."',
      'tag': 'Idiofon • Bambu',
      'color': Color(0xFF427A65),
    },
    {
      'title': 'Sampe / Sape (Dayak)',
      'date': '29 Sep',
      'description':
      '"Pola petikan melodi Dayak Kenyah: senar pertama mengeksekusi motif ritmik pentatonis..."',
      'tag': 'Kordofon • Kayu Marang',
      'color': Color(0xFF72501A),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildProfileCard(),
                    const SizedBox(height: 26),
                    _buildNotesSection(),
                    const SizedBox(height: 26),
                    _buildPreferencesSection(),
                    const SizedBox(height: 26),
                    _buildAboutSection(),
                    const SizedBox(height: 24),
                    _buildBottomActions(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 8),
      child: Row(
        children: [
          const Spacer(),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nada',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                  height: 1.1,
                ),
              ),
              Text(
                'Nusantara',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: primaryGreen,
                  height: 1.1,
                ),
              ),
              Text(
                'Profil',
                style: TextStyle(
                  fontSize: 12,
                  color: textColor,
                ),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: textColor,
              size: 25,
            ),
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFFE6EBDD),
            child: Icon(Icons.person, color: primaryGreen, size: 23),
          ),
        ],
      ),
    );
  }

  // PROFILE CARD
  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFB9EBD2),
                        width: 3,
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 39,
                      backgroundColor: Color(0xFFE5EEE8),
                      child: Icon(
                        Icons.person,
                        size: 49,
                        color: primaryGreen,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -2,
                    right: -1,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.school,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'Arga Pradipta',
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.verified,
                          color: primaryGreen,
                          size: 19,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'arga.pradipta@mahasiswa.ac.id',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blueGrey,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE2F4ED),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Mahasiswa Etnomusikologi & Pengembang Flutter',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: primaryGreen,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 13),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F3FC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Expanded(
                  child: _StatItem(number: '15', label: 'Instrumen'),
                ),
                Expanded(
                  child: _StatItem(number: '4', label: 'Favorit'),
                ),
                Expanded(
                  child: _StatItem(number: '3', label: 'Catatan'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Edit Profil')),
                    );
                  },
                  icon: const Icon(Icons.edit, size: 17),
                  label: const Text('Edit Profil'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFEDF1FF),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.share_outlined,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // NOTES SECTION
  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.edit_note_rounded,
              color: Color(0xFF80633A),
              size: 22,
            ),
            const SizedBox(width: 7),
            const Expanded(
              child: Text(
                'Catatan Studi Etnomusikologi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE3C5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '3 Tersimpan',
                style: TextStyle(
                  fontSize: 10,
                  color: Color(0xFF805329),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        ...notes.map((note) => _buildNoteCard(note)),
      ],
    );
  }

  Widget _buildNoteCard(Map<String, dynamic> note) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: note['color'],
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  note['title'],
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
              Text(
                note['date'],
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            note['description'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: Color(0xFF697078),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5EEFF),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  note['tag'],
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF405A79),
                  ),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Membuka ${note['title']}'),
                    ),
                  );
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: const Row(
                  children: [
                    Text(
                      'Buka Detail',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: primaryGreen,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward,
                      size: 15,
                      color: primaryGreen,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // PREFERENCES SECTION
  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.tune_rounded,
              color: primaryGreen,
              size: 21,
            ),
            SizedBox(width: 8),
            Text(
              'Preferensi & Audio Flutter',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildSwitchTile(
                icon: Icons.volume_off_outlined,
                title: 'Putar Otomatis Audio',
                subtitle: 'Nonaktif default sesuai aturan tugas',
                value: autoAudio,
                onChanged: (value) {
                  setState(() => autoAudio = value);
                },
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  _buildSettingIcon(Icons.high_quality_outlined),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kualitas Streaming Audio',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Optimal untuk kompresi data seluler',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      setState(() => audioQuality = value);
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'MP3 Hemat (96kbps)',
                        child: Text('MP3 Hemat (96kbps)'),
                      ),
                      const PopupMenuItem(
                        value: 'MP3 Normal (128kbps)',
                        child: Text('MP3 Normal (128kbps)'),
                      ),
                      const PopupMenuItem(
                        value: 'MP3 Tinggi (320kbps)',
                        child: Text('MP3 Tinggi (320kbps)'),
                      ),
                    ],
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 125),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFC5F0D9),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        audioQuality,
                        style: const TextStyle(
                          fontSize: 11,
                          color: primaryGreen,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _buildSwitchTile(
                icon: Icons.notifications_active_outlined,
                title: 'Pengingat Studi Budaya',
                subtitle: 'Sapaan harian eksplorasi nada Nusantara',
                value: culturalReminder,
                onChanged: (value) {
                  setState(() => culturalReminder = value);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSettingIcon(IconData icon) {
    return Container(
      width: 39,
      height: 39,
      decoration: const BoxDecoration(
        color: Color(0xFFEDF2FF),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 21,
        color: primaryGreen,
      ),
    );
  }

  Widget _buildSwitchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        _buildSettingIcon(icon),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.white,
          activeTrackColor: primaryGreen,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: const Color(0xFFE3E1DA),
        ),
      ],
    );
  }

  // ABOUT SECTION
  Widget _buildAboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.info_outline_rounded,
              color: primaryGreen,
              size: 21,
            ),
            SizedBox(width: 8),
            Text(
              'Tentang Nada Nusantara',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 13),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Column(
            children: [
              _AboutRow(
                label: 'Versi Aplikasi',
                value: 'v1.0.0 (Flutter 3.x & Dart)',
              ),
              _AboutRow(
                label: 'Kerangka Proyek',
                value: 'Tugas Mobile Programming',
              ),
              _AboutRow(
                label: 'Basis Data Audio',
                value: 'Arsip Kemendikbud & Komunitas',
              ),
              _AboutRow(
                label: 'Lisensi & Hak Cipta',
                value: 'Etnomusikologi Terbuka CC-BY-SA',
              ),
            ],
          ),
        ),
      ],
    );
  }

  // BOTTOM ACTIONS
  Widget _buildBottomActions() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _resetData,
            icon: const Icon(Icons.restart_alt, size: 19),
            label: const Text('Reset Cache & Data Lokal'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEEF1FB),
              foregroundColor: const Color(0xFFB42D36),
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _logout,
            icon: const Icon(Icons.logout, size: 19),
            label: const Text('Keluar dari Sesi Mahasiswa'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDCE9FF),
              foregroundColor: const Color(0xFF3D5267),
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _resetData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Data Lokal?'),
        content: const Text(
          'Apakah kamu yakin ingin mereset cache dan data lokal?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(this.context).showSnackBar(
                const SnackBar(
                  content: Text('Fitur reset belum dihubungkan ke penyimpanan.'),
                ),
              );
            },
            child: const Text(
              'Reset',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar'),
        content: const Text(
          'Apakah kamu yakin ingin keluar dari sesi mahasiswa?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNavigation() {
    final items = [
      {'icon': Icons.home_outlined, 'label': 'Utama'},
      {'icon': Icons.search, 'label': 'Cari'},
      {'icon': Icons.bookmark_border, 'label': 'Favorit'},
      {'icon': Icons.person_outline, 'label': 'Profil'},
    ];

    return Container(
      padding: const EdgeInsets.only(top: 8, bottom: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(items.length, (index) {
            final isSelected = selectedIndex == index;

            return Expanded(
              child: InkWell(
                onTap: () {
                  setState(() => selectedIndex = index);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 17,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? lightGreen
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Icon(
                        items[index]['icon'] as IconData,
                        size: 22,
                        color: isSelected
                            ? primaryGreen
                            : const Color(0xFF454B50),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      items[index]['label'] as String,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? primaryGreen
                            : const Color(0xFF454B50),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// STATISTICS WIDGET
class _StatItem extends StatelessWidget {
  final String number;
  final String label;

  const _StatItem({
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF214D43),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: Color(0xFF39434B),
          ),
        ),
      ],
    );
  }
}

// ABOUT ROW WIDGET
class _AboutRow extends StatelessWidget {
  final String label;
  final String value;

  const _AboutRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF414A50),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 6,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF30383D),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
