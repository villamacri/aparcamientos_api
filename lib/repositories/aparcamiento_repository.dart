import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/aparcamiento.dart';

class AparcamientoRepository {
  final String _baseUrl = 'https://valencia.opendatasoft.com/api/explore/v2.1/catalog/datasets/aparcaments-bicicletes-aparcamientos-bicicletas/records?limit=100';

  Future<List<Aparcamiento>> getAparcamientos() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      final List<dynamic> results = data['results'];

      return results.map((json) => Aparcamiento.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar aparcamientos');
    }
  }
}