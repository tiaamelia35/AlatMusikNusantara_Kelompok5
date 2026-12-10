class MaterialPart {
  final String title;
  final String description;

  const MaterialPart({
    required this.title,
    required this.description,
  });
}

class InstrumentModel {
  final String id;
  final String name;
  final String category; // e.g. IDIOFON (GETAR/GOYANG)
  final String organologyType; // Pukul, Petik, Tiup
  final String province;
  final String description;
  final String imageUrl;
  final String audioUrl;
  final String audioTitle;
  final String audioSubtitle;
  final String duration;
  final int viewCount;
  final bool isPopular;
  bool isFavorite;

  // Data lengkap untuk DetailScreen
  final String subtitleTagline;
  final String mainMaterial;
  final String subMaterial;
  final String shortRegion;
  final String historyDescription;
  final String legendTitle;
  final String legendStory;
  final String culturalNote;
  final List<MaterialPart> materials;
  final String soundCharacteristics;
  final String howToPlay;
  final List<String> culturalFunctions;
  final String craftCaption;
  final List<String> notes;

  InstrumentModel({
    required this.id,
    required this.name,
    required this.category,
    required this.organologyType,
    required this.province,
    required this.description,
    required this.imageUrl,
    this.audioUrl = '',
    this.audioTitle = '',
    this.audioSubtitle = '',
    this.duration = '0:10',
    this.viewCount = 120,
    this.isPopular = false,
    this.isFavorite = false,
    this.subtitleTagline = 'Instrumen Musik Tradisional Nusantara',
    this.mainMaterial = 'Kayu & Bambu',
    this.subMaterial = 'Alami',
    this.shortRegion = 'Nusantara',
    this.historyDescription = '',
    this.legendTitle = 'Asal-Usul & Filosofi',
    this.legendStory = '',
    this.culturalNote = '',
    this.materials = const [],
    this.soundCharacteristics = '',
    this.howToPlay = '',
    this.culturalFunctions = const [],
    this.craftCaption = '',
    List<String>? notes,
  }) : notes = notes ?? [];
}

class OrganologyCategory {
  final String title;
  final String subtitle;
  final String examples;
  final String iconType;
  final int colorHex;
  final int bgHex;

  const OrganologyCategory({
    required this.title,
    required this.subtitle,
    required this.examples,
    required this.iconType,
    required this.colorHex,
    required this.bgHex,
  });
}