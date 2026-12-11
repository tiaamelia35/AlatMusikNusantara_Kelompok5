import 'package:flutter/material.dart';
import 'data/dummy_data.dart';
import 'screens/favorite_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'theme/nada_theme.dart';
import 'screens/login_screen.dart';

void main() {
  // Menandai 4 instrumen awal sebagai favorit sesuai desain UI
  for (final item in DummyData.instruments) {
    if (['Sasando', 'Angklung', 'Sampe', 'Gamelan'].contains(item.name)) {
      item.isFavorite = true;
    }
  }

  runApp(const NadaNusantaraApp());
}

class NadaNusantaraApp extends StatelessWidget {
  const NadaNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nada Nusantara',
      debugShowCheckedModeBanner: false,
      theme: NadaTheme.light(),
      home: const LoginScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  void _goToProfile() {
    setState(() {
      _currentIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeScreen(
        onProfileTap: _goToProfile,
      ),
      SearchScreen(
        onProfileTap: _goToProfile,
      ),
      FavoriteScreen(
        onExploreTap: () {
          setState(() {
            _currentIndex = 0;
          });
        },
        onFavoriteChanged: () {
          setState(() {});
        },
        onProfileTap: _goToProfile,
      ),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: NadaColors.surfaceOutline, width: 1),
          ),
        ),
        child: NavigationBarTheme(
          data: NavigationBarThemeData(
            backgroundColor: Colors.white,
            indicatorColor: const Color(0xFFBCEECF),
            labelTextStyle: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: NadaColors.primaryDeep,
                );
              }
              return const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: NadaColors.textBody,
              );
            }),
          ),
          child: NavigationBar(
            height: 70,
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined, color: NadaColors.textBody),
                selectedIcon: Icon(Icons.home_rounded, color: NadaColors.primaryDeep),
                label: 'Beranda',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_rounded, color: NadaColors.textBody),
                selectedIcon: Icon(Icons.search_rounded, color: NadaColors.primaryDeep),
                label: 'Cari',
              ),
              NavigationDestination(
                icon: Icon(Icons.favorite_border_rounded, color: NadaColors.textBody),
                selectedIcon: Icon(Icons.favorite_rounded, color: NadaColors.primaryDeep),
                label: 'Favorit',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outline_rounded, color: NadaColors.textBody),
                selectedIcon: Icon(Icons.person_rounded, color: NadaColors.primaryDeep),
                label: 'Profil',
              ),
            ],
          ),
        ),
      ),
    );
  }
}