import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/widgets/canal_grid_view.dart';
import 'package:club_tv/widgets/conteudo_grid_view.dart';
import 'package:club_tv/models/canal.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Canal> _canaisDestaque = [
    Canal(
      id: '1',
      nome: 'Notícias Ao Vivo',
      categoria: 'Notícias',
      logoUrl: 'https://via.placeholder.com/300x200/0ea5e9/ffffff?text=Not%C3%ADcias',
      fontes: ['https://example.com/stream1.m3u8'],
      aoVivo: true,
      funcionando: true,
    ),
    Canal(
      id: '2',
      nome: 'Esportes Total',
      categoria: 'Esporte',
      logoUrl: 'https://via.placeholder.com/300x200/22c55e/ffffff?text=Esportes',
      fontes: ['https://example.com/stream2.m3u8'],
      aoVivo: true,
      funcionando: true,
    ),
    Canal(
      id: '3',
      nome: 'Filmes Clássicos',
      categoria: 'Filmes',
      logoUrl: 'https://via.placeholder.com/300x200/f59e0b/ffffff?text=Filmes',
      fontes: ['https://example.com/stream3.m3u8'],
      aoVivo: false,
      funcionando: true,
    ),
    Canal(
      id: '4',
      nome: 'Séries Maratona',
      categoria: 'Séries',
      logoUrl: 'https://via.placeholder.com/300x200/ef4444/ffffff?text=S%C3%A9ries',
      fontes: ['https://example.com/stream4.m3u8'],
      aoVivo: false,
      funcionando: true,
    ),
  ];

  final List<Conteudo> _conteudosDestaque = [
    Conteudo(
      id: 'c1',
      titulo: 'O Senhor dos Anéis',
      tipo: TipoConteudo.filme,
      genero: Genero.acao,
      ano: 2001,
      sinopse:
          'Um hobbit humilde recebe um anel mágico que pode destruir o mundo.',
      posterUrl:
          'https://via.placeholder.com/300x450/0ea5e9/ffffff?text=Senhor+dos+An%C3%A9is',
      emDestaque: true,
    ),
    Conteudo(
      id: 'c2',
      titulo: 'Breaking Bad',
      tipo: TipoConteudo.serie,
      genero: Genero.drama,
      ano: 2008,
      sinopse: 'Um professor de química vira traficante de metanfetamina.',
      posterUrl:
          'https://via.placeholder.com/300x450/22c55e/ffffff?text=Breaking+Bad',
      emDestaque: true,
    ),
    Conteudo(
      id: 'c3',
      titulo: 'Interestelar',
      tipo: TipoConteudo.filme,
      genero: Genero.drama,
      ano: 2014,
      sinopse: 'Exploradores viajam por um buraco de worm para salvar a humanidade.',
      posterUrl:
          'https://via.placeholder.com/300x450/f59e0b/ffffff?text=Interestelar',
      emDestaque: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Club TV',
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 24),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppTheme.textPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppTheme.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Seção de destaques com carrossel horizontal
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Em Destaque',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: Placeholder(),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'TV ao vivo',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: CanalGridView(
              canais: _canaisDestaque,
              onCanalTapped: (canal) {},
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Continue assistindo',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textPrimary,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: ConteudoGridView(
              conteudos: _conteudosDestaque,
              onConteudoTapped: (c) {},
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppTheme.surface,
        selectedItemColor: AppTheme.primary,
        unselectedItemColor: AppTheme.textMuted,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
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
