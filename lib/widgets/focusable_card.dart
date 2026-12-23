import 'package:club_tv/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Card com foco visual para navegação por controle remoto (Android TV / Smart TV).
/// Ao receber foco, exibe borda brilhante neon e sombra elevada.
class FocusableCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onFocused;
  final VoidCallback? onUnfocused;
  final VoidCallback? onPressed;
  final bool autofocus;

  const FocusableCard({
    super.key,
    required this.child,
    this.onFocused,
    this.onUnfocused,
    this.onPressed,
    this.autofocus = false,
  });

  @override
  State<FocusableCard> createState() => _FocusableCardState();
}

class _FocusableCardState extends State<FocusableCard> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return FocusableActionDetector(
      autofocus: widget.autofocus,
      onFocusChange: (hasFocus) {
        setState(() => _hasFocus = hasFocus);
        if (hasFocus) {
          widget.onFocused?.call();
        } else {
          widget.onUnfocused?.call();
        }
      },
      onKeyEvent: (_, event) {
        if (event.isKeyPressed(LogicalKeyboardButton.select) ||
            event.isKeyPressed(LogicalKeyboardButton.enter)) {
          widget.onPressed?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          border: Border.all(
            color: _hasFocus ? AppTheme.primary : Colors.transparent,
            width: _hasFocus ? 2 : 0,
          ),
          boxShadow: _hasFocus
              ? [
                  BoxShadow(
                    color: AppTheme.primary.withOpacity(0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTheme.cardRadius),
          child: widget.child,
        ),
      ),
    );
  }
}
