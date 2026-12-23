import 'package:flutter/material.dart';
import '../models/canal.dart';

class CanalCard extends StatelessWidget {
  final Canal canal;
  final VoidCallback? onTap;

  const CanalCard({super.key, required this.canal, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[850],
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                child: canal.logoUrl.isNotEmpty
                    ? Image.network(
                        canal.logoUrl,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stack) {
                          return Container(
                            color: Colors.grey[900],
                            child: const Icon(Icons.tv, color: Colors.white54),
                          );
                        },
                      )
                    : Container(
                        color: Colors.grey[900],
                        child: const Icon(Icons.tv, color: Colors.white54),
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                canal.nome,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (canal.categoria.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  canal.categoria,
                  style: TextStyle(color: Colors.grey[500], fontSize: 11),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
