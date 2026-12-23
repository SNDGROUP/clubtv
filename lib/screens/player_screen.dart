import 'package:flutter/material.dart';

class PlayerScreen extends StatelessWidget {
  final String id;

  const PlayerScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('Reproduzir'),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.play_circle, size: 100, color: Colors.blueGrey),
            SizedBox(height: 16),
            Text('Player em construção', style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}
