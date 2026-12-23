import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/canal.dart';
import 'package:flutter/material.dart';

/// Card de canal ao vivo com indicador de status (ao vivo/offline),
/// múltiplas fontes e foco para controle remoto.
class CanalCard extends StatefulWidget {
  final Canal canal;
  final VoidCallback? onTap;
  final bool autofocus;

  const CanalCard({
    super.key,
    required this.canal,
    this.onTap,
    this.autofocus = false,
  });

  @override
  State<CanalCard> createState() => _CanalCardState();
}

class _CanalCardState extends State<CanalCard> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    final isOnline = widget.canal.funcionando;
    final isLive = widget.canal.aoVivo;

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
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(
            color: _hasFocus
                ? AppTheme.primary
                : (isLive ? AppTheme.secondary : Colors.transparent),
            width: _hasFocus || isLive ? 2 : 0,
          ),
          boxShadow: _hasFocus || isLive
              ? [
                  BoxShadow(
                    color: (_hasFocus
                            ? AppTheme.primary
                            : AppTheme.secondary)
                        .withOpacity(0.5),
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
              // Imagem/capa do canal com indicador ao vivo
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppTheme.cardRadius),
                    ),
                    child: widget.canal.logoUrl.isNotEmpty
                        ? Image.network(
                            widget.canal.logoUrl,
                            width: double.infinity,
                            height: 150,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stack) {
                              return Container(
                                width: double.infinity,
                                height: 150,
                                color: AppTheme.surfaceElevated,
                                child: const Center(
                                  child: Icon(
                                    Icons.tv,
                                    color: AppTheme.textMuted,
                                    size: 48,
                                  ),
                                ),
                              );
                            },
                          )
                        : Container(
                            width: double.infinity,
                            height: 150,
                            color: AppTheme.surfaceElevated,
                            child: const Center(
                              child: Icon(
                                Icons.tv,
                                color: AppTheme.textMuted,
                                size: 48,
                              ),
                            ),
                          ),
                  ),
                  // Indicador "AO VIVO" pulsante
                  if (isLive)
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.danger.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              'AO VIVO',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  // Indicador de fonte falha
                  if (!isOnline)
                    Positioned(
                      bottom: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.wifi_off,
                              color: AppTheme.danger,
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Fora do ar',
                              style: TextStyle(
                                color: AppTheme.danger,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              // Título e categoria
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.canal.nome,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 4,
                          decoration: BoxDecoration(
                            color: isOnline
                                ? AppTheme.secondary
                                : AppTheme.danger,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          widget.canal.categoria,
                          style: TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                        if (widget.canal.programaAtual != null &&
                            widget.canal.programaAtual!.isNotEmpty) ...[
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              '▶ ${widget.canal.programaAtual}',
                              style: const TextStyle(
                                color: AppTheme.primary,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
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
}
