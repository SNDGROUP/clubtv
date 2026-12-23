import 'package:flutter/material.dart';

/// Widget para hero animation compartilhada entre telas.
/// Use o mesmo [tag] no Hero de origem e destino.
class SharedHero extends StatelessWidget {
  final String tag;
  final Widget child;

  const SharedHero({
    super.key,
    required this.tag,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: tag,
      child: child,
    );
  }
}

/// Página de transição com fade suave entre telas.
class PageFadeTransition extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const PageFadeTransition({
    super.key,
    required this.child,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: child,
    );
  }
}

/// Página de transição com slide da direita para a esquerda.
class PageSlideTransition extends StatelessWidget {
  final Widget child;
  final Animation<double> animation;

  const PageSlideTransition({
    super.key,
    required this.child,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      )),
      child: child,
    );
  }
}
