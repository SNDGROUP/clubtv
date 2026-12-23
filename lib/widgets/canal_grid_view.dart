import 'package:flutter/material.dart';
import '../models/canal.dart';

class CanalGridView extends StatelessWidget {
  final List<Canal> canais;
  final VoidCallback? onRefresh;

  const CanalGridView({
    super.key,
    required this.canais,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1 / 1.3,
      ),
      itemCount: canais.length,
      itemBuilder: (context, index) {
        final canal = canais[index];
        return CanalCard(canal: canal);
      },
    );
  }
}
