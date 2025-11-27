import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place.dart';

class PlaceService {
  // API Spring Boot của bạn
  static const String _baseUrl = 'http://localhost:8080/api/place';

  static Future<List<Place>> getAllPlace() async {
    final uri = Uri.parse('$_baseUrl/getAllPlace');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList
          .map((e) => Place.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception(
        'Failed to load places: ${response.statusCode} ${response.reasonPhrase}',
      );
    }
  }
}
