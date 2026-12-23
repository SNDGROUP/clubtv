enum TipoConteudo { filme, serie }

enum Genero { acao, comedia, drama, terror, romance, documentario, infantil, esporte, noticias }

class Conteudo {
  final String id;
  final String titulo;
  final TipoConteudo tipo;
  final Genero genero;
  final int ano;
  final String sinopse;
  final String posterUrl;
  final String? backdropUrl;
  final String? diretor;
  final List<String> elenco;
  final int duracaoMinutos; // para filmes
  final List<ConteudoTemporada> temporadas; // para séries
  final bool emDestaque;

  Conteudo({
    required this.id,
    required this.titulo,
    required this.tipo,
    required this.genero,
    required this.ano,
    required this.sinopse,
    required this.posterUrl,
    this.backdropUrl,
    this.diretor,
    this.elenco = const [],
    this.duracaoMinutos = 0,
    this.temporadas = const [],
    this.emDestaque = false,
  });

  Conteudo copyWith({
    String? id,
    String? titulo,
    TipoConteudo? tipo,
    Genero? genero,
    int? ano,
    String? sinopse,
    String? posterUrl,
    String? backdropUrl,
    String? diretor,
    List<String>? elenco,
    int? duracaoMinutos,
    List<ConteudoTemporada>? temporadas,
    bool? emDestaque,
  }) {
    return Conteudo(
      id: id ?? this.id,
      titulo: titulo ?? this.titulo,
      tipo: tipo ?? this.tipo,
      genero: genero ?? this.genero,
      ano: ano ?? this.ano,
      sinopse: sinopse ?? this.sinopse,
      posterUrl: posterUrl ?? this.posterUrl,
      backdropUrl: backdropUrl ?? this.backdropUrl,
      diretor: diretor ?? this.diretor,
      elenco: elenco ?? this.elenco,
      duracaoMinutos: duracaoMinutos ?? this.duracaoMinutos,
      temporadas: temporadas ?? this.temporadas,
      emDestaque: emDestaque ?? this.emDestaque,
    );
  }

  factory Conteudo.fromJson(Map<String, dynamic> json) {
    return Conteudo(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      tipo: TipoConteudo.values[json['tipo'] as int],
      genero: Genero.values[json['genero'] as int],
      ano: json['ano'] as int,
      sinopse: json['sinopse'] as String,
      posterUrl: json['posterUrl'] as String,
      backdropUrl: json['backdropUrl'] as String?,
      diretor: json['diretor'] as String?,
      elenco: (json['elenco'] as List<dynamic>?)?.cast<String>() ?? [],
      duracaoMinutos: json['duracaoMinutos'] as int? ?? 0,
      temporadas: [],
      emDestaque: json['emDestaque'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'tipo': tipo.index,
      'genero': genero.index,
      'ano': ano,
      'sinopse': sinopse,
      'posterUrl': posterUrl,
      'backdropUrl': backdropUrl,
      'diretor': diretor,
      'elenco': elenco,
      'duracaoMinutos': duracaoMinutos,
      'temporadas': temporadas.map((t) => t.toJson()).toList(),
      'emDestaque': emDestaque,
    };
  }
}

class ConteudoTemporada {
  final int numero;
  final String titulo;
  final List<ConteudoEpisodio> episodios;

  ConteudoTemporada({
    required this.numero,
    required this.titulo,
    required this.episodios,
  });

  Map<String, dynamic> toJson() {
    return {
      'numero': numero,
      'titulo': titulo,
      'episodios': episodios.map((e) => e.toJson()).toList(),
    };
  }
}

class ConteudoEpisodio {
  final int numero;
  final String titulo;
  final String? sinopse;
  final String urlStream;
  final int duracaoMinutos;

  ConteudoEpisodio({
    required this.numero,
    required this.titulo,
    this.sinopse,
    required this.urlStream,
    this.duracaoMinutos = 0,
  });

  Map<String, dynamic> toJson() {
    return {
      'numero': numero,
      'titulo': titulo,
      'sinopse': sinopse,
      'urlStream': urlStream,
      'duracaoMinutos': duracaoMinutos,
    };
  }
}
