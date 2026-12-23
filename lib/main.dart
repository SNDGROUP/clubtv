import 'package:club_tv/screens/home_screen.dart';
import 'package:club_tv/screens/tv_ao_vivo_screen.dart';
import 'package:club_tv/screens/catalogo_screen.dart';
import 'package:club_tv/screens/detalhe_screen.dart';
import 'package:club_tv/screens/player_screen.dart';
import 'package:club_tv/screens/ajustes_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  runApp(const ClubTvApp());
}

class ClubTvApp extends StatelessWidget {
  const ClubTvApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Club TV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF0EA5E9),
          secondary: Color(0xFF22C55E),
          surface: Color(0xFF0F172A),
          background: Color(0xFF020617),
        ),
        scaffoldBackgroundColor: const Color(0xFF020617),
      ),
      routerConfig: _router,
    );
  }
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/tv-ao-vivo', builder: (context, state) => const TvAoVivoScreen()),
    GoRoute(path: '/catalogo', builder: (context, state) => const CatalogoScreen()),
    GoRoute(path: '/ajustes', builder: (context, state) => const AjustesScreen()),
    GoRoute(
      path: '/detalhe/:id',
      builder: (context, state) => DetalheScreen(id: state.pathParameters['id']!),
    ),
    GoRoute(
      path: '/player/:id',
      builder: (context, state) => PlayerScreen(id: state.pathParameters['id']!),
    ),
  ],
);
