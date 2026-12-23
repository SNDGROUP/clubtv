import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/canal.dart';
import '../models/conteudo.dart';
import '../models/epg_programa.dart';
import '../services/api_service.dart';

final apiServiceProvider = Provider<ApiService>((ref) => ApiService());

final canaisProvider = FutureProvider<List<Canal>>((ref) async {
  return await ref.watch(apiServiceProvider).buscarCanais();
});

final conteudosProvider = FutureProvider<List<Conteudo>>((ref) async {
  return await ref.watch(apiServiceProvider).buscarConteudos();
});

final filmesProvider = FutureProvider<List<Conteudo>>((ref) async {
  return await ref.watch(apiServiceProvider).buscarConteudos(tipo: TipoConteudo.filme);
});

final seriesProvider = FutureProvider<List<Conteudo>>((ref) async {
  return await ref.watch(apiServiceProvider).buscarConteudos(tipo: TipoConteudo.serie);
});

final epgProvider = FutureProvider<List<EpgPrograma>>((ref) async {
  return await ref.watch(apiServiceProvider).buscarCanais();
});

final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.dark);

final navIndexProvider = StateProvider<int>((ref) => 0);

final canalSelecionadoProvider = StateProvider<Canal?>((ref) => null);
