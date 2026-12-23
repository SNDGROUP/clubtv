import 'package:flutter/material.dart';
import '../widgets/conteudo_grid_view.dart';

class CatalogoScreen extends StatefulWidget {
  const CatalogoScreen({super.key});

  @override
  State<CatalogoScreen> createState() => _CatalogoScreenState();
}

class _CatalogoScreenState extends State<CatalogoScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Catálogo'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                _filtroChip('Filmes', 0),
                const SizedBox(width: 12),
                _filtroChip('Séries', 1),
              ],
            ),
          ),
          Expanded(
            child: ConteudoGridView(
              conteudos: [],
            ),
          ),
        ],
      ),
    );
  }

  Widget _filtroChip(String label, int index) {
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: _selectedIndex == index ? Colors.black : Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
      selected: _selectedIndex == index,
      selectedColor: const Color(0xFF0EA5E9),
      onSelected: (selected) {
        setState(() {
          _selectedIndex = index;
        });
      },
    );
  }
}
