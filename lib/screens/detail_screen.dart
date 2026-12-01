
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

const Color primaryGreen = Color(0xFF176B48);
const Color darkGreen = Color(0xFF104C37);
const Color lightGreen = Color(0xFFE8F3EC);
const Color backgroundColor = Color(0xFFF7F8FC);
const Color textDark = Color(0xFF26332D);
const Color textGrey = Color(0xFF78827C);
const Color lightPurple = Color(0xFFF0F1FC);

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AudioPlayer audioPlayer;

  bool isPlaying = false;
  bool isAudioReady = false;
  int? editingIndex;

  Duration audioDuration = Duration.zero;
  Duration audioPosition = Duration.zero;

  String? audioError;

  final TextEditingController noteController = TextEditingController();

  final List<String> notes = [
    'Perlu konfirmasi jumlah dawai standar pada Sasando gong (biasanya 7-11 senar) vs Sasando biola (30-32 senar) untuk tugas etnomusikologi bab 3.',
  ];

  @override
  void initState() {
    super.initState();

    audioPlayer = AudioPlayer();

    audioPlayer.onDurationChanged.listen((duration) {
      if (!mounted) return;

      setState(() {
        audioDuration = duration;
      });
    });

    audioPlayer.onPositionChanged.listen((position) {
      if (!mounted) return;

      setState(() {
        audioPosition = position;
      });
    });

    audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });

    audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;

      setState(() {
        isPlaying = false;
        audioPosition = Duration.zero;
      });
    });

    _prepareAudio();
  }

  Future<void> _prepareAudio() async {
    try {
      debugPrint('Mencoba memuat audio Sasando...');

      await audioPlayer.setSource(
        AssetSource('audio/sasando.mp3'),
      );

      if (!mounted) return;

      setState(() {
        isAudioReady = true;
        audioError = null;
      });

      debugPrint('Audio berhasil dimuat!');
    } catch (e, stackTrace) {
      debugPrint('GAGAL MEMUAT AUDIO: $e');
      debugPrint('DETAIL ERROR: $stackTrace');

      if (!mounted) return;

      setState(() {
        isAudioReady = false;
        audioError = e.toString();
      });
    }
  }

  Future<void> _toggleAudio() async {
    if (!isAudioReady) return;

    try {
      if (isPlaying) {
        await audioPlayer.pause();
      } else {
        if (audioDuration > Duration.zero &&
            audioPosition >= audioDuration) {
          await audioPlayer.seek(Duration.zero);
        }

        await audioPlayer.resume();
      }
    } catch (e) {
      debugPrint('Playback error: $e');
    }
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    final seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: textDark,
          ),
        ),
        title: const Text(
          'Detail...',
          style: TextStyle(
            color: textDark,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.share_outlined,
              color: textDark,
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: lightGreen,
              child: Icon(
                Icons.person,
                color: primaryGreen,
                size: 20,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 30),
        children: [
          _buildVerification(),

          const SizedBox(height: 15),

          _buildHero(),

          const SizedBox(height: 18),

          _buildAudioPlayer(),

          const SizedBox(height: 17),

          _buildQuickInfo(),

          const SizedBox(height: 23),

          _buildDescription(),

          const SizedBox(height: 20),

          _buildMaterials(),

          const SizedBox(height: 16),

          _buildSoundCharacteristics(),

          const SizedBox(height: 15),

          _buildHowToPlay(),

          const SizedBox(height: 15),

          _buildCulturalFunction(),

          const SizedBox(height: 18),

          _buildCraftGallery(),

          const SizedBox(height: 22),

          _buildNotes(),
        ],
      ),
    );
  }

  // VERIFICATION HEADER

  Widget _buildVerification() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFECEBE4),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Text(
            'ARSIP ETNOMUSIKOLOGI',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: textDark,
              letterSpacing: 0.3,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(
          Icons.verified,
          size: 15,
          color: primaryGreen,
        ),
        const SizedBox(width: 4),
        const Expanded(
          child: Text(
            'Terverifikasi',
            style: TextStyle(
              fontSize: 10,
              color: primaryGreen,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            color: Color(0xFFE8EDF7),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.favorite,
              color: Color(0xFF775322),
              size: 19,
            ),
            constraints: const BoxConstraints(
              minWidth: 36,
              minHeight: 36,
            ),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }

  // HERO IMAGE

  Widget _buildHero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: 220,
            child: Image.network(
              'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFD5C6A7),
                  child: const Icon(
                    Icons.music_note_rounded,
                    color: Colors.white,
                    size: 75,
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.28),
                    Colors.transparent,
                    Colors.black.withOpacity(0.78),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 10,
            left: 10,
            right: 10,
            child: Row(
              children: [
                _heroTag(
                  Icons.location_on_outlined,
                  'Pulau Rote, NTT',
                ),
                const SizedBox(width: 6),
                _heroTag(
                  Icons.music_note,
                  'Alat Musik Tradisional',
                ),
              ],
            ),
          ),
          const Positioned(
            left: 14,
            right: 14,
            bottom: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KORDOFON (PETIK) • Resonansi Daun Lontar',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Sasando Rote',
                  style: TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroTag(IconData icon, String label) {
    return Flexible(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 11,
              color: primaryGreen,
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // AUDIO PLAYER

  Widget _buildAudioPlayer() {
    final totalMilliseconds = audioDuration.inMilliseconds;

    final currentMilliseconds = totalMilliseconds > 0
        ? audioPosition.inMilliseconds.clamp(0, totalMilliseconds)
        : 0;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF397A5F),
            Color(0xFF155239),
          ],
        ),
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: darkGreen.withOpacity(0.13),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.graphic_eq_rounded,
                color: Colors.white,
                size: 21,
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dengarkan Suaranya',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Cuplikan Akustik Asli Sasando NTT',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  totalMilliseconds > 0
                      ? '${audioDuration.inSeconds} Detik'
                      : 'Audio',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              InkWell(
                onTap: isAudioReady ? _toggleAudio : null,
                borderRadius: BorderRadius.circular(50),
                child: Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: isAudioReady
                        ? const Color(0xFFC3F4D5)
                        : Colors.white54,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    color: darkGreen,
                    size: 27,
                  ),
                ),
              ),

              const SizedBox(width: 13),

              Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment:
                      CrossAxisAlignment.end,
                      children: List.generate(25, (index) {
                        final heights = [
                          12, 18, 24, 14, 28,
                          20, 32, 17, 26, 35,
                          21, 29, 15, 25, 33,
                          18, 27, 14, 30, 22,
                          34, 17, 26, 19, 28,
                        ];

                        return Container(
                          width: 3,
                          height: heights[index].toDouble(),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              index < 9 ? 1 : 0.6,
                            ),
                            borderRadius:
                            BorderRadius.circular(5),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 5),

                    SliderTheme(
                      data: SliderThemeData(
                        trackHeight: 2,
                        thumbShape:
                        const RoundSliderThumbShape(
                          enabledThumbRadius: 5,
                        ),
                        overlayShape:
                        const RoundSliderOverlayShape(
                          overlayRadius: 10,
                        ),
                      ),
                      child: Slider(
                        min: 0,
                        max: totalMilliseconds > 0
                            ? totalMilliseconds.toDouble()
                            : 1,
                        value: currentMilliseconds.toDouble(),
                        activeColor: const Color(0xFFC3F4D5),
                        inactiveColor: Colors.white30,
                        onChanged: totalMilliseconds > 0
                            ? (value) {
                          setState(() {
                            audioPosition = Duration(
                              milliseconds: value.round(),
                            );
                          });
                        }
                            : null,
                        onChangeEnd: totalMilliseconds > 0
                            ? (value) {
                          audioPlayer.seek(
                            Duration(
                              milliseconds: value.round(),
                            ),
                          );
                        }
                            : null,
                      ),
                    ),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _formatDuration(audioPosition),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                          ),
                        ),
                        Text(
                          _formatDuration(audioDuration),
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            children: [
              const Icon(
                Icons.music_note,
                size: 11,
                color: Colors.white54,
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  audioError ??
                      (isAudioReady
                          ? 'Contoh audio MP3 hemat kuota'
                          : 'Memuat audio...'),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                  ),
                ),
              ),
              Icon(
                Icons.circle,
                size: 5,
                color: isAudioReady
                    ? const Color(0xFFB4E9CC)
                    : Colors.orangeAccent,
              ),
              const SizedBox(width: 5),
              Text(
                isAudioReady ? 'Siap diputar' : 'Memuat',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // QUICK INFORMATION

  Widget _buildQuickInfo() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Row(
        children: [
          Expanded(
            child: _InfoItem(
              icon: Icons.library_music_outlined,
              title: 'Kategori',
              value: 'Petik',
              subtitle: 'Kordofon',
            ),
          ),
          Expanded(
            child: _InfoItem(
              icon: Icons.account_tree_outlined,
              title: 'Bahan Pokok',
              value: 'Daun Lontar',
              subtitle: '& Bambu',
            ),
          ),
          Expanded(
            child: _InfoItem(
              icon: Icons.location_city_outlined,
              title: 'Asal Daerah',
              value: 'NTT',
              subtitle: 'Pulau Rote',
            ),
          ),
        ],
      ),
    );
  }

  // DESCRIPTION AND HISTORY

  Widget _buildDescription() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Deskripsi & Sejarah',
            Icons.menu_book_rounded,
          ),
          const SizedBox(height: 11),
          const Text(
            'Sasando (berakar dari kata bahasa Rote '
                '“Sasandu” yang berarti bergetar atau berbunyi) '
                'adalah instrumen musik petik istimewa asli '
                'Pulau Rote, Nusa Tenggara Timur. Instrumen ini '
                'memiliki resonansi nada yang bersumber dari '
                'anyaman daun pohon lontar (Haik) yang dibentuk '
                'melingkar melengkung seperti kipas alami.',
            style: TextStyle(
              color: textGrey,
              fontSize: 11,
              height: 1.65,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: lightPurple,
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.menu_book_rounded,
                      color: primaryGreen,
                      size: 14,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Legenda Sangguna',
                      style: TextStyle(
                        color: primaryGreen,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6),
                Text(
                  'Alkisah pemuda bernama Sangguna terdampar '
                      'di Pulau Ndana dan bermimpi memetik jaring '
                      'laba-laba yang berdenting merdu. Terinspirasi '
                      'dari melodi tersebut, ia merakit tabung '
                      'bambu berlapis senar dalam kurungan daun '
                      'lontar untuk mempersembahkan mahakarya musik '
                      'kepada putri raja.',
                  style: TextStyle(
                    color: textGrey,
                    fontSize: 10,
                    height: 1.65,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          const Text(
            'Secara kultural, Sasando bukan sekadar '
                'instrumen penghibur, melainkan juga bagian '
                'dari pertunjukan musik dan perayaan adat '
                'masyarakat Rote, serta sarana penyampaian '
                'nilai dan tradisi lokal.',
            style: TextStyle(
              color: textGrey,
              fontSize: 11,
              height: 1.65,
            ),
          ),
        ],
      ),
    );
  }

  // MATERIALS AND CONSTRUCTION

  Widget _buildMaterials() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Bahan & Konstruksi',
          Icons.architecture_rounded,
        ),
        const SizedBox(height: 11),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 9,
          mainAxisSpacing: 9,
          childAspectRatio: 1.85,
          children: const [
            _MaterialCard(
              icon: Icons.forest_outlined,
              title: 'Tabung Bambu',
              description:
              'Bambu gelondong pilihan sebagai poros rentangan senar.',
            ),
            _MaterialCard(
              icon: Icons.eco_outlined,
              title: 'Daun Lontar',
              description:
              'Wadah mangkuk Haik sebagai resonator akustik organik.',
            ),
            _MaterialCard(
              icon: Icons.linear_scale_rounded,
              title: 'Senar Baja / Kuningan',
              description:
              'Dawai petik bernada dengan berbagai ketegangan senar.',
            ),
            _MaterialCard(
              icon: Icons.tune_rounded,
              title: 'Sendil / Baji Kayu',
              description:
              'Pasak kayu pengatur nada di sepanjang tabung silinder.',
            ),
          ],
        ),
      ],
    );
  }

  // SOUND CHARACTERISTICS

  Widget _buildSoundCharacteristics() {
    return _coloredCard(
      background: const Color(0xFFEFF1FC),
      icon: Icons.music_note_rounded,
      title: 'Karakteristik & Keunikan Suara',
      child: const Text(
        'Memiliki resonansi lembut yang berdesir '
            'menyerupai perpaduan harpa klasik dan sitar. '
            'Daun lontar menghasilkan gema hangat alami '
            'tanpa membutuhkan ruang gaung mekanik. '
            'Sasando dapat dilipat ketika dibawa bepergian, '
            'mencerminkan kearifan desain ergonomis '
            'masyarakat Rote lampau.',
        style: TextStyle(
          color: textGrey,
          fontSize: 11,
          height: 1.7,
        ),
      ),
    );
  }

  // HOW TO PLAY

  Widget _buildHowToPlay() {
    return _coloredCard(
      background: const Color(0xFFF1F1EF),
      icon: Icons.back_hand_outlined,
      title: 'Cara Memainkan',
      child: const Text(
        'Dipetik menggunakan jemari kedua belah '
            'tangan secara simultan. Jemari tangan kiri '
            'umumnya memainkan nada bass dan harmonisasi '
            'akor dasar, sementara tangan kanan lincah '
            'memainkan melodi utama yang melodius.',
        style: TextStyle(
          color: textGrey,
          fontSize: 11,
          height: 1.7,
        ),
      ),
    );
  }

  // CULTURAL FUNCTION

  Widget _buildCulturalFunction() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Fungsi dalam Adat Budaya',
            Icons.account_balance_outlined,
          ),
          const SizedBox(height: 12),
          const _BulletItem(
            text:
            'Pengiring tari tradisional pergaulan masyarakat Rote (Tarian Kebalai).',
          ),
          const _BulletItem(
            text:
            'Pengisi suasana sakral pesta pernikahan adat dan penyambutan tamu.',
          ),
          const _BulletItem(
            text:
            'Pelantun syair petuah bijak para tetua saat perayaan syukur pascapanen lontar.',
          ),
        ],
      ),
    );
  }

  // CRAFTSMAN GALLERY

  Widget _buildCraftGallery() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(13),
      child: Stack(
        children: [
          SizedBox(
            height: 180,
            width: double.infinity,
            child: Image.network(
              'https://images.unsplash.com/photo-1518005020951-eccb494ad742',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFD5C6A7),
                  child: const Icon(
                    Icons.handyman_outlined,
                    color: Colors.white,
                    size: 60,
                  ),
                );
              },
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.75),
                  ],
                ),
              ),
            ),
          ),
          const Positioned(
            left: 13,
            right: 13,
            bottom: 12,
            child: Text(
              'Proses pembuatan dan pelestarian '
                  'alat musik tradisional Sasando '
                  'oleh perajin di Pulau Rote.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontStyle: FontStyle.italic,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // PERSONAL NOTES

  Widget _buildNotes() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _sectionTitle(
                  'Catatan Saya',
                  Icons.edit_note_rounded,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: lightPurple,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${notes.length} Catatan Tersimpan',
                  style: const TextStyle(
                    color: textGrey,
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TextField(
            controller: noteController,
            maxLines: 3,
            style: const TextStyle(
              fontSize: 11,
              color: textDark,
            ),
            decoration: InputDecoration(
              hintText:
              'Tulis catatan tentang alat musik ini... (misal: teknik petikan, referensi materi tugas, perbandingan tangga nada)',
              hintStyle: const TextStyle(
                color: textGrey,
                fontSize: 11,
                height: 1.5,
              ),
              filled: true,
              fillColor: lightPurple,
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: _saveNote,
              icon: Icon(
                editingIndex == null
                    ? Icons.bookmark_add_outlined
                    : Icons.save_outlined,
                size: 15,
              ),
              label: Text(
                editingIndex == null
                    ? 'Simpan Catatan'
                    : 'Perbarui Catatan',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: darkGreen,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...notes.asMap().entries.map((entry) {
            final index = entry.key;
            final note = entry.value;

            return Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: lightPurple,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.access_time_rounded,
                        size: 11,
                        color: textGrey,
                      ),
                      const SizedBox(width: 5),
                      const Expanded(
                        child: Text(
                          '24 Okt 2024 • Tugas Etnomusikologi',
                          style: TextStyle(
                            color: textGrey,
                            fontSize: 9,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            editingIndex = index;
                            noteController.text = note;
                          });
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.edit_outlined,
                          size: 15,
                          color: textGrey,
                        ),
                      ),
                      const SizedBox(width: 9),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            notes.removeAt(index);
                            if (editingIndex == index) {
                              editingIndex = null;
                              noteController.clear();
                            } else if (editingIndex != null &&
                                editingIndex! > index) {
                              editingIndex = editingIndex! - 1;
                            }
                          });
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.delete_outline_rounded,
                          size: 16,
                          color: Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Text(
                    note,
                    style: const TextStyle(
                      color: textGrey,
                      fontSize: 11,
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // SAVE NOTE

  void _saveNote() {
    final value = noteController.text.trim();

    if (value.isEmpty) return;

    setState(() {
      if (editingIndex != null) {
        notes[editingIndex!] = value;
        editingIndex = null;
      } else {
        notes.add(value);
      }

      noteController.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Catatan berhasil disimpan'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  // REUSABLE WIDGETS

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: primaryGreen,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: textDark,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  Widget _whiteCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: child,
    );
  }

  Widget _coloredCard({
    required Color background,
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: primaryGreen,
                size: 17,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

// QUICK INFORMATION ITEM

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(
          icon,
          color: const Color(0xFF597B75),
          size: 19,
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 9,
            color: textGrey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: textDark,
          ),
        ),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 9,
            color: textGrey,
          ),
        ),
      ],
    );
  }
}

// MATERIAL CARD

class _MaterialCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _MaterialCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: primaryGreen,
                size: 15,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(
                fontSize: 9,
                color: textGrey,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// BULLET ITEM

class _BulletItem extends StatelessWidget {
  final String text;

  const _BulletItem({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.circle,
            color: primaryGreen,
            size: 6,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: textGrey,
                fontSize: 10,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
