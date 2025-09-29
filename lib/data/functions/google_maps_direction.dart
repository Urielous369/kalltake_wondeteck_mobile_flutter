import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<LatLng>> getDirections(LatLng origin, LatLng destination) async {
  final String apiKey = 'AIzaSyDX4MVyTaZuPq_c30dr7jKbIoFSjTzMo4Q';
  final String url = 'https://maps.googleapis.com/maps/api/directions/json?'
      'origin=${origin.latitude},${origin.longitude}&'
      'destination=${destination.latitude},${destination.longitude}&'
      'mode=driving&'
      'key=$apiKey';

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    List<LatLng> polylinePoints = [];

    if (data['routes'].isNotEmpty) {
      final steps = data['routes'][0]['legs'][0]['steps'];
      for (var step in steps) {
        final polyline = step['polyline']['points'];
        polylinePoints.addAll(decodePolyline(polyline));
      }
    }

    return polylinePoints;
  } else {
    throw Exception('Failed to load directions');
  }
}

List<LatLng> decodePolyline(String polyline) {
  List<LatLng> points = [];
  int index = 0;
  int len = polyline.length;
  int lat = 0;
  int lng = 0;

  while (index < len) {
    int shift = 0;
    int result = 0;
    int byte;
    do {
      byte = polyline.codeUnitAt(index++) - 63;
      result |= (byte & 0x1f) << shift;
      shift += 5;
    } while (byte >= 0x20);
    int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
    lat += dlat;

    shift = 0;
    result = 0;
    do {
      byte = polyline.codeUnitAt(index++) - 63;
      result |= (byte & 0x1f) << shift;
      shift += 5;
    } while (byte >= 0x20);
    int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
    lng += dlng;

    points.add(LatLng((lat / 1E5), (lng / 1E5)));
  }

  return points;
}
