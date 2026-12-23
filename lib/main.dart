import 'package:club_tv/screens/home_screen.dart';
import 'package:club_tv/screens/tv_ao_vivo_screen.dart';
import 'package:club_tv/screens/catalogo_screen.dart';
import 'package:club_tv/screens/detalhe_screen.dart';
import 'package:club_tv/screens/player_screen.dart';
import 'package:club_tv/screens/ajustes_screen.dart';
import 'package:club_tv/theme/app_theme.dart';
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
      theme: AppTheme.darkTheme(),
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
      path: '/detalhe',
      builder: (context, state) {
        final url = state.uri.queryParameters['url'] ?? '';
        final titulo = state.uri.queryParameters['titulo'] ?? 'Conteúdo';
        if (url.isEmpty) {
          return const Scaffold(
            body: Center(child: Text('Conteúdo não encontrado')),
          );
        }
        return PlayerScreen(url: url, titulo: titulo);
      },
    ),
    GoRoute(
      path: '/player',
      builder: (context, state) {
        final url = state.uri.queryParameters['url'] ?? '';
        final titulo = state.uri.queryParameters['titulo'] ?? 'Reproduzir';
        if (url.isEmpty) {
          return const Scaffold(
            body: Center(child: Text('Nenhuma URL de vídeo informada')),
          );
        }
        return PlayerScreen(url: url, titulo: titulo);
      },
    ),
  ],
);
