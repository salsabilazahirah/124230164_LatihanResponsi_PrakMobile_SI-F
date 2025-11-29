import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data_model.dart';

class ApiService {
  final String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  // Fetch List Data
  Future<List<SpaceData>> fetchData(String endpoint) async {
    // endpoint nanti diisi 'articles', 'blogs', atau 'reports'
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint/'));

    if (response.statusCode == 200) {
      final Map<String, dynamic> json = jsonDecode(response.body);
      // Sesuai gambar: data list ada di dalam key "results"
      final List<dynamic> results = json['results']; 
      return results.map((e) => SpaceData.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat data');
    }
  }

  // Fetch Detail Data (API support get by ID)
  Future<SpaceData> fetchDetail(String endpoint, int id) async {
    final response = await http.get(Uri.parse('$_baseUrl/$endpoint/$id/'));

    if (response.statusCode == 200) {
      return SpaceData.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal memuat detail');
    }
  }
}