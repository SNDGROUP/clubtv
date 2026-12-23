import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/widgets/canal_grid_view.dart';
import 'package:club_tv/models/canal.dart';
import 'package:flutter/material.dart';

class TvAoVivoScreen extends StatefulWidget {
  const TvAoVivoScreen({super.key});

  @override
  State<TvAoVivoScreen> createState() => _TvAoVivoScreenState();
}

class _TvAoVivoScreenState extends State<TvAoVivoScreen> {
  final List<Canal> _canais = [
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
    Canal(
      id: '5',
      nome: 'Documentários',
      categoria: 'Documentário',
      logoUrl: 'https://via.placeholder.com/300x200/8b5cf6/ffffff?text=Docs',
      fontes: ['https://example.com/stream5.m3u8'],
      aoVivo: false,
      funcionando: true,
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
          'TV ao vivo',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppTheme.textPrimary),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: AppTheme.textPrimary),
            onPressed: () {},
          ),
        ],
      ),
      body: CanalGridView(
        canais: _canais,
        onCanalTapped: (canal) {},
      ),
    );
  }
}
