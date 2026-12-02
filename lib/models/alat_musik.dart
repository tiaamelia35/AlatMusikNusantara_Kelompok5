class AlatMusik {
  final String id;
  final String name;
  final String origin;
  final String category;
  final String region;
  final String imageUrl;
  final String description;
  bool isFavorite;

  AlatMusik({
    required this.id,
    required this.name,
    required this.origin,
    required this.category,
    required this.region,
    required this.imageUrl,
    required this.description,
    this.isFavorite = false,
  });
}

final List<AlatMusik> sampleAlatMusik = [
  AlatMusik(
    id: '1',
    name: 'Angklung',
    origin: 'Jawa Barat',
    category: 'Goyang',
    region: 'Jawa',
  ),
  AlatMusik(
    id: '2',
    name: 'Sasando',
    origin: 'Nusa Tenggara Timur',
    category: 'Petik',
    region: 'Nusa Tenggara',
  ),
  AlatMusik(
    id: '3',
    name: 'Kolintang',
    origin: 'Sulawesi Utara',
    category: 'Pukul',
    region: 'Sulawesi',
  ),
  AlatMusik(
    id: '4',
    name: 'Tifa',
    origin: 'Papua',
    category: 'Pukul',
    region: 'Papua',
  ),
  AlatMusik(
    id: '5',
    name: 'Saluang',
    origin: 'Sumatera Barat',
    category: 'Tiup',
    region: 'Sumatera',
  ),
  AlatMusik(
    id: '6',
    name: 'Sampe',
    origin: 'Kalimantan Timur',
    category: 'Petik',
    region: 'Kalimantan',
  ),
  AlatMusik(
    id: '7',
    name: 'Talempong',
    origin: 'Sumatera Barat',
    category: 'Pukul',
    region: 'Sumatera',
  ),
  AlatMusik(
    id: '8',
    name: 'Kecapi',
    origin: 'Jawa Barat',
    category: 'Petik',
    region: 'Jawa',
  ),
  AlatMusik(
    id: '9',
    name: 'Serunai',
    origin: 'Sumatera Barat',
    category: 'Tiup',
    region: 'Sumatera',
  ),
  AlatMusik(
    id: '10',
    name: 'Aramba',
    origin: 'Sumatera Utara',
    category: 'Pukul',
    region: 'Sumatera',
  ),
  AlatMusik(
    id: '11',
    name: 'Burdah',
    origin: 'Sumatera Selatan',
    category: 'Pukul',
    region: 'Sumatera',
  ),
  AlatMusik(
    id: '12',
    name: 'Gamelan',
    origin: 'Jawa Tengah',
    category: 'Pukul',
    region: 'Jawa',
  ),
  AlatMusik(
    id: '13',
    name: 'Rindik',
    origin: 'Bali',
    category: 'Pukul',
    region: 'Bali',
  ),
  AlatMusik(
    id: '14',
    name: 'Kendang',
    origin: 'Jawa',
    category: 'Pukul',
    region: 'Jawa',
  ),
  AlatMusik(
    id: '15',
    name: 'Rebab',
    origin: 'Jawa dan Bali',
    category: 'Gesek',
    region: 'Jawa',
  ),
];