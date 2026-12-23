import 'package:club_tv/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Scaffold base do Club TV com fundo escuro, AppBar consistente
/// e navegação inferior. Usado por todas as telas principais.
class ClubTvScaffold extends StatelessWidget {
  final Widget body;
  final String title;
  final int currentIndex;
  final ValueChanged<int> onIndexChanged;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  const ClubTvScaffold({
    super.key,
    required this.body,
    required this.title,
    required this.currentIndex,
    required this.onIndexChanged,
    this.actions,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        centerTitle: true,
        actions: actions,
      ),
      body: body,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onIndexChanged,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: 'TV ao vivo'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ajustes'),
        ],
      ),
    );
  }
}
