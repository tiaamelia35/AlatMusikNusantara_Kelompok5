import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import '../data/dummy_data.dart';
import '../models/user_profile.dart';
import '../theme/nada_theme.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String get _name => UserProfile().name;
  String get _email => UserProfile().email;
  String get _bio => UserProfile().bio;
  Uint8List? get _profileImageBytes => UserProfile().imageBytes;

  final ImagePicker _imagePicker = ImagePicker();

  int get _favoriteCount =>
      DummyData.instruments.where((item) => item.isFavorite).length;

  int get _regionCount =>
      DummyData.instruments.map((item) => item.province).toSet().length;

  @override
  void initState() {
    super.initState();
    _recoverLostImage();
  }

  // Memulihkan foto jika Android menutup aplikasi
  // ketika galeri atau kamera sedang dibuka.
  Future<void> _recoverLostImage() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return;
    }

    try {
      final LostDataResponse response =
      await _imagePicker.retrieveLostData();

      if (!mounted || response.isEmpty) return;

      final files = response.files;

      if (files != null && files.isNotEmpty) {
        await _updateProfileImage(files.first);
      } else if (response.exception != null) {
        debugPrint(
          'Gagal memulihkan foto: ${response.exception}',
        );
      }
    } catch (e) {
      debugPrint('Recovery foto: $e');
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  // Menyimpan hasil foto sebagai bytes agar bisa ditampilkan
  // dengan Image.memory, termasuk saat aplikasi dijalankan di Web.
  Future<void> _updateProfileImage(XFile image) async {
    try {
      final Uint8List bytes = await image.readAsBytes();

      if (bytes.isEmpty) {
        _showMessage('Foto tidak dapat dibaca.');
        return;
      }

      if (!mounted) return;

      setState(() {
        UserProfile().imageBytes = bytes;
      });
      UserProfile().notifyProfileChanged();

      _showMessage('Foto profil berhasil diperbarui.');
    } catch (e) {
      debugPrint('Gagal membaca foto: $e');
      _showMessage('Foto gagal dimuat. Silakan coba lagi.');
    }
  }

  // Mengambil foto dari kamera atau galeri.
  Future<void> _pickProfileImage(ImageSource source) async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );

      // Pengguna menekan tombol batal.
      if (image == null) return;

      await _updateProfileImage(image);
    } on PlatformException catch (e) {
      debugPrint('Image picker error: ${e.code} - ${e.message}');

      switch (e.code) {
        case 'camera_access_denied':
          _showMessage('Akses kamera ditolak. Periksa izin kamera.');
          break;
        case 'photo_access_denied':
        case 'photo_access_denied_limited':
          _showMessage('Akses galeri ditolak. Periksa izin foto.');
          break;
        case 'no_available_camera':
          _showMessage('Kamera tidak ditemukan pada perangkat.');
          break;
        default:
          _showMessage('Tidak dapat membuka foto. Coba lagi.');
      }
    } on MissingPluginException catch (e) {
      debugPrint('Image picker belum terdaftar: $e');
      _showMessage(
        'Fitur foto belum siap. Jalankan ulang aplikasi.',
      );
    } catch (e) {
      debugPrint('Kesalahan memilih foto: $e');
      _showMessage('Terjadi kesalahan saat memilih foto.');
    }
  }

  // Pilihan kamera, galeri, dan hapus foto.
  Future<void> _showPhotoOptions() async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: NadaColors.canvas,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(NadaRadius.sheetTop),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: NadaColors.surfaceOutline,
                    borderRadius: BorderRadius.circular(
                      NadaRadius.pill,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Foto Profil',
                  style: Theme.of(sheetContext).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),

                _PhotoOptionTile(
                  icon: Icons.camera_alt_outlined,
                  title: 'Ambil Foto',
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _pickProfileImage(ImageSource.camera);
                  },
                ),

                _PhotoOptionTile(
                  icon: Icons.photo_library_outlined,
                  title: 'Pilih dari Galeri',
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _pickProfileImage(ImageSource.gallery);
                  },
                ),

                if (_profileImageBytes != null)
                  _PhotoOptionTile(
                    icon: Icons.delete_outline_rounded,
                    title: 'Hapus Foto',
                    color: NadaColors.error,
                    onTap: () {
                      setState(() {
                        UserProfile().imageBytes = null;
                      });
                      UserProfile().notifyProfileChanged();

                      Navigator.pop(sheetContext);
                      _showMessage('Foto profil berhasil dihapus.');
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Dialog edit profil.
  Future<void> _showEditProfileDialog() async {
    final nameController = TextEditingController(text: _name);
    final emailController = TextEditingController(text: _email);
    final bioController = TextEditingController(text: _bio);

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(NadaRadius.card),
          ),
          title: Text(
            'Edit Profil',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    prefixIcon: Icon(Icons.person_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.mail_outline_rounded),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: bioController,
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'Bio',
                    prefixIcon: Icon(Icons.edit_note_rounded),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: NadaColors.primary,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                final newName = nameController.text.trim();
                final newEmail = emailController.text.trim();

                if (newName.isEmpty) {
                  _showMessage('Nama tidak boleh kosong.');
                  return;
                }

                if (newEmail.isNotEmpty &&
                    !newEmail.contains('@')) {
                  _showMessage('Format email tidak valid.');
                  return;
                }

                setState(() {
                  UserProfile().name = newName;
                  UserProfile().email = newEmail;
                  UserProfile().bio = bioController.text.trim();
                });
                UserProfile().notifyProfileChanged();

                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    nameController.dispose();
    emailController.dispose();
    bioController.dispose();
  }



  @override
  Widget build(BuildContext context) {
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

              Text(
                'Profil Saya',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 25,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                'Atur informasi dan foto profil.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: NadaColors.textMuted,
                ),
              ),

              const SizedBox(height: 18),

              _buildProfileCard(),

              const SizedBox(height: 16),

              _buildAboutCard(),

              const SizedBox(height: 20),

              // Tombol Keluar / Logout
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: _showLogoutConfirmDialog,
                  icon: const Icon(Icons.logout_rounded, size: 19),
                  label: const Text(
                    'Keluar',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: NadaColors.error,
                    side: const BorderSide(color: NadaColors.error, width: 1.2),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(NadaRadius.pill),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showLogoutConfirmDialog() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Konfirmasi Keluar',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        content: const Text(
          'Apakah Anda yakin ingin keluar dari akun Anda?',
          style: TextStyle(fontSize: 13, color: NadaColors.textBody),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: NadaColors.error,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
        (route) => false,
      );
    }
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: NadaColors.primary,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: NadaColors.primary.withValues(alpha: 0.18),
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
              'Profil',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: NadaColors.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(color: NadaColors.surfaceOutline),
        boxShadow: NadaShadows.warmAmbient,
      ),
      child: Column(
        children: [
          _buildAvatar(),

          const SizedBox(height: 14),

          Text(
            _name,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            _email.isEmpty ? 'Email belum ditambahkan' : _email,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: NadaColors.textMuted,
            ),
          ),

          if (_bio.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              _bio,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: NadaColors.textBody,
              ),
            ),
          ],

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: NadaColors.surfaceTranslucent,
              borderRadius: BorderRadius.circular(NadaRadius.md),
              border: Border.all(color: NadaColors.surfaceOutline),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _StatItem(
                    number: '${DummyData.instruments.length}',
                    label: 'Instrumen',
                  ),
                ),
                Container(
                  width: 1,
                  height: 34,
                  color: NadaColors.surfaceOutline,
                ),
                Expanded(
                  child: _StatItem(
                    number: '$_favoriteCount',
                    label: 'Favorit',
                  ),
                ),
                Container(
                  width: 1,
                  height: 34,
                  color: NadaColors.surfaceOutline,
                ),
                Expanded(
                  child: _StatItem(
                    number: '$_regionCount',
                    label: 'Daerah',
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _showEditProfileDialog,
              icon: const Icon(Icons.edit_outlined, size: 18),
              label: const Text('Edit Profil'),
              style: FilledButton.styleFrom(
                backgroundColor: NadaColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(NadaRadius.pill),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Tampilan foto profil.
  Widget _buildAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: NadaColors.tertiaryGold,
              width: 2,
            ),
          ),
          child: GestureDetector(
            onTap: _showPhotoOptions,
            child: ClipOval(
              child: SizedBox(
                width: 104,
                height: 104,
                child: _profileImageBytes == null
                    ? Container(
                  color: NadaColors.surfaceTranslucent,
                  child: const Icon(
                    Icons.person_rounded,
                    size: 58,
                    color: NadaColors.primary,
                  ),
                )
                    : Image.memory(
                  _profileImageBytes!,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: NadaColors.surfaceTranslucent,
                      child: const Icon(
                        Icons.person_rounded,
                        size: 58,
                        color: NadaColors.primary,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),

        Positioned(
          right: 0,
          bottom: 0,
          child: Material(
            color: NadaColors.primary,
            shape: const CircleBorder(),
            child: InkWell(
              onTap: _showPhotoOptions,
              customBorder: const CircleBorder(),
              child: const Padding(
                padding: EdgeInsets.all(9),
                child: Icon(
                  Icons.camera_alt_rounded,
                  color: Colors.white,
                  size: 17,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: NadaColors.surfaceCard,
        borderRadius: BorderRadius.circular(NadaRadius.card),
        border: Border.all(color: NadaColors.surfaceOutline),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: NadaColors.primarySoft,
              borderRadius: BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.music_note_rounded,
              color: NadaColors.primary,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nada Nusantara',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Informasi alat musik tradisional dari berbagai daerah di Indonesia.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: NadaColors.textMuted,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Pilihan kamera dan galeri.
class _PhotoOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _PhotoOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.color = NadaColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: onTap,
    );
  }
}

// Statistik profil.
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
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: NadaColors.primaryDeep,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: NadaColors.textMuted,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
