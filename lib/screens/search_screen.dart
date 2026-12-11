// import 'package:flutter/material.dart';
// import '../models/alat_musik.dart';
//
// class SearchScreen extends StatefulWidget {
//   const SearchScreen({super.key});
//
//   @override
//   State<SearchScreen> createState() => _SearchScreenState();
// }
//
// class _SearchScreenState extends State<SearchScreen> {
//   final TextEditingController _searchController = TextEditingController();
//   String _searchQuery = '';
//
//   String? _selectedCategory;
//   String? _selectedRegion;
//
//   // Data master dan Data hasil filter
//   List<AlatMusik> _allInstruments = [];
//   List<AlatMusik> _filteredInstruments = [];
//
//   final List<String> _categories = ['Pukul', 'Petik', 'Tiup', 'Gesek'];
//   final List<String> _regions = [
//     'Jawa',
//     'Nusa Tenggara',
//     'Sulawesi',
//     'Papua',
//     'Sumatera',
//     'Kalimantan',
//     'Bali'
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//     _allInstruments = List.from(sampleAlatMusik);
//     _filteredInstruments = List.from(_allInstruments);
//   }
//
//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }
//
//   void _applyFilters() {
//     setState(() {
//       _filteredInstruments = _allInstruments.where((item) {
//         // Match kata kunci nama atau daerah asal
//         final matchesQuery = item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
//             item.origin.toLowerCase().contains(_searchQuery.toLowerCase());
//
//         // Match kategori
//         final matchesCategory = _selectedCategory == null ||
//             item.category.toLowerCase().contains(_selectedCategory!.toLowerCase());
//
//         // Match wilayah
//         final matchesRegion = _selectedRegion == null ||
//             item.region.toLowerCase() == _selectedRegion!.toLowerCase();
//
//         return matchesQuery && matchesCategory && matchesRegion;
//       }).toList();
//     });
//   }
//
//   // Reset filter
//   void _resetFilters() {
//     setState(() {
//       _searchController.clear();
//       _searchQuery = '';
//       _selectedCategory = null;
//       _selectedRegion = null;
//       _filteredInstruments = List.from(_allInstruments);
//     });
//   }
//
//   void _toggleFavorite(AlatMusik item) {
//     setState(() {
//       item.isFavorite = !item.isFavorite;
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           item.isFavorite
//               ? '${item.name} ditambahkan ke Favorit'
//               : '${item.name} dihapus dari Favorit',
//         ),
//         duration: const Duration(seconds: 1),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
//
//   // Bottom Sheet untuk pengaturan filter tambahan
//   void _showFilterModal(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (BuildContext context, StateSetter setModalState) {
//             return Padding(
//               padding: EdgeInsets.only(
//                 left: 20,
//                 right: 20,
//                 top: 20,
//                 bottom: MediaQuery.of(context).viewInsets.bottom + 20,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       const Text(
//                         'Filter Pencarian',
//                         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                       ),
//                       IconButton(
//                         icon: const Icon(Icons.close),
//                         onPressed: () => Navigator.pop(context),
//                       ),
//                     ],
//                   ),
//                   const Divider(),
//                   const SizedBox(height: 18),
//
//                   // Filter Jenis Alat Musik
//                   const Text('Jenis Alat Musik', style: TextStyle(fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   Wrap(
//                     spacing: 8,
//                     children: _categories.map((category) {
//                       final isSelected = _selectedCategory == category;
//                       return ChoiceChip(
//                         label: Text(category),
//                         selected: isSelected,
//                         selectedColor: const Color(0xFF2D5A27),
//                         labelStyle: TextStyle(
//                           color: isSelected ? Colors.white : Colors.black87,
//                         ),
//                         onSelected: (selected) {
//                           setModalState(() {
//                             _selectedCategory = selected ? category : null;
//                           });
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   const SizedBox(height: 16),
//
//                   // Filter Wilayah
//                   const Text('Wilayah', style: TextStyle(fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   Wrap(
//                     spacing: 8,
//                     children: _regions.map((region) {
//                       final isSelected = _selectedRegion == region;
//                       return ChoiceChip(
//                         label: Text(region),
//                         selected: isSelected,
//                         selectedColor: const Color(0xFF2D5A27),
//                         labelStyle: TextStyle(
//                           color: isSelected ? Colors.white : Colors.black87,
//                         ),
//                         onSelected: (selected) {
//                           setModalState(() {
//                             _selectedRegion = selected ? region : null;
//                           });
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   const SizedBox(height: 24),
//
//                   // Tombol aksi terapkan dan reset
//                   Row(
//                     children: [
//                       Expanded(
//                         child: OutlinedButton(
//                           onPressed: () {
//                             setModalState(() {
//                               _selectedCategory = null;
//                               _selectedRegion = null;
//                             });
//                             _resetFilters();
//                             Navigator.pop(context);
//                           },
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: Colors.red,
//                             side: const BorderSide(color: Colors.red),
//                           ),
//                           child: const Text('Hapus Filter'),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: ElevatedButton(
//                           onPressed: () {
//                             _applyFilters();
//                             Navigator.pop(context);
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF2D5A27),
//                             foregroundColor: Colors.white,
//                           ),
//                           child: const Text('Terapkan Filter'),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF9F6F0),
//       appBar: AppBar(
//         title: const Text(
//           'Cari Alat Musik',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF2D5A27),
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: Column(
//         children: [
//           // bagian pencarian dan filter
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               children: [
//                 Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withValues(alpha: 0.05),
//                         blurRadius: 5,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: TextField(
//                     controller: _searchController,
//                     onChanged: (value) {
//                       _searchQuery = value;
//                       _applyFilters();
//                     },
//                     decoration: InputDecoration(
//                       hintText: 'Cari nama atau daerah asal...',
//                       prefixIcon: const Icon(Icons.search, color: Color(0xFF2D5A27)),
//                       suffixIcon: _searchQuery.isNotEmpty
//                           ? IconButton(
//                               icon: const Icon(Icons.clear),
//                               onPressed: () {
//                                 _searchController.clear();
//                                 _searchQuery = '';
//                                 _applyFilters();
//                               },
//                             )
//                           : IconButton(
//                               icon: const Icon(Icons.tune),
//                               onPressed: () => _showFilterModal(context),
//                             ),
//                       border: InputBorder.none,
//                       contentPadding:
//                           const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//
//                 SingleChildScrollView(
//                   scrollDirection: Axis.horizontal,
//                   child: Row(
//                     children: [
//                       // Tombol reset
//                       if (_selectedCategory != null ||
//                           _selectedRegion != null ||
//                           _searchQuery.isNotEmpty)
//                         Padding(
//                           padding: const EdgeInsets.only(right: 8.0),
//                           child: ActionChip(
//                             avatar: const Icon(Icons.refresh, size: 16, color: Colors.white),
//                             label: const Text('Reset', style: TextStyle(color: Colors.white)),
//                             backgroundColor: Colors.red.shade700,
//                             onPressed: _resetFilters,
//                           ),
//                         ),
//                       // Chips jenis alat musik
//                       ..._categories.map((cat) {
//                         final isSel = _selectedCategory == cat;
//                         return Padding(
//                           padding: const EdgeInsets.only(right: 6.0),
//                           child: FilterChip(
//                             label: Text(cat),
//                             selected: isSel,
//                             selectedColor: const Color(0xFF2D5A27),
//                             labelStyle: TextStyle(
//                               color: isSel ? Colors.white : Colors.black87,
//                               fontSize: 12,
//                             ),
//                             onSelected: (selected) {
//                               setState(() {
//                                 _selectedCategory = selected ? cat : null;
//                                 _applyFilters();
//                               });
//                             },
//                           ),
//                         );
//                       }),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // Informasi jumlah hasil pencarian
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   'Menampilkan ${_filteredInstruments.length} alat musik',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.black26,
//                   ),
//                 ),
//                 if (_selectedCategory != null || _selectedRegion != null)
//                   Text(
//                     'Filter Aktif',
//                     style: TextStyle(
//                       fontSize: 12,
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 8),
//
//           // Bagian daftar hasil
//           Expanded(
//             child: _filteredInstruments.isEmpty
//                 // Tampilan ketika pencarian tidak ditemukan
//                 ? Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           Icons.music_off_outlined,
//                           size: 72,
//                           color: Colors.grey.shade400,
//                         ),
//                         const SizedBox(height: 16),
//                         const Text(
//                           'Alat musik tidak ditemukan',
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.black54),
//                         ),
//                         const SizedBox(height: 8),
//                         const Text(
//                           'Coba kata kunci lain atau hapus filter pencarian Anda.',
//                           style: TextStyle(color: Colors.grey),
//                           textAlign: TextAlign.center,
//                         ),
//                         const SizedBox(height: 16),
//                         ElevatedButton.icon(
//                           onPressed: _resetFilters,
//                           icon: const Icon(Icons.refresh),
//                           label: const Text('Reset Pencarian'),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF2D5A27),
//                             foregroundColor: Colors.white,
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : ListView.builder(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     itemCount: _filteredInstruments.length,
//                     itemBuilder: (context, index) {
//                       final item = _filteredInstruments[index];
//                       return Card(
//                         margin: const EdgeInsets.only(bottom: 12),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         elevation: 2,
//                         child: InkWell(
//                           borderRadius: BorderRadius.circular(16),
//                           onTap: () {
//                             // Navigasi ke halaman detail
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.all(12.0),
//                             child: Row(
//                               children: [
//                                 // Foto alat musik
//                                 ClipRRect(
//                                   borderRadius: BorderRadius.circular(16),
//                                   child: Image.asset(
//                                     item.imageUrl,
//                                     width: 100,
//                                     height: 100,
//                                     fit: BoxFit.cover,
//                                     errorBuilder: (context, error, stackTrace) =>
//                                         Container(
//                                       width: 85,
//                                       height: 85,
//                                       color: Colors.grey[300],
//                                       child: const Icon(Icons.error, color: Colors.grey),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 14),
//
//                                 // Nama. Daerah dan kategori
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         item.name,
//                                         style: const TextStyle(
//                                           fontSize: 16,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 4),
//                                       Row(
//                                         children: [
//                                           const Icon(Icons.location_on, size: 14, color: Colors.red),
//                                           const SizedBox(width: 4),
//                                           Text(
//                                             item.origin,
//                                             style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Colors.black54,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       const SizedBox(height: 6),
//                                       Container(
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 8,
//                                           vertical: 3,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color: Colors.green.shade50,
//                                           borderRadius: BorderRadius.circular(8),
//                                           border: Border.all(color: Colors.green.shade200),
//                                         ),
//                                         child: Text(
//                                           'Jenis: ${item.category}',
//                                           style: TextStyle(
//                                             fontSize: 11,
//                                             color: Colors.green.shade900,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//
//                                 // Tombol favorit pada setiap kartu
//                                 IconButton(
//                                   icon: Icon(
//                                     item.isFavorite ? Icons.favorite : Icons.favorite_border,
//                                     color: item.isFavorite ? Colors.red : Colors.grey,
//                                   ),
//                                   onPressed: () => _toggleFavorite(item),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/instrument_model.dart';
import 'detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String? _selectedCategory;
  String? _selectedRegion;

  List<InstrumentModel> _filteredInstruments = [];

  final List<String> _categories = ['Pukul', 'Petik', 'Tiup'];

  final List<String> _regions = [
    'Jawa',
    'Nusa Tenggara',
    'Sulawesi',
    'Papua',
    'Sumatera',
    'Kalimantan',
    'Bali',
  ];

  @override
  void initState() {
    super.initState();
    _filteredInstruments =
    List<InstrumentModel>.from(DummyData.instruments);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getRegion(InstrumentModel item) {
    final province = item.province.toLowerCase();

    if (province.contains('nusa tenggara')) return 'Nusa Tenggara';
    if (province.contains('sulawesi')) return 'Sulawesi';
    if (province.contains('papua') || province.contains('maluku')) {
      return 'Papua';
    }

    if (province.contains('sumatera') ||
        province.contains('nias') ||
        province.contains('mandailing')) {
      return 'Sumatera';
    }

    if (province.contains('kalimantan')) return 'Kalimantan';
    if (province.contains('bali')) return 'Bali';
    if (province.contains('jawa')) return 'Jawa';

    return 'Jawa';
  }

  void _applyFilters() {
    final query = _searchQuery.trim().toLowerCase();

    final results = DummyData.instruments.where((item) {
      final matchesQuery = query.isEmpty ||
          item.name.toLowerCase().contains(query) ||
          item.province.toLowerCase().contains(query) ||
          item.description.toLowerCase().contains(query);

      final matchesCategory = _selectedCategory == null ||
          item.organologyType.toLowerCase() ==
              _selectedCategory!.toLowerCase();

      final matchesRegion =
          _selectedRegion == null || _getRegion(item) == _selectedRegion;

      return matchesQuery && matchesCategory && matchesRegion;
    }).toList();

    setState(() {
      _filteredInstruments = results;
    });
  }

  void _resetFilters() {
    _searchController.clear();
    _searchQuery = '';
    _selectedCategory = null;
    _selectedRegion = null;

    _applyFilters();
  }

  void _toggleFavorite(InstrumentModel item) {
    setState(() {
      item.isFavorite = !item.isFavorite;
    });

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

  void _showFilterModal() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 20,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Filter Pencarian',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          Navigator.pop(sheetContext);
                        },
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'Jenis Alat Musik',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _categories.map((category) {
                      final selected = _selectedCategory == category;

                      return ChoiceChip(
                        label: Text(category),
                        selected: selected,
                        selectedColor: const Color(0xFF2D5A27),
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                        ),
                        onSelected: (value) {
                          setModalState(() {
                            _selectedCategory =
                            value ? category : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Wilayah',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: _regions.map((region) {
                      final selected = _selectedRegion == region;

                      return ChoiceChip(
                        label: Text(region),
                        selected: selected,
                        selectedColor: const Color(0xFF2D5A27),
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                        ),
                        onSelected: (value) {
                          setModalState(() {
                            _selectedRegion = value ? region : null;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _resetFilters();
                            Navigator.pop(sheetContext);
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(color: Colors.red),
                          ),
                          child: const Text('Hapus Filter'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            _applyFilters();
                            Navigator.pop(sheetContext);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2D5A27),
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Terapkan Filter'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasActiveFilter =
        _selectedCategory != null || _selectedRegion != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF9F6F0),
      appBar: AppBar(
        title: const Text(
          'Cari Alat Musik',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF2D5A27),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      _searchQuery = value;
                      _applyFilters();
                    },
                    decoration: InputDecoration(
                      hintText: 'Cari nama atau daerah asal...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF2D5A27),
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _searchQuery = '';
                          _applyFilters();
                        },
                      )
                          : IconButton(
                        icon: const Icon(Icons.tune),
                        onPressed: _showFilterModal,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      if (_searchQuery.isNotEmpty || hasActiveFilter)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ActionChip(
                            avatar: const Icon(
                              Icons.refresh,
                              size: 16,
                              color: Colors.white,
                            ),
                            label: const Text(
                              'Reset',
                              style: TextStyle(color: Colors.white),
                            ),
                            backgroundColor: Colors.red.shade700,
                            onPressed: _resetFilters,
                          ),
                        ),
                      ..._categories.map((category) {
                        final selected = _selectedCategory == category;

                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: FilterChip(
                            label: Text(category),
                            selected: selected,
                            selectedColor: const Color(0xFF2D5A27),
                            labelStyle: TextStyle(
                              color: selected
                                  ? Colors.white
                                  : Colors.black87,
                              fontSize: 12,
                            ),
                            onSelected: (value) {
                              _selectedCategory =
                              value ? category : null;
                              _applyFilters();
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Menampilkan ${_filteredInstruments.length} alat musik',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black54,
                  ),
                ),
                if (hasActiveFilter)
                  Text(
                    'Filter Aktif',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _filteredInstruments.isEmpty
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.music_off_outlined,
                      size: 72,
                      color: Colors.grey.shade400,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Alat musik tidak ditemukan',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Coba kata kunci lain atau hapus filter pencarian Anda.',
                      style: TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _resetFilters,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset Pencarian'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2D5A27),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              itemCount: _filteredInstruments.length,
              itemBuilder: (context, index) {
                final item = _filteredInstruments[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _openDetail(item),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              item.imageUrl,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (
                                  context,
                                  error,
                                  stackTrace,
                                  ) {
                                return Container(
                                  width: 100,
                                  height: 100,
                                  color: Colors.grey[300],
                                  child: const Icon(
                                    Icons.music_note,
                                    color: Colors.grey,
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.location_on,
                                      size: 14,
                                      color: Colors.red,
                                    ),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        item.province,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Container(
                                  padding:
                                  const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade50,
                                    borderRadius:
                                    BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.green.shade200,
                                    ),
                                  ),
                                  child: Text(
                                    'Jenis: ${item.organologyType}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.green.shade900,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            tooltip: item.isFavorite
                                ? 'Hapus dari favorit'
                                : 'Tambah ke favorit',
                            icon: Icon(
                              item.isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: item.isFavorite
                                  ? Colors.red
                                  : Colors.grey,
                            ),
                            onPressed: () => _toggleFavorite(item),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}