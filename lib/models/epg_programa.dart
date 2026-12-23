class EpgPrograma {
  final String canalId;
  final String titulo;
  final String? descricao;
  final DateTime inicio;
  final DateTime fim;
  final String? genero;
  final String? classificacaoIndicativa;

  EpgPrograma({
    required this.canalId,
    required this.titulo,
    this.descricao,
    required this.inicio,
    required this.fim,
    this.genero,
    this.classificacaoIndicativa,
  });

  bool get estaNoAr {
    final agora = DateTime.now();
    return agora.isAfter(inicio) && agora.isBefore(fim);
  }

  bool get proximo {
    return inicio.isAfter(DateTime.now());
  }

  factory EpgPrograma.fromJson(Map<String, dynamic> json) {
    return EpgPrograma(
      canalId: json['canalId'] as String,
      titulo: json['titulo'] as String,
      descricao: json['descricao'] as String?,
      inicio: DateTime.parse(json['inicio'] as String),
      fim: DateTime.parse(json['fim'] as String),
      genero: json['genero'] as String?,
      classificacaoIndicativa: json['classificacaoIndicativa'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'canalId': canalId,
      'titulo': titulo,
      'descricao': descricao,
      'inicio': inicio.toIso8601String(),
      'fim': fim.toIso8601String(),
      'genero': genero,
      'classificacaoIndicativa': classificacaoIndicativa,
    };
  }
}
