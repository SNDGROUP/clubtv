import 'package:flutter/material.dart';
import '../models/conteudo.dart';

class ConteudoGridView extends StatelessWidget {
  final List<Conteudo> conteudos;
  final VoidCallback? onRefresh;

  const ConteudoGridView({
    super.key,
    required this.conteudos,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.66,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: conteudos.length,
      itemBuilder: (context, index) {
        final c = conteudos[index];
        return PosterCard(conteudo: c);
      },
    );
  }
}
