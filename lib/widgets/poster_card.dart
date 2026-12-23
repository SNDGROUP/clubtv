import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';

/// Card de pôster para o catálogo com efeito glassmorphism e brilho neon no foco.
class PosterCard extends StatefulWidget {
  final Conteudo conteudo;
  final VoidCallback? onTap;
  final bool autofocus;

  const PosterCard({
    super.key,
    required this.conteudo,
    this.onTap,
    this.autofocus = false,
  });

  @override
  State<PosterCard> createState() => _PosterCardState();
}

class _PosterCardState extends State<PosterCard> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      autofocus: widget.autofocus,
      onFocusChange: (hasFocus) => setState(() => _hasFocus = hasFocus),
      onKeyEvent: (_, event) {
        if (event.isKeyPressed(LogicalKeyboardButton.select) ||
            event.isKeyPressed(LogicalKeyboardButton.enter)) {
          widget.onTap?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()..scale(_hasFocus ? 1.05 : 1.0),
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(
            color: _hasFocus ? AppTheme.primary : Colors.transparent,
            width: _hasFocus ? 2 : 0,
          ),
          boxShadow: _hasFocus
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.5),
                    blurRadius: 24,
                    spreadRadius: 2,
                    offset: const Offset(0, 0),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 16,
                    offset: const Offset(0, 8),
                  ),
                ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagem do pôster com gradiente escuro na parte inferior
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppTheme.cardRadius),
                    ),
                    child: Image.network(
                      widget.conteudo.posterUrl,
                      width: double.infinity,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stack) {
                        return Container(
                          width: double.infinity,
                          height: 220,
                          color: AppTheme.surfaceElevated,
                          child: const Center(
                            child: Icon(
                              Icons.movie,
                              color: AppTheme.textMuted,
                              size: 48,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Gradiente escuro para destacar o título
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            AppTheme.background.withOpacity(0.9),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Etiqueta de gênero
                  if (widget.conteudo.tipo != null)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppTheme.primary.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          _tipoLabel(widget.conteudo.tipo),
                          style: const TextStyle(
                            color: AppTheme.primary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              // Título e ano
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.conteudo.titulo,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '${widget.conteudo.ano}',
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        if (widget.conteudo.duracaoMinutos > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppTheme.textMuted,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '${widget.conteudo.duracaoMinutos} min',
                            style: TextStyle(
                              color: AppTheme.textSecondary,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  String _tipoLabel(TipoConteudo? tipo) {
    switch (tipo) {
      case TipoConteudo.filme:
        return 'FILME';
      case TipoConteudo.serie:
        return 'SÉRIE';
      case null:
        return '';
    }
  }
}
