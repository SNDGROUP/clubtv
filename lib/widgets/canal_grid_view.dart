import 'package:club_tv/theme/app_theme.dart';
import 'package:club_tv/models/canal.dart';
import 'package:flutter/material.dart';

/// Grid responsivo de canais com suporte a controle remoto (foco).
class CanalGridView extends StatelessWidget {
  final List<Canal> canais;
  final VoidCallback? onRefresh;
  final ValueChanged<Canal>? onCanalTapped;

  const CanalGridView({
    super.key,
    required this.canais,
    this.onRefresh,
    this.onCanalTapped,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh != null ? () async => onRefresh!() : () async {},
      color: AppTheme.primary,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          childAspectRatio: 0.72,
          crossAxisSpacing: 12,
          mainAxisSpacing: 16,
        ),
        itemCount: canais.length,
        itemBuilder: (context, index) {
          final canal = canais[index];
          return CanalCard(
            canal: canal,
            autofocus: index == 0,
            onTap: () => onCanalTapped?.call(canal),
          );
        },
      ),
    );
  }
}
