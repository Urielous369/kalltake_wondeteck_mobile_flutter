import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GeocodingService {
  static Future<String> getCityName(LatLng position, String apiKey) async {
    final String url = 'https://maps.googleapis.com/maps/api/geocode/json'
        '?latlng=${position.latitude},${position.longitude}'
        '&key=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'].isNotEmpty) {
          for (var component in data['results'][0]['address_components']) {
            if (component['types'].contains('locality')) {
              return component['long_name'];
            }
          }
        }
      }
    } catch (e) {
      print('Erreur de géocodage inverse: $e');
    }
    return 'Ville inconnue';
  }
}
