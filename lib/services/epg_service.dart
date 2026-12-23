import '../models/epg_programa.dart';

class EpgService {
  final List<EpgPrograma> _programas = [];

  List<EpgPrograma> get programas => List.unmodifiable(_programas);

  List<EpgPrograma> proximosProgramas(String epgId, {DateTime? aPartirDe}) {
    final inicio = aPartirDe ?? DateTime.now();
    return _programas
        .where((p) => p.canalId == epgId && p.inicio.isAfter(inicio))
        .toList()
      ..sort((a, b) => a.inicio.compareTo(b.inicio));
  }

  EpgPrograma? programaAtual(String epgId, {DateTime? agora}) {
    final momento = agora ?? DateTime.now();
    final encontrados = _programas.where((p) =>
        p.canalId == epgId &&
        p.inicio.isBefore(momento) &&
        p.fim.isAfter(momento));
    return encontrados.isEmpty ? null : encontrados.first;
  }
}
