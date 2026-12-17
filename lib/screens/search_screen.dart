import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../data/favorite_manager.dart';
import '../models/instrument_model.dart';
import '../models/user_profile.dart';
import '../theme/nada_theme.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final VoidCallback? onProfileTap;

  const SearchScreen({
    super.key,
    this.onProfileTap,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
  TextEditingController();

  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedRegion;

  final List<String> _regions = const [
    'Jawa',
    'Nusa Tenggara',
    'Sulawesi',
    'Papua',
    'Maluku',
    'Sumatera',
    'Kalimantan',
    'Bali',
  ];

  bool get _hasActiveFilter =>
      _selectedCategory != null ||
          _selectedRegion != null ||
          _searchQuery.isNotEmpty;

  List<InstrumentModel> get _filteredInstruments {
    final query = _searchQuery.trim().toLowerCase();

    return DummyData.instruments.where((item) {
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.province.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query) ||
          item.category.toLowerCase().contains(query);

      // Filter menggunakan kategori organologi.
      final matchesCategory = _selectedCategory == null ||
          item.category.toLowerCase().contains(
            _selectedCategory!.toLowerCase(),
          );

      final matchesRegion = _selectedRegion == null ||
          _matchesRegion(item.province, _selectedRegion!);

      return matchesQuery && matchesCategory && matchesRegion;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Pemeriksaan daerah asal.
  bool _matchesRegion(String province, String region) {
    final value = province.toLowerCase();

    switch (region) {
      case 'Jawa':
        return value.contains('jawa');
      case 'Nusa Tenggara':
        return value.contains('nusa tenggara') ||
            value.contains('lombok');
      case 'Sulawesi':
        return value.contains('sulawesi');
      case 'Papua':
        return value.contains('papua');
      case 'Maluku':
        return value.contains('maluku');
      case 'Sumatera':
        return value.contains('sumatera') ||
            value.contains('nias') ||
            value.contains('mandailing');
      case 'Kalimantan':
        return value.contains('kalimantan');
      case 'Bali':
        return value.contains('bali');
      default:
        return false;
    }
  }

  // Menghitung jumlah alat musik berdasarkan kategori.
  int _categoryCount(String category) {
    return DummyData.instruments.where((item) {
      return item.category.toLowerCase().contains(
        category.toLowerCase(),
      );
    }).length;
  }

  // Ikon kategori.
  IconData _categoryIcon(String iconType) {
    switch (iconType) {
      case 'idiofon':
        return Icons.graphic_eq_rounded;
      case 'membranofon':
        return Icons.album_rounded;
      case 'kordofon':
        return Icons.music_note_rounded;
      case 'aerofon':
        return Icons.air_rounded;
      default:
        return Icons.library_music_rounded;
    }
  }

  // Memilih kategori.
  void _selectCategory(String? category) {
    setState(() {
      _selectedCategory =
      _selectedCategory == category ? null : category;
    });
  }

  // Menghapus semua pencarian dan filter.
  void _resetFilters() {
    setState(() {
      _searchController.clear();
      _searchQuery = '';
      _selectedCategory = null;
      _selectedRegion = null;
    });
  }

  // Mengatur favorit.
  void _toggleFavorite(InstrumentModel item) async {
    await FavoriteManager().toggleFavorite(item);
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          item.isFavorite
              ? '${item.name} ditambahkan ke Favorit'
              : '${item.name} dihapus dari Favorit',
        ),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Membuka detail sesuai alat musik yang dipilih.
  Future<void> _openDetail(InstrumentModel item) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => DetailScreen(
          instrument: item,
          onFavoriteChanged: () {
            if (mounted) setState(() {});
          },
        ),
      ),
    );

    if (mounted) setState(() {});
  }

  // Filter daerah melalui bottom sheet.
  void _showRegionFilter() {
    String? temporaryRegion = _selectedRegion;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: NadaColors.canvas,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(NadaRadius.sheetTop),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  20,
                  18,
                  20,
                  22,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 4,
                        decoration: BoxDecoration(
                          color: NadaColors.surfaceOutline,
                          borderRadius: BorderRadius.circular(
                            NadaRadius.pill,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    Text(
                      'Pilih Daerah',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),

                    const SizedBox(height: 5),

                    Text(
                      'Pilih daerah asal alat musik yang ingin dicari.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: NadaColors.textMuted,
                      ),
                    ),

                    const SizedBox(height: 18),

                    Wrap(
                      spacing: 9,
                      runSpacing: 9,
                      children: _regions.map((region) {
                        final selected = temporaryRegion == region;

                        return ChoiceChip(
                          label: Text(region),
                          selected: selected,
                          showCheckmark: false,
                          selectedColor: NadaColors.primary,
                          backgroundColor: Colors.white,
                          side: BorderSide(
                            color: selected
                                ? NadaColors.primary
                                : NadaColors.surfaceOutline,
                          ),
                          labelStyle: TextStyle(
                            color: selected
                                ? Colors.white
                                : NadaColors.textBody,
                            fontWeight: FontWeight.w600,
                          ),
                          onSelected: (value) {
                            setModalState(() {
                              temporaryRegion =
                              value ? region : null;
                            });
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _selectedRegion = null;
                              });
                              Navigator.pop(sheetContext);
                            },
                            child: const Text('Hapus'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {
                              setState(() {
                                _selectedRegion = temporaryRegion;
                              });
                              Navigator.pop(sheetContext);
                            },
                            style: FilledButton.styleFrom(
                              backgroundColor: NadaColors.primary,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Terapkan'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final instruments = _filteredInstruments;

    return Scaffold(
      backgroundColor: NadaColors.canvas,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            NadaSpacing.pageMargin,
            12,
            NadaSpacing.pageMargin,
            28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              const SizedBox(height: 26),

              _buildPageTitle(),

              const SizedBox(height: 18),

              _buildSearchField(),

              const SizedBox(height: 22),

              _buildCategorySection(),

              if (_selectedRegion != null) ...[
                const SizedBox(height: 12),
                _buildActiveRegion(),
              ],

              const SizedBox(height: 24),

              _buildResultHeader(instruments.length),

              const SizedBox(height: 12),

              if (instruments.isEmpty)
                _buildEmptyState()
              else
                ...instruments.map(
                      (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildInstrumentCard(item),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Header aplikasi.
  Widget _buildHeader() {
    final canPop = Navigator.canPop(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            if (canPop) ...[
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: NadaColors.textPrimary,
                ),
                tooltip: 'Kembali',
              ),
              const SizedBox(width: 4),
            ],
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
              child: const Icon(
                Icons.graphic_eq_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nada Nusantara',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Cari',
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
        GestureDetector(
          onTap: widget.onProfileTap,
          child: ValueListenableBuilder<int>(
            valueListenable: UserProfile().changeNotifier,
            builder: (context, _, __) {
              return UserProfile().buildAvatar(size: 40);
            },
          ),
        ),
      ],
    );
  }

  // Judul halaman.
  Widget _buildPageTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Temukan Alat Musik',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontSize: 25,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Jelajahi alat musik berdasarkan nama dan daerah asal.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 12,
            color: NadaColors.textMuted,
          ),
        ),
      ],
    );
  }

  // Kolom pencarian.
  Widget _buildSearchField() {
    return Container(
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
        boxShadow: NadaShadows.warmAmbient,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        style: Theme.of(context).textTheme.bodyMedium,
        decoration: InputDecoration(
          hintText: 'Cari alat musik...',
          hintStyle: TextStyle(
            color: NadaColors.textMuted.withValues(alpha: 0.8),
            fontSize: 13,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: NadaColors.primary,
            size: 22,
          ),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_searchQuery.isNotEmpty)
                IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() {
                      _searchQuery = '';
                    });
                  },
                  icon: const Icon(Icons.close_rounded),
                  color: NadaColors.textMuted,
                ),
              IconButton(
                tooltip: 'Filter daerah',
                onPressed: _showRegionFilter,
                icon: Icon(
                  Icons.tune_rounded,
                  color: _selectedRegion != null
                      ? NadaColors.primary
                      : NadaColors.textMuted,
                ),
              ),
            ],
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  // Filter kategori berbentuk pill horizontal.
  Widget _buildCategorySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Kategori',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            Text(
              '4 jenis',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: NadaColors.textMuted,
                fontSize: 10,
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildCategoryPill(
                title: 'Semua',
                icon: Icons.grid_view_rounded,
                count: DummyData.instruments.length,
                selected: _selectedCategory == null,
                onTap: () {
                  setState(() {
                    _selectedCategory = null;
                  });
                },
              ),

              const SizedBox(width: 8),

              ...DummyData.organologyCategories.map((category) {
                final selected =
                    _selectedCategory == category.iconType;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _buildCategoryPill(
                    title: category.title,
                    icon: _categoryIcon(category.iconType),
                    count: _categoryCount(category.iconType),
                    selected: selected,
                    onTap: () {
                      _selectCategory(category.iconType);
                    },
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  // Komponen pill kategori.
  Widget _buildCategoryPill({
    required String title,
    required IconData icon,
    required int count,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: selected
          ? NadaColors.primary
          : NadaColors.surfaceCard,
      borderRadius: BorderRadius.circular(NadaRadius.pill),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(NadaRadius.pill),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(NadaRadius.pill),
            border: Border.all(
              color: selected
                  ? NadaColors.primary
                  : NadaColors.surfaceOutline,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 15,
                color: selected
                    ? Colors.white
                    : NadaColors.primary,
              ),
              const SizedBox(width: 6),
              Text(
                title,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: selected
                      ? Colors.white
                      : NadaColors.textBody,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.18)
                      : NadaColors.primarySoft,
                  borderRadius: BorderRadius.circular(
                    NadaRadius.pill,
                  ),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: selected
                        ? Colors.white
                        : NadaColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Menampilkan filter daerah yang sedang dipilih.
  Widget _buildActiveRegion() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: NadaColors.primarySoft,
          borderRadius: BorderRadius.circular(NadaRadius.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.location_on_outlined,
              color: NadaColors.primary,
              size: 14,
            ),
            const SizedBox(width: 5),
            Text(
              _selectedRegion!,
              style: const TextStyle(
                color: NadaColors.primary,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 5),
            GestureDetector(
              onTap: () {
                setState(() {
                  _selectedRegion = null;
                });
              },
              child: const Icon(
                Icons.close_rounded,
                color: NadaColors.primary,
                size: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header hasil pencarian.
  Widget _buildResultHeader(int count) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hasil Pencarian',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '$count alat musik ditemukan',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: NadaColors.textMuted,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        if (_hasActiveFilter)
          TextButton(
            onPressed: _resetFilters,
            style: TextButton.styleFrom(
              foregroundColor: NadaColors.woodBrown,
            ),
            child: const Text(
              'Atur Ulang',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }

  // Kartu hasil pencarian.
  Widget _buildInstrumentCard(InstrumentModel item) {
    final categoryName = item.category
        .split('(')
        .first
        .trim();

    return Material(
      color: NadaColors.surfaceCard,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        onTap: () => _openDetail(item),
        borderRadius: BorderRadius.circular(17),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(
              color: NadaColors.surfaceOutline,
            ),
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.asset(
                  item.imageUrl,
                  width: 78,
                  height: 78,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 78,
                      height: 78,
                      color: NadaColors.surfaceTranslucent,
                      child: const Icon(
                        Icons.music_note_rounded,
                        color: NadaColors.tertiaryGold,
                        size: 28,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      categoryName,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 9,
                        color: NadaColors.woodBrown,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      item.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 13,
                          color: NadaColors.woodBrown,
                        ),
                        const SizedBox(width: 3),
                        Expanded(
                          child: Text(
                            item.province,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10.5,
                              color: NadaColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 5),

                    Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10,
                        height: 1.35,
                        color: NadaColors.textBody,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 4),

              IconButton(
                tooltip: item.isFavorite
                    ? 'Hapus dari favorit'
                    : 'Tambah ke favorit',
                onPressed: () => _toggleFavorite(item),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 34,
                  minHeight: 34,
                ),
                icon: Icon(
                  item.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: item.isFavorite
                      ? NadaColors.error
                      : NadaColors.textMuted,
                  size: 19,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Tampilan ketika pencarian kosong.
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 34,
      ),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(
          color: NadaColors.surfaceOutline,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              color: NadaColors.primarySoft,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: NadaColors.primary,
              size: 29,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            'Alat musik tidak ditemukan',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Coba kata kunci atau kategori yang berbeda.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: NadaColors.textMuted,
            ),
          ),

          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: _resetFilters,
            icon: const Icon(Icons.refresh_rounded, size: 17),
            label: const Text('Atur Ulang'),
            style: OutlinedButton.styleFrom(
              foregroundColor: NadaColors.primary,
              side: const BorderSide(
                color: NadaColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
