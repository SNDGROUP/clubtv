import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/conteudo.dart';
import 'package:flutter/material.dart';

/// Grid de conteúdos (filmes/séries) com pôsteres e foco para controle remoto.
class ConteudoGridView extends StatelessWidget {
  final List<Conteudo> conteudos;
  final ValueChanged<Conteudo>? onConteudoTapped;
  final bool autofocusFirst;

  const ConteudoGridView({
    super.key,
    required this.conteudos,
    this.onConteudoTapped,
    this.autofocusFirst = true,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.66,
        crossAxisSpacing: 12,
        mainAxisSpacing: 16,
      ),
      itemCount: conteudos.length,
      itemBuilder: (context, index) {
        final c = conteudos[index];
        return PosterCard(
          conteudo: c,
          autofocus: index == 0 && autofocusFirst,
          onTap: () => onConteudoTapped?.call(c),
        );
      },
    );
  }
}
