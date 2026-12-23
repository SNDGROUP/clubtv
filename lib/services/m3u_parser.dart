class M3UParser {
  static List<Canal> parse(String texto) {
    final linhas = texto.split('\n');
    final canais = <Canal>[];
    String? nome;
    String? logoUrl;
    String? groupTitle;
    String? url;

    for (final linha in linhas) {
      final linhaLimpa = linha.trim();

      if (linhaLimpa.startsWith('#EXTINF:')) {
        nome = _extrairCampo(linhaLimpa, 'tvg-name') ??
            _extrairAposVirgula(linhaLimpa);
        logoUrl = _extrairCampo(linhaLimpa, 'tvg-logo');
        groupTitle = _extrairCampo(linhaLimpa, 'group-title');
      } else if (linhaLimpa.startsWith('http') ||
          linhaLimpa.startsWith('rtmp')) {
        url = linhaLimpa;
        if (nome != null && url != null) {
          canais.add(Canal(
            id: url.hashCode.toString(),
            nome: nome!,
            categoria: groupTitle ?? 'Outros',
            logoUrl: logoUrl ?? '',
            fontes: [url!],
          ));
        }
        nome = null;
        logoUrl = null;
        groupTitle = null;
        url = null;
      }
    }

    return canais;
  }

  static String? _extrairCampo(String linha, String campo) {
    final regExp = RegExp('$campo="([^"]*)"');
    final match = regExp.firstMatch(linha);
    return match?.group(1);
  }

  static String? _extrairAposVirgula(String linha) {
    final virgula = linha.indexOf(',');
    if (virgula == -1) return null;
    return linha.substring(virgula + 1).trim();
  }
}
