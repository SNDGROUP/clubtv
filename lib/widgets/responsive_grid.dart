import 'package:flutter/material.dart';

/// Grid responsivo que ajusta o número de colunas conforme a largura da tela.
/// Otimizado para mobile (2 colunas), tablet (4) e TV/desktop (6+).
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double childAspectRatio;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final EdgeInsetsGeometry padding;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.childAspectRatio = 0.72,
    this.crossAxisSpacing = 12,
    this.mainAxisSpacing = 16,
    this.padding = const EdgeInsets.all(16),
  });

  int _getCrossAxisCount(BuildContext context) {
    final largura = MediaQuery.of(context).size.width;
    if (largura >= 1200) return 6;
    if (largura >= 800) return 4;
    if (largura >= 600) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: padding,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: _getCrossAxisCount(context),
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: crossAxisSpacing,
        mainAxisSpacing: mainAxisSpacing,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}
