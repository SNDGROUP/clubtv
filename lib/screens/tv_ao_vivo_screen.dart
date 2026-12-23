import 'package:flutter/material.dart';
import '../widgets/canal_grid_view.dart';

class TvAoVivoScreen extends StatefulWidget {
  const TvAoVivoScreen({super.key});

  @override
  State<TvAoVivoScreen> createState() => _TvAoVivoScreenState();
}

class _TvAoVivoScreenState extends State<TvAoVivoScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('TV ao vivo'),
        centerTitle: true,
      ),
      body: const CanalGridView(
        canais: [],
      ),
    );
  }
}
