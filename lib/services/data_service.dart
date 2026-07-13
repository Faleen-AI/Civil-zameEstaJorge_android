import 'dart:convert';
import 'dart:io';

class DataService {
  Future<Map<String, dynamic>> loadCities() async {
    final file = File('assets/config/cities_master.json');
    final contents = await file.readAsString();
    return json.decode(contents);
  }
}
