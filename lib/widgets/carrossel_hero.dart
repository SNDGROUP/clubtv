import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';

/// Carrossel hero com efeito parallax e destaque visual para conteúdos em destaque.
class CarrosselHero extends StatefulWidget {
  final List<Conteudo> conteudos;
  final ValueChanged<Conteudo>? onConteudoTapped;

  const CarrosselHero({super.key, required this.conteudos, this.onConteudoTapped});

  @override
  State<CarrosselHero> createState() => _CarrosselHeroState();
}

class _CarrosselHeroState extends State<CarrosselHero> {
  int _indiceAtual = 0;
  final PageController _pageController = PageController(viewportFraction: 0.85);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _indiceAtual = i),
            itemCount: widget.conteudos.length,
            itemBuilder: (context, index) {
              final c = widget.conteudos[index];
              final ativo = index == _indiceAtual;
              return AnimatedScale(
                scale: ativo ? 1.05 : 1.0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                child: GestureDetector(
                  onTap: () => widget.onConteudoTapped?.call(c),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primary.withOpacity(ativo ? 0.6 : 0.2),
                          blurRadius: ativo ? 30 : 12,
                          spreadRadius: ativo ? 4 : 0,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.network(
                            c.backdropUrl ?? c.posterUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppTheme.surfaceElevated,
                              child: const Center(
                                child: Icon(Icons.movie, color: AppTheme.textMuted, size: 60),
                              ),
                            ),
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
                          Positioned(
                            bottom: 16,
                            left: 16,
                            right: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    _chip(c.ano.toString(), Colors.grey),
                                    const SizedBox(width: 8),
                                    _chip(c.tipo == TipoConteudo.filme ? 'Filme' : 'Série', AppTheme.primary),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  c.titulo,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 8,
                                        color: Colors.black,
                                        offset: Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  c.sinopse,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.white70,
                                    height: 1.3,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // Indicadores de página
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.conteudos.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _indiceAtual == index ? 24 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _indiceAtual == index ? AppTheme.primary : AppTheme.textMuted.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip(String texto, Color cor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: cor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: cor.withOpacity(0.5)),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 11,
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
