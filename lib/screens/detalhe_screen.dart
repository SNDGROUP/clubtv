import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DetalheScreen extends StatelessWidget {
  final Conteudo conteudo;

  const DetalheScreen({super.key, required this.conteudo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: AppTheme.background,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  conteudo.backdropUrl != null && conteudo.backdropUrl!.isNotEmpty
                      ? Image.network(
                          conteudo.backdropUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: AppTheme.surfaceElevated,
                            child: const Center(child: Icon(Icons.movie, size: 80, color: AppTheme.textMuted)),
                          ),
                        )
                      : Container(
                          color: AppTheme.surfaceElevated,
                          child: const Center(child: Icon(Icons.movie, size: 80, color: AppTheme.textMuted)),
                        ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          AppTheme.background.withOpacity(0.95),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _chip(conteudo.ano.toString(), Colors.grey),
                      const SizedBox(width: 8),
                      _chip(conteudo.tipo == TipoConteudo.filme ? 'Filme' : 'Série', const Color(0xFF0EA5E9)),
                      const SizedBox(width: 8),
                      if (conteudo.duracaoMinutos > 0)
                        _chip('${conteudo.duracaoMinutos} min', Colors.grey),
                      const SizedBox(width: 8),
                      _chip('14 anos', Colors.red),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    conteudo.titulo,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    conteudo.sinopse,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.textSecondary,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Elenco',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 100,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: conteudo.elenco.length,
                      itemBuilder: (context, index) {
                        final ator = conteudo.elenco[index];
                        return Container(
                          width: 70,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            color: AppTheme.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppTheme.textMuted.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: AppTheme.primary.withOpacity(0.2),
                                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                                ),
                                child: const Icon(Icons.person, color: AppTheme.primary, size: 30),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                ator,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textSecondary,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.go('/player?url=${Uri.encodeComponent(conteudo.posterUrl)}&title=${Uri.encodeComponent(conteudo.titulo)}');
                      },
                      icon: const Icon(Icons.play_circle, size: 32),
                      label: const Text(
                        'Assistir agora',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
                        ),
                        elevation: 8,
                        shadowColor: AppTheme.primary.withOpacity(0.6),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String texto, Color cor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: cor.withOpacity(0.5)),
      ),
      child: Text(
        texto,
        style: TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
