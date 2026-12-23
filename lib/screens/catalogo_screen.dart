import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/widgets/conteudo_grid_view.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  int _selectedIndex = 0;

  final List<Conteudo> _filmes = [
    Conteudo(
      id: 'f1',
      titulo: 'O Senhor dos Anéis',
      tipo: TipoConteudo.filme,
      genero: Genero.acao,
      ano: 2001,
      sinopse: 'Um hobbit humilde recebe um anel mágico.',
      posterUrl: 'https://via.placeholder.com/300x450/0ea5e9/ffffff?text=Senhor+dos+An%C3%A9is',
      emDestaque: true,
    ),
    Conteudo(
      id: 'f2',
      titulo: 'Interestelar',
      tipo: TipoConteudo.filme,
      genero: Genero.drama,
      ano: 2014,
      sinopse: 'Exploradores viajam por um buraco de worm.',
      posterUrl: 'https://via.placeholder.com/300x450/22c55e/ffffff?text=Interestelar',
      emDestaque: true,
    ),
    Conteudo(
      id: 'f3',
      titulo: 'Matrix',
      tipo: TipoConteudo.filme,
      genero: Genero.acao,
      ano: 1999,
      sinopse: 'A realidade é uma simulação.',
      posterUrl: 'https://via.placeholder.com/300x450/f59e0b/ffffff?text=Matrix',
      emDestaque: false,
    ),
  ];

  final List<Conteudo> _series = [
    Conteudo(
      id: 's1',
      titulo: 'Breaking Bad',
      tipo: TipoConteudo.serie,
      genero: Genero.drama,
      ano: 2008,
      sinopse: 'Professor de química vira traficante.',
      posterUrl: 'https://via.placeholder.com/300x450/ef4444/ffffff?text=Breaking+Bad',
      emDestaque: true,
    ),
    Conteudo(
      id: 's2',
      titulo: 'Stranger Things',
      tipo: TipoConteudo.serie,
      genero: Genero.terror,
      ano: 2016,
      sinopse: 'Crianças enfrentam monstros de outra dimensão.',
      posterUrl: 'https://via.placeholder.com/300x450/8b5cf6/ffffff?text=Stranger+Things',
      emDestaque: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final conteudos = _selectedIndex == 0 ? _filmes : _series;

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Catálogo',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _filtroChip('Filmes', 0),
                const SizedBox(width: 12),
                _filtroChip('Séries', 1),
              ],
            ),
          ),
          Expanded(
            child: ConteudoGridView(
              conteudos: conteudos,
              onConteudoTapped: (c) {},
            ),
          ),
        ],
      ),
    );
  }

  Widget _filtroChip(String label, int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : AppTheme.surfaceElevated,
          borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.textMuted.withOpacity(0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
