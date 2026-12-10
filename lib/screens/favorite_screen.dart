import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/instrument_model.dart';
import '../theme/nada_theme.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  final VoidCallback? onExploreTap;
  final VoidCallback? onFavoriteChanged;

  const FavoriteScreen({
    super.key,
    this.onExploreTap,
    this.onFavoriteChanged,
  });

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  int _selectedFilterIndex = 0;

  final AudioPlayer _audioPlayer = AudioPlayer();
  InstrumentModel? _playingInstrument;
  bool _isPlaying = false;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initAudioListeners();
  }

  void _initAudioListeners() {
    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;
      setState(() {
        _isPlaying = state == PlayerState.playing;
      });
    });

    _audioPlayer.onPositionChanged.listen((pos) {
      if (!mounted) return;
      setState(() {
        _position = pos;
      });
    });

    _audioPlayer.onDurationChanged.listen((dur) {
      if (!mounted) return;
      setState(() {
        _duration = dur;
      });
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _isPlaying = false;
        _position = Duration.zero;
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  List<InstrumentModel> get _favoriteInstruments {
    final list = DummyData.instruments
        .where((item) => item.isFavorite)
        .toList();

    if (_selectedFilterIndex == 1) {
      list.sort((a, b) => b.viewCount.compareTo(a.viewCount));
    }
    return list;
  }

  Future<void> _toggleAudio(InstrumentModel item) async {
    if (item.audioUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Audio ${item.name} belum tersedia'),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    try {
      if (_playingInstrument?.id == item.id) {
        if (_isPlaying) {
          await _audioPlayer.pause();
        } else {
          await _audioPlayer.resume();
        }
      } else {
        await _audioPlayer.stop();
        setState(() {
          _playingInstrument = item;
          _position = Duration.zero;
          _duration = Duration.zero;
        });

        final path = item.audioUrl.startsWith('assets/')
            ? item.audioUrl.replaceFirst('assets/', '')
            : item.audioUrl;
        await _audioPlayer.play(AssetSource(path));
      }
    } catch (e) {
      debugPrint('Gagal memutar audio di Favorit: $e');
    }
  }

  void _removeFavorite(InstrumentModel item) {
    if (_playingInstrument?.id == item.id) {
      _audioPlayer.stop();
      _playingInstrument = null;
      _isPlaying = false;
    }

    setState(() {
      item.isFavorite = false;
    });
    widget.onFavoriteChanged?.call();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} dihapus dari favorit'),
        backgroundColor: NadaColors.primaryDeep,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'Batal',
          textColor: const Color(0xFFBCEECF),
          onPressed: () {
            setState(() {
              item.isFavorite = true;
            });
            widget.onFavoriteChanged?.call();
          },
        ),
      ),
    );
  }

  String _formatDuration(Duration d) {
    final m = d.inMinutes.remainder(60).toString();
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String _getShortProvince(String province) {
    const map = {
      'Nusa Tenggara Timur': 'NTT',
      'Jawa Barat': 'Jabar',
      'Kalimantan Timur': 'Kaltim',
      'Jawa, Bali, & Lombok': 'Jawa',
      'Sumatera Barat': 'Sumbar',
      'Sulawesi Utara': 'Sulut',
      'Papua & Maluku': 'Papua',
      'Jawa Tengah & Jawa Timur': 'Jawa',
      'Pulau Nias, Sumatera Utara': 'Nias',
      'Mandailing, Sumatera Utara': 'Sumut',
      'Bali': 'Bali',
    };
    return map[province] ?? province.split(' ').first;
  }

  String _getOrganologyLabel(String category) {
    final lower = category.toLowerCase();
    if (lower.contains('kordofon')) return 'Akustik Kordofon';
    if (lower.contains('idiofon')) return 'Harmoni Idiofon';
    if (lower.contains('membranofon')) return 'Ritme Membranofon';
    if (lower.contains('aerofon')) return 'Tiup Aerofon';
    return category;
  }

  @override
  Widget build(BuildContext context) {
    final favorites = _favoriteInstruments;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(
            horizontal: NadaSpacing.pageMargin,
            vertical: 12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Header Atas
              _buildTopHeader(context),
              const SizedBox(height: 18),

              // 2. Badge KOLEKSI KURASI & Jumlah Instrumen
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFBCEECF).withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(NadaRadius.pill),
                    ),
                    child: const Text(
                      'KOLEKSI KURASI',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: NadaColors.primaryDeep,
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.library_music_outlined,
                        size: 16,
                        color: NadaColors.textBody,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${favorites.length} Instrumen',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: NadaColors.textBody,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 3. Judul & Subjudul Halaman
              Text(
                'Favorit Saya',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: NadaColors.textPrimary,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Daftar instrumen tradisional pilihan yang Anda simpan untuk dipelajari lebih mendalam dan didengarkan setiap saat.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13.5,
                  height: 1.45,
                  color: NadaColors.textBody,
                ),
              ),
              const SizedBox(height: 18),

              // 4. Filter Chips Horizontal
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip(
                      index: 0,
                      icon: Icons.bookmark_border_rounded,
                      label: 'Semua Tersimpan (${favorites.length})',
                    ),
                    const SizedBox(width: 10),
                    _buildFilterChip(
                      index: 1,
                      icon: Icons.headphones_outlined,
                      label: 'Paling Sering Didengar',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              // 5. Daftar Kartu Favorit atau Tampilan Kosong
              if (favorites.isEmpty)
                _buildEmptyStateCard()
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: favorites.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    return _buildFavoriteInstrumentCard(
                      context,
                      favorites[index],
                    );
                  },
                ),

              const SizedBox(height: 24),

              // 6. Tombol CTA Bawah "Jelajahi Katalog Baru"
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: widget.onExploreTap,
                  icon: const Icon(Icons.explore_outlined, size: 20),
                  label: const Text(
                    'Jelajahi Katalog Baru',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: NadaColors.primaryDeep,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'Temukan lebih dari 70+ instrumen dari 38 provinsi di Nusantara',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11.5,
                    color: NadaColors.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: NadaColors.primary,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: NadaColors.primary.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.graphic_eq_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nada Nusantara',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    height: 1.1,
                    color: NadaColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Favorit',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontSize: 11,
                    color: NadaColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(color: NadaColors.surfaceOutline, width: 1),
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: NadaColors.textPrimary,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: NadaColors.tertiaryGold, width: 2),
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=200&q=80',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterChip({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final bool isSelected = _selectedFilterIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFilterIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? NadaColors.primaryDeep : Colors.white,
          borderRadius: BorderRadius.circular(NadaRadius.pill),
          border: Border.all(
            color: isSelected
                ? NadaColors.primaryDeep
                : NadaColors.surfaceOutline,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected ? Colors.white : NadaColors.primaryDeep,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : NadaColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoriteInstrumentCard(
      BuildContext context,
      InstrumentModel item,
      ) {
    final bool isThisPlaying =
        _playingInstrument?.id == item.id && _isPlaying;
    final double progressRatio =
    (_playingInstrument?.id == item.id && _duration.inMilliseconds > 0)
        ? (_position.inMilliseconds / _duration.inMilliseconds)
        .clamp(0.0, 1.0)
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(color: NadaColors.surfaceOutline),
        boxShadow: NadaShadows.warmAmbient,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Thumbnail Foto Instrumen + Badge Wilayah Pojok Kanan Bawah
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: SizedBox(
                      width: 88,
                      height: 88,
                      child: Image.asset(
                        item.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: NadaColors.surfaceTranslucent,
                          child: const Icon(
                            Icons.music_note_rounded,
                            color: NadaColors.tertiaryGold,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: NadaColors.primaryDeep,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _getShortProvince(item.province),
                        style: const TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),

              // Detail Teks & Tombol Hati
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontSize: 16.5,
                                    fontWeight: FontWeight.w700,
                                    color: NadaColors.textPrimary,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFDCBD),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  item.organologyType,
                                  style: const TextStyle(
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF54330C),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Tombol Hati untuk Menghapus dari Favorit
                        InkWell(
                          onTap: () => _removeFavorite(item),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFDAD6)
                                  .withValues(alpha: 0.55),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite_rounded,
                              size: 18,
                              color: NadaColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      item.province,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: NadaColors.textBody,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${item.organologyType} • ${item.description}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: NadaColors.textMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _getOrganologyLabel(item.category),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: NadaColors.textMuted,
                          ),
                        ),
                        GestureDetector(
                          onTap: () async {
                            if (_isPlaying) {
                              await _audioPlayer.pause();
                            }
                            if (!context.mounted) return;
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailScreen(
                                  instrument: item,
                                  onFavoriteChanged: () {
                                    setState(() {});
                                    widget.onFavoriteChanged?.call();
                                  },
                                ),
                              ),
                            );
                            if (mounted) {
                              setState(() {});
                            }
                          },
                          child: const Row(
                            children: [
                              Text(
                                'Buka Detail',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: NadaColors.primaryDeep,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: NadaColors.primaryDeep,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Audio Player Pill Bar dengan Waveform Visualizer
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF4FF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _toggleAudio(item),
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: NadaColors.primaryDeep,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isThisPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      size: 19,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Row(
                    children: List.generate(18, (barIndex) {
                      final heights = [
                        8.0, 14.0, 10.0, 18.0, 12.0, 20.0, 14.0, 9.0, 16.0,
                        12.0, 8.0, 15.0, 11.0, 7.0, 13.0, 9.0, 6.0, 10.0,
                      ];
                      final activeLimit = (progressRatio * 18).round();
                      final isBarActive =
                          _playingInstrument?.id == item.id &&
                              barIndex <= activeLimit &&
                              progressRatio > 0;

                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 1.5),
                        width: 2.5,
                        height: heights[barIndex],
                        decoration: BoxDecoration(
                          color: isBarActive
                              ? NadaColors.primaryDeep
                              : const Color(0xFFA1D1B4),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      );
                    }),
                  ),
                ),
                Text(
                  _playingInstrument?.id == item.id && _position.inSeconds > 0
                      ? _formatDuration(_position)
                      : item.duration,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: NadaColors.textBody,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.volume_up_outlined,
                  size: 16,
                  color: NadaColors.textBody,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStateCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF4FF),
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(color: const Color(0xFFD5E3FD)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFFD5E3FD),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.graphic_eq_rounded,
              size: 28,
              color: NadaColors.primaryDeep,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'KOMPONEN KONDISI KOSONG',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: NadaColors.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tampilan Saat Kosong',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: NadaColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '“Belum ada alat musik favorit. Jelajahi katalog dan tekan ikon hati untuk menyimpan instrumen kesukaan Anda.”',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: NadaColors.textBody,
            ),
          ),
        ],
      ),
    );
  }
}