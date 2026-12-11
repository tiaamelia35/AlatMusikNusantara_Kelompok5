
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/instrument_model.dart';
import '../theme/nada_theme.dart';

class DetailScreen extends StatefulWidget {
  final InstrumentModel? instrument;
  final VoidCallback? onFavoriteChanged;

  const DetailScreen({
    super.key,
    this.instrument,
    this.onFavoriteChanged,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AudioPlayer _audioPlayer;
  late final InstrumentModel _item;

  final TextEditingController _noteController =
  TextEditingController();

  bool _isPlaying = false;
  bool _isAudioReady = false;
  bool _isAudioLoading = true;
  bool _isCompleted = false;

  int? _editingIndex;

  Duration _audioDuration = Duration.zero;
  Duration _audioPosition = Duration.zero;

  String? _audioError;

  @override
  void initState() {
    super.initState();

    _item = widget.instrument ??
        DummyData.instruments.firstWhere(
              (item) => item.name == 'Sasando',
          orElse: () => DummyData.instruments.first,
        );

    _audioPlayer = AudioPlayer();

    _initAudioListeners();
    _prepareAudio();
  }

  // Mendengarkan perubahan audio.
  void _initAudioListeners() {
    _audioPlayer.onDurationChanged.listen((duration) {
      if (!mounted) return;

      setState(() {
        _audioDuration = duration;
      });
    });

    _audioPlayer.onPositionChanged.listen((position) {
      if (!mounted) return;

      setState(() {
        _audioPosition = position;
      });
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        _isPlaying = state == PlayerState.playing;
      });
    });

    _audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;

      setState(() {
        _isPlaying = false;
        _isCompleted = true;
        _audioPosition = Duration.zero;
      });
    });
  }

  // Menyiapkan sumber audio sesuai data alat musik.
  Future<void> _prepareAudio() async {
    if (_item.audioUrl.isEmpty) {
      if (!mounted) return;

      setState(() {
        _isAudioLoading = false;
        _isAudioReady = false;
        _audioError = null;
      });

      return;
    }

    if (mounted) {
      setState(() {
        _isAudioLoading = true;
        _audioError = null;
        _isAudioReady = false;
      });
    }

    try {
      final String url = _item.audioUrl;

      if (url.startsWith('http://') ||
          url.startsWith('https://')) {
        await _audioPlayer.setSource(UrlSource(url));
      } else {
        final String path = url.startsWith('assets/')
            ? url.replaceFirst('assets/', '')
            : url;

        await _audioPlayer.setSource(AssetSource(path));
      }

      if (!mounted) return;

      setState(() {
        _isAudioReady = true;
        _isAudioLoading = false;
        _audioError = null;
      });
    } catch (e) {
      debugPrint('Gagal memuat audio ${_item.name}: $e');

      if (!mounted) return;

      setState(() {
        _isAudioReady = false;
        _isAudioLoading = false;
        _audioError = 'Audio tidak dapat dimuat.';
      });
    }
  }

  // Play, pause, dan replay.
  Future<void> _toggleAudio() async {
    if (!_isAudioReady) {
      if (!_isAudioLoading && _audioError != null) {
        await _prepareAudio();
      }
      return;
    }

    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        if (_isCompleted ||
            (_audioDuration > Duration.zero &&
                _audioPosition >= _audioDuration)) {
          await _audioPlayer.seek(Duration.zero);

          if (mounted) {
            setState(() {
              _audioPosition = Duration.zero;
              _isCompleted = false;
            });
          }
        }

        await _audioPlayer.resume();
      }
    } catch (e) {
      debugPrint('Kesalahan pemutaran audio: $e');

      if (!mounted) return;

      setState(() {
        _audioError = 'Audio tidak dapat diputar.';
        _isAudioReady = false;
      });
    }
  }

  // Mengatur posisi audio.
  Future<void> _seekAudio(double value) async {
    try {
      await _audioPlayer.seek(
        Duration(milliseconds: value.round()),
      );

      if (!mounted) return;

      setState(() {
        _audioPosition = Duration(
          milliseconds: value.round(),
        );
        _isCompleted = false;
      });
    } catch (e) {
      debugPrint('Gagal mengatur posisi audio: $e');
    }
  }

  // Menampilkan notifikasi sederhana.
  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: NadaColors.primaryDeep,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  // Mengubah status favorit.
  void _toggleFavorite() {
    setState(() {
      _item.isFavorite = !_item.isFavorite;
    });

    widget.onFavoriteChanged?.call();

    _showMessage(
      _item.isFavorite
          ? '${_item.name} ditambahkan ke Favorit'
          : '${_item.name} dihapus dari Favorit',
    );
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes
        .toString()
        .padLeft(2, '0');

    final seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');

    return '$minutes:$seconds';
  }

  String _getOrganologyName(String category) {
    final value = category.toLowerCase();

    if (value.contains('idiofon')) return 'Idiofon';
    if (value.contains('membranofon')) return 'Membranofon';
    if (value.contains('kordofon')) return 'Kordofon';
    if (value.contains('aerofon')) return 'Aerofon';

    return category;
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NadaColors.canvas,
      appBar: AppBar(
        backgroundColor: NadaColors.canvas,
        surfaceTintColor: NadaColors.canvas,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.maybePop(context),
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: NadaColors.textPrimary,
          ),
        ),
        title: Text(
          _item.name,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          NadaSpacing.pageMargin,
          6,
          NadaSpacing.pageMargin,
          32,
        ),
        children: [
          _buildHero(),

          const SizedBox(height: 18),

          _buildAudioPlayer(),

          const SizedBox(height: 18),

          _buildQuickInfo(),

          const SizedBox(height: 24),

          _buildDescription(),

          if (_item.materials.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildMaterials(),
          ],

          if (_item.soundCharacteristics.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildSoundCharacteristics(),
          ],

          if (_item.howToPlay.isNotEmpty) ...[
            const SizedBox(height: 18),
            _buildHowToPlay(),
          ],

          if (_item.culturalFunctions.isNotEmpty) ...[
            const SizedBox(height: 18),
            _buildCulturalFunction(),
          ],

          if (_item.craftCaption.isNotEmpty) ...[
            const SizedBox(height: 18),
            _buildCraftInfo(),
          ],

          const SizedBox(height: 24),

          _buildNotes(),
        ],
      ),
    );
  }

  // HERO SECTION
  Widget _buildHero() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(NadaRadius.card),
          child: Stack(
            children: [
              SizedBox(
                width: double.infinity,
                height: 250,
                child: Image.asset(
                  _item.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: NadaColors.surfaceTranslucent,
                      child: const Center(
                        child: Icon(
                          Icons.music_note_rounded,
                          color: NadaColors.tertiaryGold,
                          size: 75,
                        ),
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
                        Colors.black.withValues(alpha: 0.12),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.78),
                      ],
                    ),
                  ),
                ),
              ),

              Positioned(
                top: 14,
                left: 14,
                right: 14,
                child: Row(
                  children: [
                    Flexible(
                      child: _heroTag(
                        Icons.location_on_outlined,
                        _item.province,
                      ),
                    ),
                    const Spacer(),
                    Material(
                      color: Colors.white,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _toggleFavorite,
                        child: Padding(
                          padding: const EdgeInsets.all(9),
                          child: Icon(
                            _item.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: _item.isFavorite
                                ? NadaColors.error
                                : NadaColors.textMuted,
                            size: 19,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                left: 16,
                right: 16,
                bottom: 17,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: NadaColors.tertiaryGold,
                        borderRadius: BorderRadius.circular(
                          NadaRadius.pill,
                        ),
                      ),
                      child: Text(
                        _getOrganologyName(_item.category),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    const SizedBox(height: 9),

                    Text(
                      _item.name,
                      style: const TextStyle(
                        fontSize: 27,
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      _item.subtitleTagline,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.white70,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _heroTag(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(NadaRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 13,
            color: NadaColors.primary,
          ),
          const SizedBox(width: 5),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: NadaColors.textPrimary,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // AUDIO PLAYER
  Widget _buildAudioPlayer() {
    final totalMilliseconds = _audioDuration.inMilliseconds;

    final currentMilliseconds = totalMilliseconds > 0
        ? _audioPosition.inMilliseconds
        .clamp(0, totalMilliseconds)
        .toDouble()
        : 0.0;

    final progress = totalMilliseconds > 0
        ? currentMilliseconds / totalMilliseconds
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            NadaColors.primaryPressed,
            NadaColors.primaryDeep,
          ],
        ),
        borderRadius: BorderRadius.circular(NadaRadius.card),
        boxShadow: [
          BoxShadow(
            color: NadaColors.primaryDeep.withValues(alpha: 0.14),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 39,
                height: 39,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.music_note_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),

              const SizedBox(width: 11),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _item.audioTitle.isNotEmpty
                          ? _item.audioTitle
                          : 'Dengarkan Suaranya',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      _item.audioSubtitle.isNotEmpty
                          ? _item.audioSubtitle
                          : _item.province,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              Icon(
                Icons.graphic_eq_rounded,
                color: Colors.white.withValues(alpha: 0.8),
                size: 23,
              ),
            ],
          ),

          const SizedBox(height: 19),

          if (_item.audioUrl.isEmpty)
            _buildNoAudioState()
          else if (_isAudioLoading)
            _buildLoadingAudio()
          else if (!_isAudioReady)
              _buildAudioError()
            else
              _buildAudioControls(progress, currentMilliseconds),

        ],
      ),
    );
  }

  Widget _buildNoAudioState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        'Audio belum tersedia untuk alat musik ini.',
        style: TextStyle(
          color: Colors.white70,
          fontSize: 12,
        ),
      ),
    );
  }

  Widget _buildLoadingAudio() {
    return const Row(
      children: [
        SizedBox(
          width: 17,
          height: 17,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        ),
        SizedBox(width: 10),
        Text(
          'Menyiapkan audio...',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 11,
          ),
        ),
      ],
    );
  }

  Widget _buildAudioError() {
    return Row(
      children: [
        Expanded(
          child: Text(
            _audioError ?? 'Audio tidak dapat dimuat.',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _prepareAudio,
          icon: const Icon(Icons.refresh_rounded, size: 15),
          label: const Text('Coba Lagi'),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildAudioControls(
      double progress,
      double currentMilliseconds,
      ) {
    return Column(
      children: [
        Row(
          children: [
            InkWell(
              onTap: _toggleAudio,
              borderRadius: BorderRadius.circular(50),
              child: Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: Color(0xFFE5EFE5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isPlaying
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded,
                  color: NadaColors.primaryDeep,
                  size: 29,
                ),
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 5,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        NadaColors.tertiaryGold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 9),

                  SliderTheme(
                    data: const SliderThemeData(
                      trackHeight: 2,
                      thumbShape: RoundSliderThumbShape(
                        enabledThumbRadius: 5,
                      ),
                      overlayShape: RoundSliderOverlayShape(
                        overlayRadius: 10,
                      ),
                    ),
                    child: Slider(
                      min: 0,
                      max: _audioDuration.inMilliseconds > 0
                          ? _audioDuration.inMilliseconds.toDouble()
                          : 1,
                      value: currentMilliseconds,
                      activeColor: NadaColors.tertiaryGold,
                      inactiveColor: Colors.white30,
                      onChanged: _audioDuration.inMilliseconds > 0
                          ? (value) {
                        setState(() {
                          _audioPosition = Duration(
                            milliseconds: value.round(),
                          );
                        });
                      }
                          : null,
                      onChangeEnd: _audioDuration.inMilliseconds > 0
                          ? _seekAudio
                          : null,
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatDuration(_audioPosition),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                      Text(
                        _audioDuration > Duration.zero
                            ? _formatDuration(_audioDuration)
                            : _item.duration,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  // INFORMASI SINGKAT
  Widget _buildQuickInfo() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
        boxShadow: NadaShadows.warmAmbient,
      ),
      child: Row(
        children: [
          Expanded(
            child: _InfoItem(
              icon: Icons.category_outlined,
              title: 'Kategori',
              value: _getOrganologyName(_item.category),
            ),
          ),

          Container(
            height: 40,
            width: 1,
            color: NadaColors.surfaceOutline,
          ),

          Expanded(
            child: _InfoItem(
              icon: Icons.back_hand_outlined,
              title: 'Cara Main',
              value: _item.organologyType,
            ),
          ),

          Container(
            height: 40,
            width: 1,
            color: NadaColors.surfaceOutline,
          ),

          Expanded(
            child: _InfoItem(
              icon: Icons.location_on_outlined,
              title: 'Asal Daerah',
              value: _item.shortRegion,
            ),
          ),
        ],
      ),
    );
  }

  // DESKRIPSI DAN SEJARAH
  Widget _buildDescription() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Deskripsi & Sejarah',
            Icons.menu_book_rounded,
          ),

          const SizedBox(height: 13),

          Text(
            _item.historyDescription.isNotEmpty
                ? _item.historyDescription
                : _item.description,
            style: const TextStyle(
              color: NadaColors.textBody,
              fontSize: 12,
              height: 1.8,
            ),
            textAlign: TextAlign.justify,
          ),

          if (_item.legendStory.isNotEmpty) ...[
            const SizedBox(height: 17),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: NadaColors.surfaceTranslucent,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: NadaColors.surfaceOutline,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.auto_stories_rounded,
                        color: NadaColors.woodBrown,
                        size: 17,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          _item.legendTitle,
                          style: const TextStyle(
                            color: NadaColors.primaryDeep,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 9),

                  Text(
                    _item.legendStory,
                    style: const TextStyle(
                      color: NadaColors.textBody,
                      fontSize: 11,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
          ],

          if (_item.culturalNote.isNotEmpty) ...[
            const SizedBox(height: 14),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.lightbulb_outline_rounded,
                  color: NadaColors.woodBrown,
                  size: 17,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _item.culturalNote,
                    style: const TextStyle(
                      color: NadaColors.textBody,
                      fontSize: 11,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // BAHAN DAN KONSTRUKSI
  Widget _buildMaterials() {
    const icons = [
      Icons.forest_outlined,
      Icons.eco_outlined,
      Icons.linear_scale_rounded,
      Icons.handyman_outlined,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Bahan & Konstruksi',
          Icons.architecture_rounded,
        ),

        const SizedBox(height: 13),

        GridView.builder(
          itemCount: _item.materials.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            mainAxisExtent: 112,
          ),
          itemBuilder: (context, index) {
            final material = _item.materials[index];

            return _MaterialCard(
              icon: icons[index % icons.length],
              title: material.title,
              description: material.description,
            );
          },
        ),
      ],
    );
  }

  // KARAKTERISTIK SUARA
  Widget _buildSoundCharacteristics() {
    return _coloredCard(
      background: NadaColors.surfaceTranslucent,
      icon: Icons.graphic_eq_rounded,
      title: 'Karakteristik Suara',
      child: Text(
        _item.soundCharacteristics,
        style: const TextStyle(
          color: NadaColors.textBody,
          fontSize: 12,
          height: 1.75,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  // CARA MEMAINKAN
  Widget _buildHowToPlay() {
    return _coloredCard(
      background: NadaColors.primarySoft,
      icon: Icons.back_hand_outlined,
      title: 'Cara Memainkan',
      child: Text(
        _item.howToPlay,
        style: const TextStyle(
          color: NadaColors.textBody,
          fontSize: 12,
          height: 1.75,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  // FUNGSI BUDAYA
  Widget _buildCulturalFunction() {
    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Fungsi dalam Adat Budaya',
            Icons.account_balance_outlined,
          ),

          const SizedBox(height: 15),

          ..._item.culturalFunctions.map(
                (function) => _BulletItem(text: function),
          ),
        ],
      ),
    );
  }

  // INFORMASI PEMBUATAN
  // Menggunakan caption yang sudah tersedia tanpa mengulang foto hero.
  Widget _buildCraftInfo() {
    return _coloredCard(
      background: NadaColors.surfaceTranslucent,
      icon: Icons.handyman_outlined,
      title: 'Pembuatan & Pelestarian',
      child: Text(
        _item.craftCaption,
        style: const TextStyle(
          color: NadaColors.textBody,
          fontSize: 12,
          height: 1.7,
        ),
        textAlign: TextAlign.justify,
      ),
    );
  }

  // CATATAN PRIBADI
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
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: NadaColors.primarySoft,
                  borderRadius: BorderRadius.circular(NadaRadius.pill),
                ),
                child: Text(
                  '${_item.notes.length} catatan',
                  style: const TextStyle(
                    color: NadaColors.primaryDeep,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          TextField(
            controller: _noteController,
            maxLines: 3,
            textCapitalization: TextCapitalization.sentences,
            style: const TextStyle(
              fontSize: 12,
              color: NadaColors.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: 'Tulis catatan tentang ${_item.name}...',
              hintStyle: const TextStyle(
                color: NadaColors.textMuted,
                fontSize: 11,
              ),
              filled: true,
              fillColor: NadaColors.surfaceTranslucent,
              contentPadding: const EdgeInsets.all(13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: NadaColors.surfaceOutline,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: NadaColors.surfaceOutline,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: NadaColors.primary,
                  width: 1.4,
                ),
              ),
            ),
          ),

          const SizedBox(height: 11),

          Row(
            children: [
              if (_editingIndex != null) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: _cancelEditing,
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 9),
              ],

              Expanded(
                child: FilledButton.icon(
                  onPressed: _saveNote,
                  icon: Icon(
                    _editingIndex == null
                        ? Icons.add_rounded
                        : Icons.save_outlined,
                    size: 17,
                  ),
                  label: Text(
                    _editingIndex == null
                        ? 'Tambah Catatan'
                        : 'Simpan Perubahan',
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: NadaColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),

          if (_item.notes.isNotEmpty) ...[
            const SizedBox(height: 15),
            const Divider(color: NadaColors.surfaceOutline),
            const SizedBox(height: 7),

            ..._item.notes.asMap().entries.map((entry) {
              return _buildNoteItem(entry.key, entry.value);
            }),
          ],
        ],
      ),
    );
  }

  Widget _buildNoteItem(int index, String note) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: NadaColors.surfaceTranslucent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.notes_rounded,
                size: 15,
                color: NadaColors.woodBrown,
              ),

              const SizedBox(width: 6),

              const Expanded(
                child: Text(
                  'Catatan',
                  style: TextStyle(
                    color: NadaColors.woodBrown,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              IconButton(
                tooltip: 'Edit catatan',
                onPressed: () {
                  setState(() {
                    _editingIndex = index;
                    _noteController.text = note;
                  });
                },
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 30,
                  minHeight: 30,
                ),
                icon: const Icon(
                  Icons.edit_outlined,
                  size: 16,
                  color: NadaColors.primary,
                ),
              ),

              IconButton(
                tooltip: 'Hapus catatan',
                onPressed: () => _deleteNote(index),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 30,
                  minHeight: 30,
                ),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 17,
                  color: NadaColors.error,
                ),
              ),
            ],
          ),

          const SizedBox(height: 5),

          Text(
            note,
            style: const TextStyle(
              color: NadaColors.textBody,
              fontSize: 11,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  void _saveNote() {
    final value = _noteController.text.trim();

    if (value.isEmpty) {
      _showMessage('Catatan tidak boleh kosong.');
      return;
    }

    setState(() {
      if (_editingIndex != null) {
        _item.notes[_editingIndex!] = value;
        _editingIndex = null;
      } else {
        _item.notes.add(value);
      }

      _noteController.clear();
    });

    _showMessage('Catatan berhasil disimpan.');
  }

  void _cancelEditing() {
    setState(() {
      _editingIndex = null;
      _noteController.clear();
    });
  }

  void _deleteNote(int index) {
    setState(() {
      _item.notes.removeAt(index);

      if (_editingIndex == index) {
        _editingIndex = null;
        _noteController.clear();
      } else if (_editingIndex != null &&
          _editingIndex! > index) {
        _editingIndex = _editingIndex! - 1;
      }
    });

    _showMessage('Catatan berhasil dihapus.');
  }

  // JUDUL BAGIAN
  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: NadaColors.primarySoft,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 18,
            color: NadaColors.primary,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // KARTU PUTIH
  Widget _whiteCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
        boxShadow: NadaShadows.warmAmbient,
      ),
      child: child,
    );
  }

  // KARTU BERWARNA
  Widget _coloredCard({
    required Color background,
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(
          color: NadaColors.surfaceOutline.withValues(alpha: 0.7),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(title, icon),
          const SizedBox(height: 13),
          child,
        ],
      ),
    );
  }
}

// INFORMASI SINGKAT
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        children: [
          Icon(
            icon,
            size: 20,
            color: NadaColors.woodBrown,
          ),
          const SizedBox(height: 7),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              color: NadaColors.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: NadaColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// KARTU BAHAN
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
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: NadaColors.woodBrown,
                size: 17,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: NadaColors.textPrimary,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Expanded(
            child: Text(
              description,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                color: NadaColors.textBody,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// DAFTAR FUNGSI BUDAYA
class _BulletItem extends StatelessWidget {
  final String text;

  const _BulletItem({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 7,
            height: 7,
            margin: const EdgeInsets.only(top: 6),
            decoration: const BoxDecoration(
              color: NadaColors.tertiaryGold,
              shape: BoxShape.circle,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: NadaColors.textBody,
                fontSize: 12,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
