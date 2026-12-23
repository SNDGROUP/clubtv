import 'dart:convert';
import 'package:dio/dio.dart';
import '../models/canal.dart';
import '../models/conteudo.dart';

class ApiService {
  static const String baseUrl = 'https://api.clubtv.example.com';

  final Dio _dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<List<Canal>> buscarCanais() async {
    try {
      final response = await _dio.get('/canais');
      final List<dynamic> data = response.data;
      return data.map((json) => Canal.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<Canal?> buscarCanalPorId(String id) async {
    try {
      final response = await _dio.get('/canais/$id');
      return Canal.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  Future<List<Conteudo>> buscarConteudos({TipoConteudo? tipo}) async {
    try {
      final response = await _dio.get('/conteudos', queryParameters: {
        if (tipo != null) 'tipo': tipo.index.toString(),
      });
      final List<dynamic> data = response.data;
      return data.map((json) => Conteudo.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<bool> testarStream(String url) async {
    try {
      await _dio.head(url, options: Options(
        sendTimeout: const Duration(seconds: 5),
        receiveTimeout: const Duration(seconds: 5),
      ));
      return true;
    } catch (_) {
      return false;
    }
  }
}
