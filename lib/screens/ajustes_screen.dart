import 'package:club_tv/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AjustesScreen extends StatefulWidget {
  const AjustesScreen({super.key});

  @override
  State<AjustesScreen> createState() => _AjustesScreenState();
}

class _AjustesScreenState extends State<AjustesScreen> {
  bool _notificacoesAtivas = true;
  bool _pictureInPicture = true;
  bool _qualidadeAlta = true;
  bool _modoEscuro = true;
  String _qualidadeVideo = 'Alta (1080p)';
  String _idioma = 'Português';

  @override
  void initState() {
    super.initState();
    _carregarPreferencias();
  }

  Future<void> _carregarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _notificacoesAtivas = prefs.getBool('notificacoes') ?? true;
      _pictureInPicture = prefs.getBool('pictureInPicture') ?? true;
      _qualidadeAlta = prefs.getBool('qualidadeAlta') ?? true;
      _modoEscuro = prefs.getBool('modoEscuro') ?? true;
      _qualidadeVideo = prefs.getString('qualidadeVideo') ?? 'Alta (1080p)';
      _idioma = prefs.getString('idioma') ?? 'Português';
    });
  }

  Future<void> _salvarPreferencias() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notificacoes', _notificacoesAtivas);
    await prefs.setBool('pictureInPicture', _pictureInPicture);
    await prefs.setBool('qualidadeAlta', _qualidadeAlta);
    await prefs.setBool('modoEscuro', _modoEscuro);
    await prefs.setString('qualidadeVideo', _qualidadeVideo);
    await prefs.setString('idioma', _idioma);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Ajustes',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 22),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _sectionTitle('Aparência'),
          _opcaoToggle(
            titulo: 'Modo escuro',
            subtitulo: 'Interface com tema neon escuro',
            valor: _modoEscuro,
            onChanged: (v) => setState(() => _modoEscuro = v),
          ),
          const SizedBox(height: 24),
          _sectionTitle('Reprodução'),
          _opcaoToggle(
            titulo: 'Qualidade alta',
            subtitulo: 'Reproduzir em 1080p quando disponível',
            valor: _qualidadeAlta,
            onChanged: (v) => setState(() => _qualidadeAlta = v),
          ),
          _opcaoToggle(
            titulo: 'Picture-in-Picture',
            subtitulo: 'Assistir enquanto usa outros apps',
            valor: _pictureInPicture,
            onChanged: (v) => setState(() => _pictureInPicture = v),
          ),
          const SizedBox(height: 24),
          _sectionTitle('Qualidade de vídeo'),
          _dropdown(
            valor: _qualidadeVideo,
            itens: const ['Alta (1080p)', 'Média (720p)', 'Baixa (480p)'],
            onChanged: (v) => setState(() => _qualidadeVideo = v!),
          ),
          const SizedBox(height: 24),
          _sectionTitle('Idioma'),
          _dropdown(
            valor: _idioma,
            itens: const ['Português', 'Inglês', 'Espanhol'],
            onChanged: (v) => setState(() => _idioma = v!),
          ),
          const SizedBox(height: 24),
          _sectionTitle('Notificações'),
          _opcaoToggle(
            titulo: 'Notificações push',
            subtitulo: 'Receber alertas de novos conteúdos',
            valor: _notificacoesAtivas,
            onChanged: (v) => setState(() => _notificacoesAtivas = v),
          ),
          const SizedBox(height: 40),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () async {
                await _salvarPreferencias();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Preferências salvas'),
                      backgroundColor: AppTheme.primary,
                    ),
                  );
                }
              },
              icon: const Icon(Icons.save, color: AppTheme.primary),
              label: const Text(
                'Salvar preferências',
                style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primary),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppTheme.primary),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.info, color: AppTheme.textSecondary),
              label: const Text(
                'Sobre o Club TV',
                style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textSecondary),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppTheme.textMuted),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String texto) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppTheme.textPrimary,
        ),
      ),
    );
  }

  Widget _opcaoToggle({
    required String titulo,
    required String subtitulo,
    required bool valor,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: ListTile(
        title: Text(
          titulo,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitulo,
          style: TextStyle(
            color: AppTheme.textSecondary,
            fontSize: 13,
          ),
        ),
        trailing: Switch(
          value: valor,
          onChanged: onChanged,
          activeColor: AppTheme.primary,
        ),
      ),
    );
  }

  Widget _dropdown({
    required String valor,
    required List<String> itens,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.widgetRadius),
        border: Border.all(color: AppTheme.borderColor),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: valor,
          isExpanded: true,
          dropdownColor: AppTheme.surfaceElevated,
          icon: const Icon(Icons.keyboard_arrow_down, color: AppTheme.primary),
          items: itens.map((item) {
            return DropdownMenuItem(
              value: item,
              child: Text(
                item,
                style: const TextStyle(color: AppTheme.textPrimary),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
