import '../model/neo_item.dart';
import 'package:myapp/service/nasa_api_service.dart';

class NeoController {
  final NasaService _service = NasaService();

  Future<List<NEOItem>> getFeed(DateTime date) async {
    return await _service.fetchFeed(date);
  }

  Future<NEOItem> getAsteroidById(String id) async {
    return await _service.lookupById(id);
  }

  Future<Map<String, dynamic>> getBrowse(int page, int size) async {
    return await _service.browse(page, size);
  }
}
