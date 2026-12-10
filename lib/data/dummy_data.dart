import '../models/instrument_model.dart';

class DummyData {
  static final List<OrganologyCategory> organologyCategories = [
    const OrganologyCategory(
      title: 'Idiofon',
      subtitle: 'Pukul Logam & Kayu',
      examples: 'Angklung, Kolintang...',
      iconType: 'idiofon',
      colorHex: 0xFF10B981,
      bgHex: 0xFFE6F4EA,
    ),
    const OrganologyCategory(
      title: 'Membranofon',
      subtitle: 'Kendang & Gendang',
      examples: 'Tifa, Gordang 9...',
      iconType: 'membranofon',
      colorHex: 0xFF8B5CF6,
      bgHex: 0xFFF3E8FF,
    ),
    const OrganologyCategory(
      title: 'Kordofon',
      subtitle: 'Petik & Dawai',
      examples: 'Sasando, Sampe, Kecapi...',
      iconType: 'kordofon',
      colorHex: 0xFFF97316,
      bgHex: 0xFFFFF7ED,
    ),
    const OrganologyCategory(
      title: 'Aerofon',
      subtitle: 'Tiup & Udara',
      examples: 'Saluang, Serunai...',
      iconType: 'aerofon',
      colorHex: 0xFF3B82F6,
      bgHex: 0xFFEFF6FF,
    ),
  ];

  static final List<InstrumentModel> instruments = [
    InstrumentModel(
      id: '1',
      name: 'Angklung',
      category: 'IDIOFON (GETAR/GOYANG)',
      organologyType: 'Pukul',
      province: 'Jawa Barat',
      description: 'Bilah bambu bernada yang digoyangkan hingga menghasilkan alunan harmonis.',
      imageUrl: 'assets/images/angklung.jpg',
      audioUrl: 'assets/audio/angklung.mp3',
      audioTitle: 'Alunan Angklung "Manuk Dadali"',
      audioSubtitle: 'Cuplikan Akustik Bambu Jawa Barat',
      duration: '0:10',
      viewCount: 412,
      subtitleTagline: 'Harmoni Bilah Bambu Sunda',
      mainMaterial: 'Bambu Hitam',
      subMaterial: '& Rotan',
      shortRegion: 'Jabar',
      historyDescription:
      'Angklung merupakan alat musik multitonal (bernada ganda) yang tumbuh dan berkembang dalam masyarakat Sunda di Jawa Barat. Setiap unit angklung hanya menghasilkan satu nada, sehingga dibutuhkan kerja sama tim untuk membawakan sebuah melodi utuh.',
      legendTitle: 'Filosofi Dewi Sri & Gotong Royong',
      legendStory:
      'Dalam tradisi agraris Sunda kuno, alunan angklung dimainkan dalam upacara Seren Taun sebagai bentuk penghormatan kepada Dewi Sri (Dewi Padi) agar hasil panen melimpah. Nilai luhurnya mengajarkan harmoni sosial karena satu nada tak akan bermakna tanpa nada lainnya.',
      culturalNote:
      'Angklung telah diakui UNESCO sebagai Karya Agung Warisan Budaya Lisan dan Nonbendawi Manusia sejak November 2010.',
      materials: const [
        MaterialPart(
          title: 'Bambu Hitam (Awi Wulung)',
          description: 'Tabung suara utama yang dipotong miring sesuai tinggi rendah nada.',
        ),
        MaterialPart(
          title: 'Tabung Dasar (Ancak)',
          description: 'Kerangka bambu horizontal tempat bertumpunya kaki-kaki tabung nada.',
        ),
        MaterialPart(
          title: 'Tali Rotan',
          description: 'Pengikat elastis penyambung rangka agar tabung bebas bergetar.',
        ),
        MaterialPart(
          title: 'Tiang Penyangga',
          description: 'Bilah bambu vertikal pengatur jarak goyangan tabung nada.',
        ),
      ],
      soundCharacteristics:
      'Menghasilkan suara bergetar (tremolo) yang jernih, renyah, dan hangat akibat benturan dasar tabung bambu pada celah rangka ketika digoyangkan.',
      howToPlay:
      'Tangan kiri memegang bagian atas atau simpul tengah kerangka angklung, sementara tangan kanan menggoyangkan bagian bawah ke kiri dan ke kanan secara cepat dan stabil.',
      culturalFunctions: const [
        'Pengiring upacara adat panen raya (Seren Taun) masyarakat Sunda.',
        'Media pendidikan karakter kerja sama tim dan harmoni di sekolah.',
        'Pertunjukan orkestra diplomasi budaya Indonesia di kancah internasional.',
      ],
      craftCaption:
      'Proses penyeteman nada tabung bambu hitam oleh perajin angklung tradisional di Jawa Barat.',
      notes: [
        'Perhatikan perbedaan teknik getar (kurulung) dan teknik sentak (cetok) saat mengiringi lagu bertempo cepat.',
      ],
    ),
    InstrumentModel(
      id: '2',
      name: 'Sasando',
      category: 'KORDOFON (PETIK)',
      organologyType: 'Petik',
      province: 'Nusa Tenggara Timur',
      description: 'Instrumen petik bersejarah berbahan daun lontar melengkung dan tabung bambu tengah yang menghasilkan resonansi magis jernih layaknya harpa surga.',
      imageUrl: 'assets/images/sasando.jpg',
      audioUrl: 'assets/audio/sasando.mp3',
      audioTitle: 'Petikan "Bolelebo"',
      audioSubtitle: 'Cuplikan Akustik Asli Sasando NTT',
      duration: '0:10',
      isPopular: true,
      viewCount: 980,
      subtitleTagline: 'Resonansi Daun Lontar Pulau Rote',
      mainMaterial: 'Daun Lontar',
      subMaterial: '& Bambu',
      shortRegion: 'NTT',
      historyDescription:
      'Sasando (berakar dari kata bahasa Rote “Sasandu” yang berarti bergetar atau berbunyi) adalah instrumen musik petik istimewa asli Pulau Rote, Nusa Tenggara Timur. Instrumen ini memiliki resonansi nada yang bersumber dari anyaman daun pohon lontar (Haik) yang dibentuk melingkar melengkung seperti kipas alami.',
      legendTitle: 'Legenda Sangguna',
      legendStory:
      'Alkisah pemuda bernama Sangguna terdampar di Pulau Ndana dan bermimpi memetik jaring laba-laba yang berdenting merdu. Terinspirasi dari melodi tersebut, ia merakit tabung bambu berlapis senar dalam kurungan daun lontar untuk mempersembahkan mahakarya musik kepada putri raja.',
      culturalNote:
      'Secara kultural, Sasando bukan sekadar instrumen penghibur, melainkan juga bagian dari pertunjukan musik dan perayaan adat masyarakat Rote, serta sarana penyampaian nilai dan tradisi lokal.',
      materials: const [
        MaterialPart(
          title: 'Tabung Bambu',
          description: 'Bambu gelondong pilihan sebagai poros rentangan senar.',
        ),
        MaterialPart(
          title: 'Daun Lontar',
          description: 'Wadah mangkuk Haik sebagai resonator akustik organik.',
        ),
        MaterialPart(
          title: 'Senar Baja / Kuningan',
          description: 'Dawai petik bernada dengan berbagai ketegangan senar.',
        ),
        MaterialPart(
          title: 'Sendil / Baji Kayu',
          description: 'Pasak kayu pengatur nada di sepanjang tabung silinder.',
        ),
      ],
      soundCharacteristics:
      'Memiliki resonansi lembut yang berdesir menyerupai perpaduan harpa klasik dan sitar. Daun lontar menghasilkan gema hangat alami tanpa membutuhkan ruang gaung mekanik.',
      howToPlay:
      'Dipetik menggunakan jemari kedua belah tangan secara simultan. Jemari tangan kiri umumnya memainkan nada bass dan harmonisasi akor dasar, sementara tangan kanan lincah memainkan melodi utama.',
      culturalFunctions: const [
        'Pengiring tari tradisional pergaulan masyarakat Rote (Tarian Kebalai).',
        'Pengisi suasana sakral pesta pernikahan adat dan penyambutan tamu.',
        'Pelantun syair petuah bijak para tetua saat perayaan syukur pascapanen lontar.',
      ],
      craftCaption:
      'Proses pembuatan dan pelestarian alat musik tradisional Sasando oleh perajin di Pulau Rote.',
      notes: [
        'Perlu konfirmasi jumlah dawai standar pada Sasando gong (biasanya 7-11 senar) vs Sasando biola (30-32 senar) untuk tugas etnomusikologi bab 3.',
      ],
    ),
    InstrumentModel(
      id: '3',
      name: 'Kolintang',
      category: 'IDIOFON (PUKUL KAYU)',
      organologyType: 'Pukul',
      province: 'Sulawesi Utara',
      description: 'Bilah kayu lokal bernada nyaring khas Minahasa yang dipukul secara berurutan.',
      imageUrl: 'assets/images/kolintang.jpg',
      audioUrl: 'assets/audio/kolintang.mp3',
      audioTitle: 'Pukulan Kolintang Minahasa',
      audioSubtitle: 'Cuplikan Akustik Kayu Minahasa',
      duration: '0:10',
      viewCount: 320,
      subtitleTagline: 'Melodi Bilah Kayu Minahasa',
      mainMaterial: 'Kayu Telur',
      subMaterial: '& Cempaka',
      shortRegion: 'Sulut',
      historyDescription:
      'Kolintang berasal dari daerah Minahasa, Sulawesi Utara. Nama kolintang konon berasal dari bunyi nada rendah “tong”, nada tengah “ting”, dan nada tinggi “tang” yang diajak masyarakat setempat dengan seruan “Mari kita ber-tong-ting-tang”.',
      legendTitle: 'Kisah Putri Pingkan Mogogunoi',
      legendStory:
      'Dalam cerita rakyat Minahasa, seorang gadis jelita bernama Pingkan dikagumi oleh Makapetor, seorang pemuda ahli pembuat alat musik kayu. Ia menciptakan susunan bilah kayu merdu agar Pingkan selalu teringat padanya saat melantunkan nyanyian.',
      culturalNote:
      'Dalam pertunjukan modern, kolintang dimainkan dalam format ansambel lengkap mulai dari melodi, pengiring (ukulele/banjo), cello, hingga bass kayu.',
      materials: const [
        MaterialPart(
          title: 'Kayu Bandaran / Telur',
          description: 'Kayu ringan berserat padat yang menghasilkan pantulan suara nyaring.',
        ),
        MaterialPart(
          title: 'Kotak Resonator',
          description: 'Rangka kayu berongga di bawah bilah untuk memperkuat volume gema.',
        ),
        MaterialPart(
          title: 'Stik Pemukul (Mallet)',
          description: 'Tongkat kayu dengan ujung berlapis karet atau kain tebal.',
        ),
        MaterialPart(
          title: 'Bantalan Karet',
          description: 'Penyangga bilah kayu agar getaran tidak teredam rangka.',
        ),
      ],
      soundCharacteristics:
      'Suara perkusif kayu yang hangat, bulat, dan jernih dengan sustain nada yang teratur dari oktaf rendah hingga tinggi.',
      howToPlay:
      'Dipukul menggunakan dua hingga tiga pasang stik pemukul berlapis karet secara bergantian pada bilah-bilah kayu yang disusun berurutan seperti tuts piano.',
      culturalFunctions: const [
        'Pengiring upacara adat syukur hasil bumi masyarakat Minahasa.',
        'Pengiring tarian tradisional seperti Tari Maengket dan Tari Katrili.',
        'Ansambel hiburan dan penyambutan tamu kehormatan di Sulawesi Utara.',
      ],
      craftCaption:
      'Penataan dan pelarasan bilah kayu pilihan oleh perajin kolintang di Minahasa.',
    ),
    InstrumentModel(
      id: '4',
      name: 'Tifa',
      category: 'MEMBRANOFON (PUKUL KULIT)',
      organologyType: 'Pukul',
      province: 'Papua & Maluku',
      description: 'Ritme ritmis tarian adat khas Indonesia Timur berukiran khas suku setempat.',
      imageUrl: 'assets/images/tifa.jpg',
      audioUrl: 'assets/audio/tifa.mp3',
      audioTitle: 'Tabuhan Tifa Papua',
      audioSubtitle: 'Cuplikan Ritme Adat Indonesia Timur',
      duration: '0:10',
      viewCount: 289,
      subtitleTagline: 'Dentuman Semangat Tanah Timur',
      mainMaterial: 'Kayu Lenggua',
      subMaterial: '& Kulit Biawak',
      shortRegion: 'Papua',
      historyDescription:
      'Tifa adalah alat musik pukul berbentuk tabung ramping menyerupai gendang yang menjadi simbol identitas budaya masyarakat Papua dan Maluku. Badan tifa dipahat dari satu batang kayu utuh dengan motif ukiran leluhur masing-masing suku.',
      legendTitle: 'Warisan Leluhur & Simbol Persatuan',
      legendStory:
      'Bagi masyarakat Marind dan Asmat, bunyi tifa dipercaya sebagai suara panggilan leluhur yang menyatukan seluruh warga kampung dalam satu lingkaran tarian dan musyawarah adat.',
      culturalNote:
      'Setiap wilayah memiliki jenis tifa berbeda seperti Tifa Jekir, Tifa Dasar, Tifa Potong, dan Tifa Bas yang saling bersahutan.',
      materials: const [
        MaterialPart(
          title: 'Kayu Lenggua / Besi',
          description: 'Batang kayu keras yang dilubangi bagian tengahnya dengan teknik bakar/pahat.',
        ),
        MaterialPart(
          title: 'Kulit Biawak / Rusa',
          description: 'Membran pukul tipis dan kuat yang direntangkan pada salah satu ujung.',
        ),
        MaterialPart(
          title: 'Tali Rotan Pengikat',
          description: 'Pengencang kulit membran agar tegangan tetap stabil.',
        ),
        MaterialPart(
          title: 'Getah Damar',
          description: 'Perekat alami sekaligus pengatur ketegangan dan karakter nada kulit.',
        ),
      ],
      soundCharacteristics:
      'Dentuman bass yang bertenaga dan tajam dengan gema panjang dari rongga kayu berukir.',
      howToPlay:
      'Dipegang pada bagian tengah tabung menggunakan tangan kiri, sementara telapak dan jari tangan kanan menabuh permukaan kulit membran secara berirama.',
      culturalFunctions: const [
        'Pengiring utama tarian perang, Tari Yospan, dan Tari Cakalele.',
        'Penanda dimulainya upacara adat, pesta bakar batu, dan penyambutan tamu.',
        'Alat komunikasi tradisional antarkampung di wilayah pesisir dan pedalaman.',
      ],
      craftCaption:
      'Ukiran motif tradisional pada badan kayu tifa oleh seniman pahat Papua.',
    ),
    InstrumentModel(
      id: '5',
      name: 'Saluang',
      category: 'AEROFON (TIUP BAMBU)',
      organologyType: 'Tiup',
      province: 'Sumatera Barat',
      description: 'Tiup bambu talang 4 lubang pereda duka dan pelipur lara khas Minangkabau.',
      imageUrl: 'assets/images/saluang.jpg',
      audioUrl: 'assets/audio/saluang.mp3',
      audioTitle: 'Tiupan Saluang Minang',
      audioSubtitle: 'Cuplikan Syahdu Bambu Talang',
      duration: '0:10',
      viewCount: 195,
      subtitleTagline: 'Alunan Bambu Talang Minangkabau',
      mainMaterial: 'Bambu Talang',
      subMaterial: '4 Lubang Nada',
      shortRegion: 'Sumbar',
      historyDescription:
      'Saluang adalah alat musik tiup tradisional khas Minangkabau, Sumatera Barat, yang terbuat dari bambu tipis (talang). Uniknya, saluang tidak memiliki bibir peniup khusus, melainkan ditiup dari bagian pangkal bambu yang diraut miring.',
      legendTitle: 'Teknik Manyisiahkan Angin',
      legendStory:
      'Pemain saluang legendaris menguasai teknik pernapasan melingkar (circular breathing) yang disebut “manyisiahkan angin”, memungkinkan alunan lagu dendang mengalir tanpa terputus sedikit pun sepanjang malam.',
      culturalNote:
      'Saluang hampir selalu berpasangan dengan “tukang dendang” (penyanyi syair ratapan atau pantun Minang) dalam pertunjukan Bagurau.',
      materials: const [
        MaterialPart(
          title: 'Bambu Talang Pilihan',
          description: 'Bambu beruas panjang dan berdinding tipis agar mudah beresonansi.',
        ),
        MaterialPart(
          title: 'Lubang Tiup Miring',
          description: 'Pangkal bambu yang diraut 45 derajat sebagai tempat mengarahkan aliran udara.',
        ),
        MaterialPart(
          title: 'Empat Lubang Jari',
          description: 'Lubang pengatur tinggi rendah tangga nada pentatonis Minang.',
        ),
        MaterialPart(
          title: 'Rongga Resonator',
          description: 'Saluran udara sepanjang 40–60 cm pembentuk warna suara mendayu.',
        ),
      ],
      soundCharacteristics:
      'Suara tiupan lembut, syahdu, dan sedikit mendesis yang terasa menyentuh emosi seperti ratapan rindu kampung halaman.',
      howToPlay:
      'Ditiup secara miring pada bibir pangkal bambu sambil membuka dan menutup empat lubang nada menggunakan jari telunjuk dan jari tengah kedua tangan.',
      culturalFunctions: const [
        'Pengiring pertunjukan kesenian Bagurau dan dendang malam masyarakat Minang.',
        'Media penyampai petuah adat dan kisah perantauan melalui syair pantun.',
        'Hiburan rakyat dalam perhelatan pernikahan (baralek) di Sumatera Barat.',
      ],
      craftCaption:
      'Pemilihan dan pengukuran jarak lubang nada bambu talang oleh perajin saluang.',
    ),
    InstrumentModel(
      id: '6',
      name: 'Sampe',
      category: 'KORDOFON (PETIK DAYAK)',
      organologyType: 'Petik',
      province: 'Kalimantan Timur',
      description: 'Gawitnya mengekspresikan kedamaian alam dan riak sungai pedalaman Dayak.',
      imageUrl: 'assets/images/sampe.jpg',
      audioUrl: 'assets/audio/sampe.mp3',
      audioTitle: 'Petikan Sape Dayak',
      audioSubtitle: 'Cuplikan Kedamaian Sungai Borneo',
      duration: '0:10',
      viewCount: 540,
      subtitleTagline: 'Petikan Dawai Pedalaman Borneo',
      mainMaterial: 'Kayu Adau',
      subMaterial: '& Senar Kawat',
      shortRegion: 'Kaltim',
      historyDescription:
      'Sampe (atau Sape) adalah alat musik petik tradisional suku Dayak Kenyah dan Kayaan di Kalimantan Timur serta Kalimantan Utara. Bentuknya menyerupai perahu memanjang dengan ukiran motif flora dan burung enggang.',
      legendTitle: 'Doa Kesembuhan dari Alam Rimba',
      legendStory:
      'Menurut kisah turun-temurun suku Dayak Kenyah, nada-nada sampe pertama kali diciptakan oleh seorang tabib yang terdampar di karang sungai demi memohon kesembuhan bagi istrinya yang sakit keras.',
      culturalNote:
      'Dalam bahasa Dayak lokal, kata “sampe” bermakna “memetik dengan jari”, mencerminkan teknik permainannya yang halus.',
      materials: const [
        MaterialPart(
          title: 'Kayu Adau / Meranti',
          description: 'Kayu ringan tahan rayap yang dipahat menyerupai perahu tipis.',
        ),
        MaterialPart(
          title: 'Dawai / Senar',
          description: 'Awalnya menggunakan serat pohon enau, kini memakai kawat baja halus.',
        ),
        MaterialPart(
          title: 'Ndau (Penyangga Nada)',
          description: 'Bantalan kecil dari rotan atau kayu yang dapat digeser untuk menyetem nada.',
        ),
        MaterialPart(
          title: 'Ukiran Enggang & Pakis',
          description: 'Ornamen simbolik pelindung dan kemakmuran masyarakat Dayak.',
        ),
      ],
      soundCharacteristics:
      'Alunan petikan berulang yang mengalir tenang, meditatif, dan meneduhkan layaknya gemericik air sungai di tengah hutan hujan tropis.',
      howToPlay:
      'Dipangku secara horizontal lalu dipetik dengan ibu jari dan jari telunjuk; satu senar memainkan melodi utama sementara senar lainnya menjadi dengung pengiring (drone).',
      culturalFunctions: const [
        'Pengiring Tari Hudoq, Tari Datun Julud, dan upacara adat Gawai Dayak.',
        'Media penyambutan tamu kehormatan di rumah panjang (Lamin).',
        'Sarana ungkap rasa syukur, sukacita, maupun doa bagi leluhur.',
      ],
      craftCaption:
      'Ukiran khas Dayak Kenyah pada bagian kepala dan badan alat musik Sampe.',
    ),
    InstrumentModel(
      id: '7',
      name: 'Talempong',
      category: 'IDIOFON (GONG PERUNGGU)',
      organologyType: 'Pukul',
      province: 'Sumatera Barat',
      description: 'Gong kecil kuningan rancak khas pengiring upacara adat Minangkabau.',
      imageUrl: 'assets/images/talempong.jpg',
      audioUrl: 'assets/audio/talempong.mp3',
      audioTitle: 'Rancak Talempong Pacik',
      audioSubtitle: 'Cuplikan Kuningan Minangkabau',
      duration: '0:10',
      viewCount: 180,
      subtitleTagline: 'Dentang Kuningan Rancak Minang',
      mainMaterial: 'Kuningan',
      subMaterial: '& Perunggu',
      shortRegion: 'Sumbar',
      historyDescription:
      'Talempong adalah alat musik pukul berbentuk gong kecil berdiameter sekitar 15–17,5 cm khas masyarakat Minangkabau. Instrumen ini dimainkan dalam susunan nada yang menghasilkan irama rancak dan dinamis.',
      legendTitle: 'Irama Langkah & Silek Minangkabau',
      legendStory:
      'Dentang talempong dipercaya selaras dengan detak langkah para pendekar silek (silat) dan arak-arakan adat penghulu di nagari, membangkitkan semangat kebersamaan.',
      culturalNote:
      'Terdapat dua gaya penyajian utama: Talempong Pacik (dipegang sambil berjalan) dan Talempong Duduk (diletakkan di atas rancakan kayu).',
      materials: const [
        MaterialPart(
          title: 'Logam Kuningan / Perunggu',
          description: 'Campuran tembaga dan timah putih yang dicetak dengan teknik tuang.',
        ),
        MaterialPart(
          title: 'Pencu (Tombol Tengah)',
          description: 'Bagian menonjol di tengah talempong yang menjadi titik pukul utama.',
        ),
        MaterialPart(
          title: 'Rancakan Kayu',
          description: 'Meja penyangga berukir untuk menyusun deretan talempong duduk.',
        ),
        MaterialPart(
          title: 'Pemukul Kayu',
          description: 'Sepasang tongkat kayu kecil sepanjang 20 cm untuk mengetuk pencu.',
        ),
      ],
      soundCharacteristics:
      'Dentang logam yang terang, nyaring, dan saling bersahutan menciptakan pola ritme interlock yang enerjik.',
      howToPlay:
      'Dipukul pada bagian tombol tengah (pencu) menggunakan stik kayu kecil, baik secara berurutan di atas rancakan maupun saling bersahutan oleh tiga pemain (pacik).',
      culturalFunctions: const [
        'Pengiring prosesi arak-arakan pengantin dan pengangkatan datuk/penghulu.',
        'Pengiring Tari Piring, Tari Pasambahan, dan pertunjukan Randai.',
        'Penyambutan tamu agung di nagari-nagari Sumatera Barat.',
      ],
      craftCaption:
      'Penyeteman ketebalan logam kuningan pada bagian pencu talempong oleh pandai logam.',
    ),
    InstrumentModel(
      id: '8',
      name: 'Kecapi',
      category: 'KORDOFON (PETIK SUNDA)',
      organologyType: 'Petik',
      province: 'Jawa Barat',
      description: 'Dawai perahu pengiring tembang Sunda yang syahdu dan menenangkan.',
      imageUrl: 'assets/images/kecapi.jpg',
      audioUrl: 'assets/audio/kecapi.mp3',
      audioTitle: 'Alunan Kecapi Sunda',
      audioSubtitle: 'Cuplikan Tembang Parahyangan',
      duration: '0:10',
      viewCount: 310,
      subtitleTagline: 'Alunan Dawai Tanah Parahyangan',
      mainMaterial: 'Kayu Kenanga',
      subMaterial: '& Kawat Kuningan',
      shortRegion: 'Jabar',
      historyDescription:
      'Kecapi Sunda merupakan instrumen petik utama dalam kesenian Mamaos (Tembang Sunda Cianjuran) dan Kacapi Suling. Bentuknya melengkung menyerupai perahu (kacapi parahu) atau kotak persegi (kacapi siter).',
      legendTitle: 'Simbol Perahu Kehidupan Parahyangan',
      legendStory:
      'Bentuk kotak resonansi kecapi yang menyerupai perahu melambangkan perjalanan hidup manusia mengarungi samudra kehidupan dengan ketenangan dan kebijaksanaan batin.',
      culturalNote:
      'Dalam pertunjukan kacapi suling, kecapi berperan sebagai pengatur irama sekaligus pembangun suasana melankolis maupun gembira.',
      materials: const [
        MaterialPart(
          title: 'Kayu Kenanga / Sentul',
          description: 'Kayu berpori halus yang menghasilkan gema hangat dan dalam.',
        ),
        MaterialPart(
          title: '18–20 Dawai Kawat',
          description: 'Senar logam yang disetem dalam tangga nada pelog, sorog, atau salendro.',
        ),
        MaterialPart(
          title: 'Pureut (Pemutar Senar)',
          description: 'Pasak pengencang senar di sisi kanan badan kecapi.',
        ),
        MaterialPart(
          title: 'Tumpang Sari',
          description: 'Penyangga senar berukir yang meneruskan getaran ke kotak suara.',
        ),
      ],
      soundCharacteristics:
      'Petikan dawai yang bening, mengalun lembut, dan kaya harmoni pengiring vokal tembang Sunda.',
      howToPlay:
      'Dipetik menggunakan jari-jari kedua tangan dengan teknik dijeungkang (petikan melodi tangan kanan) dan diranggeum (petikan bass/akor tangan kiri).',
      culturalFunctions: const [
        'Instrumen utama dalam kesenian Tembang Sunda Cianjuran dan Pantun Sunda.',
        'Pengiring suasana hening dalam upacara adat pernikahan Sunda.',
        'Musik relaksasi dan hiburan budaya masyarakat Tatar Sunda.',
      ],
      craftCaption:
      'Perakitan kotak resonansi kayu kenanga oleh perajin kecapi di Jawa Barat.',
    ),
    InstrumentModel(
      id: '9',
      name: 'Serunai',
      category: 'AEROFON (TIUP LIDAH)',
      organologyType: 'Tiup',
      province: 'Sumatera Barat',
      description: 'Tiupan melengking khas pemanggil semangat pada pesta rakyat dan silat.',
      imageUrl: 'assets/images/serunai.jpg',
      audioUrl: 'assets/audio/serunai.mp3',
      audioTitle: 'Tiupan Serunai Melengking',
      audioSubtitle: 'Cuplikan Pesta Adat & Silat Minang',
      duration: '0:10',
      viewCount: 145,
      subtitleTagline: 'Seruan Nyaring Gelanggang Adat',
      mainMaterial: 'Kayu & Daun Kelapa',
      subMaterial: 'Lidah Ganda',
      shortRegion: 'Sumbar',
      historyDescription:
      'Serunai (atau Puput Serunai) adalah alat musik tiup berlidah ganda (double reed) yang tersebar di Sumatera Barat dan wilayah Melayu. Ujung bawahnya melebar menyerupai corong bunga untuk memancarkan suara ke ruang terbuka.',
      legendTitle: 'Pemanggil Warga ke Gelanggang Nagari',
      legendStory:
      'Dahulu, tiupan serunai yang mampu terdengar hingga jarak jauh digunakan untuk mengabarkan dimulainya keramaian pasar, pertandingan silek, maupun upacara adat di lapangan terbuka.',
      culturalNote:
      'Bagian penghasil bunyinya (pipih) dibuat dari lipatan daun kelapa atau daun lontar kering yang bergetar saat ditiup.',
      materials: const [
        MaterialPart(
          title: 'Batang Kayu Kopi / Bambu',
          description: 'Badan utama berlubang kerucut dengan 4–7 lubang penjarian.',
        ),
        MaterialPart(
          title: 'Pipih Daun Kelapa',
          description: 'Lidah getar ganda di ujung tiup sebagai sumber frekuensi suara.',
        ),
        MaterialPart(
          title: 'Corong Tanduk / Kayu',
          description: 'Bagian ujung yang melebar untuk memperkuat proyeksi suara.',
        ),
        MaterialPart(
          title: 'Penahan Bibir (Perisai)',
          description: 'Cakram kecil dari tempurung kelapa tempat menumpu bibir peniup.',
        ),
      ],
      soundCharacteristics:
      'Suara melengking tajam, meriah, dan penuh semangat yang menembus keramaian ruang terbuka.',
      howToPlay:
      'Ditiup dengan tekanan udara stabil melalui pipih daun kelapa menggunakan teknik pernapasan sambung sambil memainkan melodi pada lubang jari.',
      culturalFunctions: const [
        'Pengiring pertunjukan Pencak Silat tradisional dan kesenian Randai.',
        'Pembuka kemeriahan pesta rakyat, pacu jawi, dan arak-arakan adat.',
        'Pelengkap ansambel talempong dan gandang tambua.',
      ],
      craftCaption:
      'Pembentukan corong dan lubang nada serunai kayu oleh perajin tradisional.',
    ),
    InstrumentModel(
      id: '10',
      name: 'Aramba',
      category: 'IDIOFON (GONG NIAS)',
      organologyType: 'Pukul',
      province: 'Pulau Nias, Sumatera Utara',
      description: 'Gong tembaga sakral penyambut ksatria dan perayaan pesta adat Nias.',
      imageUrl: 'assets/images/aramba.jpg',
      audioUrl: 'assets/audio/aramba.mp3',
      audioTitle: 'Gema Aramba Nias',
      audioSubtitle: 'Cuplikan Gong Sakral Ksatria Nias',
      duration: '0:10',
      viewCount: 162,
      subtitleTagline: 'Gema Kebesaran Tanah Nias',
      mainMaterial: 'Tembaga',
      subMaterial: '& Kuningan',
      shortRegion: 'Nias',
      historyDescription:
      'Aramba adalah instrumen perkusi berbentuk gong gantung berbahan tembaga atau kuningan yang menjadi bagian penting dari perangkat musik adat masyarakat Ono Niha (Pulau Nias), Sumatera Utara.',
      legendTitle: 'Simbol Kehormatan & Status Adat Owasa',
      legendStory:
      'Dalam tradisi Nias kuno, aramba memiliki nilai kehormatan tinggi dan hanya ditabuh pada momen besar seperti pesta Owasa (pesta kebesaran adat) serta penyambutan tamu agung.',
      culturalNote:
      'Aramba digantung pada palang kayu berukir dan dimainkan bersama gendang (gondra) serta faritia.',
      materials: const [
        MaterialPart(
          title: 'Lempeng Tembaga / Kuningan',
          description: 'Logam tempa berbentuk bundar dengan tonjolan resonansi di pusatnya.',
        ),
        MaterialPart(
          title: 'Tali Gantung Rotan',
          description: 'Pengikat dua lubang tepi agar gong tergantung bebas dan bergema.',
        ),
        MaterialPart(
          title: 'Pemukul Berujung Karet',
          description: 'Pemukul lunak yang menghasilkan dentuman dalam tanpa merusak logam.',
        ),
        MaterialPart(
          title: 'Tiang Gantungan Kayu',
          description: 'Penyangga kokoh saat aramba dimainkan dalam upacara.',
        ),
      ],
      soundCharacteristics:
      'Dentuman gong yang berat, berwibawa, dan bergema panjang memenuhi suasana upacara adat.',
      howToPlay:
      'Dipukul pada bagian tonjolan tengah menggunakan pemukul berlapis kain atau karet dengan tempo mantap dan teratur.',
      culturalFunctions: const [
        'Pengiring upacara adat kebesaran (Owasa) dan pernikahan bangsawan Nias.',
        'Penyambutan tamu kehormatan dan atraksi lompat batu (Fahombo).',
        'Penanda berkumpulnya masyarakat desa untuk musyawarah adat.',
      ],
      craftCaption:
      'Perawatan dan penyeteman logam tembaga aramba oleh tetua adat Nias.',
    ),
    InstrumentModel(
      id: '11',
      name: 'Gordang Sambilan',
      category: 'MEMBRANOFON (9 GENDANG)',
      organologyType: 'Pukul',
      province: 'Mandailing, Sumatera Utara',
      description: 'Ansambel 9 genderang megah bermakna adat pemanggil penghormatan leluhur.',
      imageUrl: 'assets/images/gordang_sambilan.jpg',
      audioUrl: 'assets/audio/gordang_sambilan.mp3',
      audioTitle: 'Gema 9 Genderang Gordang',
      audioSubtitle: 'Cuplikan Megah Mandailing',
      duration: '0:10',
      viewCount: 240,
      subtitleTagline: 'Sembilan Genderang Agung Mandailing',
      mainMaterial: 'Kayu Ingul',
      subMaterial: '& Kulit Lembu',
      shortRegion: 'Sumut',
      historyDescription:
      'Gordang Sambilan berarti “Sembilan Gendang” yang disusun berjajar dari ukuran terbesar hingga terkecil. Instrumen kebanggaan masyarakat Mandailing ini dimainkan oleh 5 hingga 6 orang secara bersamaan.',
      legendTitle: 'Simbol Sembilan Penjuru Adat Mandailing',
      legendStory:
      'Angka sembilan melambangkan kesempurnaan dan sembilan penjuru mata angin dalam kosmologi masyarakat Mandailing. Dahulu tabuhannya dipercaya mampu memanggil roh leluhur untuk menurunkan hujan saat kemarau panjang.',
      culturalNote:
      'Komposisi pemainnya terbagi menjadi pemukul taba-taba, tepe-tepe, kudong-kudong, padua, patolu, hingga jangat (gendang terbesar).',
      materials: const [
        MaterialPart(
          title: '9 Tabung Kayu Ingul',
          description: 'Sembilan batang kayu berongga dengan panjang bertingkat hingga 2 meter.',
        ),
        MaterialPart(
          title: 'Kulit Lembu / Kerbau',
          description: 'Membran tebal berdiameter besar yang menghasilkan dentuman bass dalam.',
        ),
        MaterialPart(
          title: 'Rotan Pengikat & Pasak',
          description: 'Sistem pengencang membran di sepanjang sisi tabung kayu.',
        ),
        MaterialPart(
          title: 'Sepasang Pemukul Kayu',
          description: 'Stik kayu lurus yang digunakan masing-masing pemain.',
        ),
      ],
      soundCharacteristics:
      'Kombinasi dentuman bass menggelegar dari gendang besar berpadu dengan ritme cepat nan dinamis dari gendang kecil.',
      howToPlay:
      'Dimainkan secara berkelompok di mana setiap pemain memukul satu atau dua gendang menggunakan sepasang pemukul kayu dengan pola ritme yang saling mengunci.',
      culturalFunctions: const [
        'Upacara adat besar (Horja Godang) dan pernikahan adat Mandailing.',
        'Penyambutan tokoh adat, kepala negara, dan tamu kehormatan.',
        'Ritual adat memohon berkah dan syukur panen masyarakat Mandailing.',
      ],
      craftCaption:
      'Penyusunan sembilan tabung kayu berurutan dalam ansambel Gordang Sambilan.',
    ),
    InstrumentModel(
      id: '12',
      name: 'Karinding',
      category: 'IDIOFON (GETAR RONGGA)',
      organologyType: 'Pukul',
      province: 'Jawa Barat',
      description: 'Pelepah aren & rongga mulut pembuat getaran nada alami penolak hama.',
      imageUrl: 'assets/images/karinding.jpg',
      audioUrl: 'assets/audio/karinding.mp3',
      audioTitle: 'Getaran Karinding Sunda',
      audioSubtitle: 'Cuplikan Nada Rongga Pelepah',
      duration: '0:10',
      viewCount: 175,
      subtitleTagline: 'Getaran Pelepah Aren Tatar Sunda',
      mainMaterial: 'Pelepah Aren',
      subMaterial: '& Bambu',
      shortRegion: 'Jabar',
      historyDescription:
      'Karinding adalah alat musik tiup-getar (jaw harp) tradisional masyarakat Sunda yang terbuat dari sebilah kecil bambu atau pelepah pohon aren (kawung) sepanjang ±10–15 cm.',
      legendTitle: 'Frekuensi Ultrasonik Penjaga Sawah',
      legendStory:
      'Para leluhur petani Sunda memainkan karinding di pematang sawah karena getaran frekuensinya menghasilkan gelombang suara rendah yang tidak disukai hama wereng dan burung pemakan padi.',
      culturalNote:
      'Rongga mulut pemain berfungsi langsung sebagai ruang resonator yang mengubah-ubah tinggi rendah nada.',
      materials: const [
        MaterialPart(
          title: 'Bilah Pelepah Kawung / Bambu',
          description: 'Rangka tipis utama yang dipahat dengan presisi tinggi.',
        ),
        MaterialPart(
          title: 'Jarum / Lidah Getar',
          description: 'Bagian tengah bilah yang diraut tipis agar bebas bergetar.',
        ),
        MaterialPart(
          title: 'Pangkal Pegangan',
          description: 'Ujung kiri yang dipegang tangan kiri dan ditempelkan di depan bibir.',
        ),
        MaterialPart(
          title: 'Ujung Pemukul',
          description: 'Ujung kanan yang disentil jari telunjuk tangan kanan.',
        ),
      ],
      soundCharacteristics:
      'Suara dengung ritmis (tonggeret, tutunggulan, hingga irama kendang) yang berubah warna mengikuti bentuk rongga mulut dan embusan napas.',
      howToPlay:
      'Ditempelkan di depan bibir yang sedikit terbuka, lalu ujung kanannya disentil berulang kali dengan jari telunjuk kanan sambil mengatur bentuk rongga mulut.',
      culturalFunctions: const [
        'Pengusir hama sawah secara alami oleh para petani Sunda.',
        'Media hiburan dan ekspresi musik tradisi anak muda Sunda.',
        'Pengiring pembacaan syair dan ritual adat masyarakat kasepuhan.',
      ],
      craftCaption:
      'Perautan halus lidah getar pelepah aren oleh perajin karinding di Jawa Barat.',
    ),
    InstrumentModel(
      id: '13',
      name: 'Rindik',
      category: 'IDIOFON (BAMBU BALI)',
      organologyType: 'Pukul',
      province: 'Bali',
      description: 'Alunan bilah bambu manis khas penyambut tamu dan tari Joged Bumbung Bali.',
      imageUrl: 'assets/images/rindik.jpg',
      audioUrl: 'assets/audio/rindik.mp3',
      audioTitle: 'Alunan Rindik Bali',
      audioSubtitle: 'Cuplikan Sambutan Joged Bumbung',
      duration: '0:10',
      viewCount: 390,
      subtitleTagline: 'Alunan Bambu Manis Pulau Dewata',
      mainMaterial: 'Bambu Pilihan',
      subMaterial: '& Tali Penggantung',
      shortRegion: 'Bali',
      historyDescription:
      'Rindik adalah alat musik tradisional Bali yang tersusun dari 11 hingga 14 bilah bambu yang digantung berjajar pada bingkai kayu berukir. Nama “rindik” berarti tertata rapi dengan jarak yang teratur.',
      legendTitle: 'Kegembiraan Petani di Pemondokan Sawah',
      legendStory:
      'Rindik berawal dari kreativitas para petani Bali yang menyusun potongan bambu di gubuk sawah untuk menghibur diri setelah lelah bekerja, sebelum akhirnya berkembang menjadi pengiring tari rakyat.',
      culturalNote:
      'Biasanya dimainkan secara berpasangan oleh dua orang (satu memainkan melodi polos, satu memainkan sangsih/harmoni) ditambah suling bambu.',
      materials: const [
        MaterialPart(
          title: '11–14 Bilah Bambu',
          description: 'Bambu tua yang telah dikeringkan dan diraut sesuai tangga nada slendro Bali.',
        ),
        MaterialPart(
          title: 'Pelawah (Bingkai Kayu)',
          description: 'Rangka penyangga berukir khas Bali tempat menggantung bilah.',
        ),
        MaterialPart(
          title: 'Tali Penggantung',
          description: 'Tali elastis yang menjaga posisi bilah tetap menggantung bebas.',
        ),
        MaterialPart(
          title: 'Panggul (Pemukul Karet)',
          description: 'Sepasang stik pemukul berujung karet lunak agar suara bambu lembut.',
        ),
      ],
      soundCharacteristics:
      'Alunan bambu yang manis, ceria, dan menenangkan dengan pola jalinan nada cepat (kotekan) khas musik Bali.',
      howToPlay:
      'Dipukul menggunakan dua pemukul berujung karet oleh tangan kanan dan kiri secara bersamaan untuk membentuk melodi dan harmoni.',
      culturalFunctions: const [
        'Pengiring utama tarian pergaulan rakyat Bali (Tari Joged Bumbung).',
        'Musik penyambutan tamu di acara pernikahan dan perhelatan budaya Bali.',
        'Pengisi suasana tenang dan damai di lingkungan masyarakat Bali.',
      ],
      craftCaption:
      'Penyeteman bilah bambu kering oleh perajin gamelan bambu di Bali.',
    ),
    InstrumentModel(
      id: '14',
      name: 'Kendang',
      category: 'MEMBRANOFON (KONDUKTOR IRAMA)',
      organologyType: 'Pukul',
      province: 'Jawa Tengah & Jawa Timur',
      description: 'Penentu tempo gamelan dengan tepukan tangan ritmis nan dinamis.',
      imageUrl: 'assets/images/kendang.jpg',
      audioUrl: 'assets/audio/kendang.mp3',
      audioTitle: 'Tepukan Kendang Jawa',
      audioSubtitle: 'Cuplikan Konduktor Tempo Gamelan',
      duration: '0:10',
      viewCount: 512,
      subtitleTagline: 'Pengendali Irama Ansambel Gamelan',
      mainMaterial: 'Kayu Nangka',
      subMaterial: '& Kulit Kambing',
      shortRegion: 'Jawa',
      historyDescription:
      'Kendang (atau Gendang) adalah instrumen membranofon dua sisi yang memegang peran vital sebagai pemimpin irama, pengatur tempo, sekaligus pemberi aba-aba peralihan bagian dalam ansambel Gamelan Jawa.',
      legendTitle: 'Jantung Penggerak Harmoni Gamelan',
      legendStory:
      'Dalam filosofi karawitan Jawa, pengendang diibaratkan sebagai nahkoda yang menjaga keselarasan seluruh penabuh gamelan, penari, dan dalang pertunjukan wayang kulit.',
      culturalNote:
      'Terdapat beberapa ukuran kendang dalam satu perangkat gamelan, mulai dari Kendang Ageng (besar), Kendang Ciblon (sedang), hingga Kendang Ketipung (kecil).',
      materials: const [
        MaterialPart(
          title: 'Kayu Nangka / Cempedak',
          description: 'Batang kayu keras berongga asimetris dengan diameter sisi kanan-kiri berbeda.',
        ),
        MaterialPart(
          title: 'Kulit Kambing & Sapi',
          description: 'Membran sisi besar (bem) untuk nada rendah dan sisi kecil (kempyang) untuk nada tinggi.',
        ),
        MaterialPart(
          title: 'Tali Jangat (Kulit)',
          description: 'Tali kulit berbentuk huruf Y yang mengikat kedua sisi membran.',
        ),
        MaterialPart(
          title: 'Suh (Cincin Pengatur)',
          description: 'Gelang rotan/kulit yang digeser untuk mengencangkan atau mengendurkan nada.',
        ),
      ],
      soundCharacteristics:
      'Variasi bunyi perkusif yang kaya (tak, tung, dah, dlang) dari tepukan telapak dan jari tangan secara langsung.',
      howToPlay:
      'Diletakkan horizontal di atas penyangga kayu lalu ditepuk langsung menggunakan telapak tangan dan jari kanan serta kiri tanpa alat pemukul.',
      culturalFunctions: const [
        'Pengendali irama utama dalam pertunjukan Wayang Kulit, Ketoprak, dan Karawitan.',
        'Pengiring dinamika gerak tari klasik Jawa dan tari rakyat.',
        'Pelengkap upacara adat keraton dan hajatan masyarakat Jawa.',
      ],
      craftCaption:
      'Pemasangan tali jangat kulit pada badan kayu nangka kendang oleh perajin gamelan.',
    ),
    InstrumentModel(
      id: '15',
      name: 'Gamelan',
      category: 'IDIOFON (ENSEMBEL AGUNG)',
      organologyType: 'Pukul',
      province: 'Jawa, Bali, & Lombok',
      description: 'Gong, kenong, dan saron pembentuk harmoni agung kebudayaan Nusantara.',
      imageUrl: 'assets/images/gamelan.jpg',
      audioUrl: 'assets/audio/gamelan.mp3',
      audioTitle: 'Harmoni Agung Gamelan',
      audioSubtitle: 'Cuplikan Ensembel Perunggu Nusantara',
      duration: '0:10',
      viewCount: 1150,
      subtitleTagline: 'Ansambel Agung Kebudayaan Nusantara',
      mainMaterial: 'Perunggu',
      subMaterial: '& Kayu Jati',
      shortRegion: 'Jawa',
      historyDescription:
      'Gamelan adalah ansambel musik tradisional yang memadukan berbagai instrumen perkusi logam seperti gong, kenong, bonang, saron, gender, serta kendang dan rebab. Relief instrumen gamelan telah terpahat di Candi Borobudur sejak abad ke-8.',
      legendTitle: 'Filosofi Kebersamaan & Keseimbangan Alam',
      legendStory:
      'Kata gamelan berasal dari bahasa Jawa “gamel” yang berarti memukul atau menabuh. Setiap instrumen memiliki fungsi berbeda—pembawa balungan lagu, penghias melodi, hingga penanda siklus gong—yang melambangkan keselarasan hidup bermasyarakat.',
      culturalNote:
      'Gamelan telah ditetapkan UNESCO sebagai Warisan Budaya Takbenda Dunia pada Desember 2021 dan dipelajari di berbagai universitas dunia.',
      materials: const [
        MaterialPart(
          title: 'Logam Perunggu (Gangsa)',
          description: 'Paduan tembaga dan timah terbaik yang ditempa panas untuk menghasilkan gema panjang.',
        ),
        MaterialPart(
          title: 'Rancakan Kayu Jati',
          description: 'Wadah dan tiang penyangga berukir halus tempat bertumpunya bilah dan gong.',
        ),
        MaterialPart(
          title: 'Tabuh Kayu & Tanduk',
          description: 'Beragam alat pemukul khusus sesuai karakter tiap instrumen gamelan.',
        ),
        MaterialPart(
          title: 'Pluntur (Tali Penggantung)',
          description: 'Tali katun tebal tempat menggantung Gong Ageng dan Kempul.',
        ),
      ],
      soundCharacteristics:
      'Perpaduan harmoni polifonik yang megah, agung, dan menenangkan dengan gema gong besar sebagai penutup setiap siklus gending.',
      howToPlay:
      'Dimainkan secara ansambel oleh sekelompok pengrawit menggunakan alat tabuh khusus sesuai peran instrumen masing-masing dalam laras Slendro maupun Pelog.',
      culturalFunctions: const [
        'Pengiring upacara adat keraton, sekaten, dan prosesi pernikahan tradisional.',
        'Pengiring pertunjukan Wayang Kulit, Sendratari Ramayana, dan tari klasik.',
        'Sarana pendidikan estetika, kesabaran, dan kebersamaan budaya Nusantara.',
      ],
      craftCaption:
      'Proses penempaan logam perunggu (gangsa) oleh pandai gamelan tradisional.',
    ),
  ];
}