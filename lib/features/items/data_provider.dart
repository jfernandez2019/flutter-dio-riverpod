//Consumir la api mediante un provider
//riverpod generator

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:app_varios/core/dio_provider.dart';

part 'data_provider.g.dart';

@riverpod
Future<List<dynamic>> fetchItems(Ref ref) async {
  final dio = ref.watch(dioProvider); // Accede a la instancia de Dio
  final response = await dio.get('/users');
  
  // En una arquitectura real, aquí convertirías el JSON a un Modelo
  return response.data as List<dynamic>;
}
