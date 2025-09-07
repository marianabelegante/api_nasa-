import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/neo_item.dart';

class NasaService {
  static const String _apiKey = 'cU3P6hHt4LGyiaN2GWoQXRZdNllJy5MKHfWYDpyu';

  Future<List<NEOItem>> fetchFeed(DateTime start) async {
    final end = start.add(const Duration(days: 6));
    final uri = Uri.parse(
      'https://api.nasa.gov/neo/rest/v1/feed'
      '?start_date=${_fmtDate(start)}'
      '&end_date=${_fmtDate(end)}'
      '&api_key=$_apiKey',
    );

    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('HTTP Error ${res.statusCode}: ${res.body}');
    }

    final data = jsonDecode(res.body) as Map<String, dynamic>;
    final neo = data['near_earth_objects'] as Map<String, dynamic>?;

    final list = <NEOItem>[];
    if (neo != null) {
      for (final entry in neo.entries) {
        final dateStr = entry.key;
        final arr = entry.value as List<dynamic>;
        for (final raw in arr) {
          final m = raw as Map<String, dynamic>;
          list.add(NEOItem.fromFeedMap(m, dateKey: dateStr));
        }
      }
    }

    list.sort((a, b) {
      final ad = a.closeApproachDate?.millisecondsSinceEpoch ?? 0;
      final bd = b.closeApproachDate?.millisecondsSinceEpoch ?? 0;
      return ad.compareTo(bd);
    });

    return list;
  }

  Future<NEOItem> lookupById(String id) async {
    final uri = Uri.parse(
        'https://api.nasa.gov/neo/rest/v1/neo/$id?api_key=$_apiKey');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('HTTP Error ${res.statusCode}: ${res.body}');
    }
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return NEOItem.fromLookup(data);
  }

  Future<Map<String, dynamic>> browse(int page, int size) async {
    final uri = Uri.parse(
        'https://api.nasa.gov/neo/rest/v1/neo/browse?page=$page&size=$size&api_key=$_apiKey');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('HTTP Error ${res.statusCode}: ${res.body}');
    }
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  String _fmtDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}
