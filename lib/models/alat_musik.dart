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
    imageUrl: 'assets/images/angklung.jpg',
    description: 'Alat musik bambu yang dimainkan dengan cara digoyangkan.',
  ),
  AlatMusik(
    id: '2',
    name: 'Sasando',
    origin: 'Nusa Tenggara Timur',
    category: 'Petik',
    region: 'Nusa Tenggara',
    imageUrl: 'assets/images/sasando.jpg',
    description: 'Alat musik petik khas Pulau Rote',
  ),
  AlatMusik(
    id: '3',
    name: 'Kolintang',
    origin: 'Sulawesi Utara',
    category: 'Pukul',
    region: 'Sulawesi',
    imageUrl: 'assets/images/kolintang.jpg',
    description: 'Alat musik pukul bilah kayu dari Minahasa',
  ),
  AlatMusik(
    id: '4',
    name: 'Tifa',
    origin: 'Papua',
    category: 'Pukul',
    region: 'Papua',
    imageUrl: 'assets/images/tifa.jpg',
    description: 'Alat musik ritmis khas Indonesia bagian timur.',
  ),
  AlatMusik(
    id: '5',
    name: 'Saluang',
    origin: 'Sumatera Barat',
    category: 'Tiup',
    region: 'Sumatera',
    imageUrl: 'assets/images/saluang.jpg',
    description: 'Alat musik tiup bambu Minangkabau',
  ),
  AlatMusik(
    id: '6',
    name: 'Sampe',
    origin: 'Kalimantan Timur',
    category: 'Petik',
    region: 'Kalimantan',
    imageUrl: 'assets/images/sampe.jpg',
    description: 'Alat musik petik tradisional suku Dayak.',
  ),
  AlatMusik(
    id: '7',
    name: 'Talempong',
    origin: 'Sumatera Barat',
    category: 'Pukul',
    region: 'Sumatera',
    imageUrl: 'assets/images/talempong.jpg',
    description: 'Alat musik pukul kuningan khas Minang.',
  ),
  AlatMusik(
    id: '8',
    name: 'Kecapi',
    origin: 'Jawa Barat',
    category: 'Petik',
    region: 'Jawa',
    imageUrl: 'assets/images/kecapi.jpg',
    description: 'Alat musik petik Sunda.',
  ),
  AlatMusik(
    id: '9',
    name: 'Serunai',
    origin: 'Sumatera Barat',
    category: 'Tiup',
    region: 'Sumatera',
    imageUrl: 'assets/images/serunai.jpg',
    description: 'Alat musik tiup tradisional Minangkabau.',
  ),
  AlatMusik(
    id: '10',
    name: 'Aramba',
    origin: 'Sumatera Utara',
    category: 'Pukul',
    region: 'Sumatera',
    imageUrl: 'assets/images/aramba.jpg',
    description: 'Alat musik pukul sejenis gong dari Nias.',
  ),
  AlatMusik(
    id: '11',
    name: 'Gordang Sambilan',
    origin: 'Sumatera Utara',
    category: 'Pukul',
    region: 'Sumatera',
    imageUrl: 'assets/images/gordang_sambilan.jpg',
    description: 'Sembilan gendang besar Mandailing.',
  ),
  AlatMusik(
    id: '12',
    name: 'Gamelan',
    origin: 'Jawa Tengah',
    category: 'Pukul',
    region: 'Jawa',
    imageUrl: 'assets/images/gamelan.jpg',
    description: 'Alat musik pukul khas Jawa Tengah.',
  ),
  AlatMusik(
    id: '13',
    name: 'Rindik',
    origin: 'Bali',
    category: 'Pukul',
    region: 'Bali',
    imageUrl: 'assets/images/rindik.jpg',
    description: 'Alat musik pukul bambu khas Bali.',
  ),
  AlatMusik(
    id: '14',
    name: 'Kendang',
    origin: 'Jawa',
    category: 'Pukul',
    region: 'Jawa',
    imageUrl: 'assets/images/kendang.jpg',
    description: 'Alat musik pengatur irama gending.',
  ),
  AlatMusik(
    id: '15',
    name: 'Karinding',
    origin: 'Jawa Barat',
    category: 'Tiup',
    region: 'Jawa',
    imageUrl: 'assets/images/rebab.jpg',
    description: 'Alat musik tiup bambu/pelepah enau.',
  ),
];