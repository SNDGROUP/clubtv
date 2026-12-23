import 'package:club_tv/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Card cinematográfico com glassmorphism, brilho neon no foco e
/// transição suave ao ser pressionado. Ideal para catálogo e TV ao vivo.
class CinematicCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool selected;
  final bool autofocus;

  const CinematicCard({
    super.key,
    required this.child,
    this.onTap,
    this.selected = false,
    this.autofocus = false,
  });

  @override
  State<CinematicCard> createState() => _CinematicCardState();
}

class _CinematicCardState extends State<CinematicCard> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      autofocus: widget.autofocus,
      onFocusChange: (hasFocus) {
        setState(() => _hasFocus = hasFocus);
      },
      onKeyEvent: (_, event) {
        if (event.isKeyPressed(LogicalKeyboardButton.select) ||
            event.isKeyPressed(LogicalKeyboardButton.enter)) {
          if (widget.onTap != null) {
            widget.onTap!();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.selected
                ? [
                    AppTheme.primary.withOpacity(0.2),
                    AppTheme.secondary.withOpacity(0.1),
                  ]
                : [
                    AppTheme.surface,
                    AppTheme.surfaceElevated,
                  ],
          ),
          border: Border.all(
            color: _hasFocus || widget.selected
                ? AppTheme.primary.withOpacity(0.6)
                : Colors.transparent,
            width: (_hasFocus || widget.selected) ? 2 : 0,
          ),
          boxShadow: (_hasFocus || widget.selected)
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 0),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.5),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: GestureDetector(
            onTap: widget.onTap,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
