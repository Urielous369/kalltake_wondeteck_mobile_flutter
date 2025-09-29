import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/directions_service.dart';
import '../services/geocoding_service.dart';
import 'dart:async';

class MapController extends GetxController {
  static const String API_KEY = 'AIzaSyDX4MVyTaZuPq_c30dr7jKbIoFSjTzMo4Q';
  
  GoogleMapController? mapController;
  final destination = const LatLng(45.7640, 4.8357); // Lyon
  
  final List<Marker> markers = [];
  final List<Polyline> polylines = [];
  List<LatLng> routePoints = [];
  List<LatLng> traveledPoints = [];
  
  Timer? _timer;
  Timer? _locationLogTimer;
  int _currentIndex = 0;
  bool isMoving = false;
  LatLng currentPosition = const LatLng(48.8566, 2.3522); // Position initiale (Paris)

  bool isPaused = false;
  bool hasStarted = false;

  @override
  void onInit() {
    super.onInit();
    _initializeMarkers();
    _fetchRoute();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void _initializeMarkers() {
    // Uniquement le marqueur de destination et de position actuelle
    markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: destination,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: const InfoWindow(title: 'Destination'),
      ),
    );

    markers.add(
      Marker(
        markerId: const MarkerId('current'),
        position: currentPosition,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: const InfoWindow(title: 'Position actuelle'),
      ),
    );

    update();
  }

  void toggleJourney() {
    if (!hasStarted) {
      // Premier démarrage
      startJourney();
      hasStarted = true;
      isPaused = false;
    } else if (isPaused) {
      // Reprendre après pause
      resumeJourney();
      isPaused = false;
    } else {
      // Mettre en pause
      pauseJourney();
      isPaused = true;
    }
    update();
  }

  LatLngBounds _getBounds(List<LatLng> points) {
    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (var point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  Future<void> _fetchRoute() async {
    try {
      routePoints = await DirectionsService.getDirections(
        currentPosition,
        destination,
        API_KEY,
      );
      
      _updatePolyline();
      
      // Ajuster la caméra pour voir tout le trajet
      LatLngBounds bounds = _getBounds(routePoints);
      mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
    } catch (e) {
      print('Erreur lors de la récupération du trajet: $e');
    }
  }

  void _updatePolyline() {
    polylines.clear();
    
    // Polyline pour le trajet parcouru
    if (traveledPoints.isNotEmpty) {
      polylines.add(
        Polyline(
          polylineId: const PolylineId('traveled'),
          points: traveledPoints,
          color: Colors.grey,
          width: 5,
        ),
      );
    }
    
    // Polyline pour le trajet restant
    if (routePoints.isNotEmpty) {
      polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: routePoints,
          color: Colors.blue,
          width: 5,
        ),
      );
    }
    
    update();
  }

  void simulateRouteDeviation() {
    // Simuler une déviation en modifiant la position actuelle
    if (isMoving && _currentIndex < routePoints.length) {
      // Créer un point de déviation
      final currentPoint = routePoints[_currentIndex];
      final deviationLat = currentPoint.latitude + 0.01; // Dévier de ~1km
      final deviationLng = currentPoint.longitude + 0.01;
      
      // Mettre à jour la position actuelle
      currentPosition = LatLng(deviationLat, deviationLng);
      
      // Recalculer le trajet depuis la nouvelle position
      _recalculateRoute();
    }
  }

  Future<void> _recalculateRoute() async {
    // Arrêter le mouvement actuel
    _timer?.cancel();
    isMoving = false;
    
    // Sauvegarder les points parcourus jusqu'à maintenant
    traveledPoints = routePoints.sublist(0, _currentIndex);
    
    // Récupérer un nouveau trajet depuis la position actuelle
    try {
      routePoints = await DirectionsService.getDirections(
        currentPosition,
        destination,
        API_KEY,
      );
      
      _currentIndex = 0;
      _updatePolyline();
      
      // Redémarrer le mouvement
      startJourney();
    } catch (e) {
      print('Erreur lors de la recalculation du trajet: $e');
    }
  }

  void startJourney() {
    if (isMoving || routePoints.isEmpty) return;
    isMoving = true;
    _startLocationLogging();

    _timer = Timer.periodic(const Duration(milliseconds: 800), (timer) {
      if (_currentIndex < routePoints.length) {
        // Mise à jour de la position actuelle
        currentPosition = routePoints[_currentIndex];
        
        // Mise à jour du marqueur
        int currentMarkerIndex = markers.indexWhere(
          (m) => m.markerId == const MarkerId('current')
        );
        if (currentMarkerIndex != -1) {
          markers[currentMarkerIndex] = Marker(
            markerId: const MarkerId('current'),
            position: currentPosition,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
            infoWindow: const InfoWindow(title: 'Position actuelle'),
          );
        }

        // Ajouter le point au trajet parcouru
        traveledPoints.add(currentPosition);
        
        // Mettre à jour la polyline
        if (_currentIndex > 0) {
          routePoints.removeAt(0);
        }
        _updatePolyline();

        // Déplacer la caméra
        mapController?.animateCamera(
          CameraUpdate.newLatLng(currentPosition)
        );
        
        _currentIndex++;
        update();
      } else {
        _stopJourney();
      }
    });
  }

  void pauseJourney() {
    _timer?.cancel();
    _locationLogTimer?.cancel();
    isMoving = false;
    print('Simulation en pause - Position actuelle:');
    print('Latitude: ${currentPosition.latitude}, Longitude: ${currentPosition.longitude}');
    print('Arrêt des mises à jour de position pendant la pause');
  }

  void resumeJourney() {
    isMoving = true;
    _startLocationLogging();
    startJourney();
  }

  void _stopJourney() {
    _timer?.cancel();
    _locationLogTimer?.cancel();
    isMoving = false;
    hasStarted = false;
    isPaused = false;
    update();
  }

  void _startLocationLogging() {
    _locationLogTimer?.cancel();
    _locationLogTimer = Timer.periodic(const Duration(seconds: 20), (timer) async {
      if (isMoving && !isPaused) {
        print('Position actuelle - Lat: ${currentPosition.latitude}, Lng: ${currentPosition.longitude}');
        String cityName = await GeocodingService.getCityName(currentPosition, API_KEY);
        print('Ville actuelle: $cityName');
      }
    });
  }

  @override
  void onClose() {
    _stopJourney();
    mapController?.dispose();
    super.onClose();
  }
}











/* import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/directions_service.dart';
import 'dart:async';

class MapController extends GetxController {
  static const String API_KEY = 'AIzaSyDX4MVyTaZuPq_c30dr7jKbIoFSjTzMo4Q';
  
  GoogleMapController? mapController;
  final sourceLocation = const LatLng(48.8566, 2.3522); // Paris
  final destination = const LatLng(45.7640, 4.8357); // Lyon
  
  final List<Marker> markers = [];
  final List<Polyline> polylines = [];
  List<LatLng> routePoints = [];
  
  Timer? _timer;
  int _currentIndex = 0;
  bool isMoving = false;

  @override
  void onInit() {
    super.onInit();
    _initializeMarkers();
    _fetchRoute();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    update();
  }

  void _initializeMarkers() {
    markers.add(
      Marker(
        markerId: const MarkerId('source'),
        position: sourceLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
        infoWindow: const InfoWindow(title: 'Point de départ'),
      ),
    );
    
    markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: destination,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: const InfoWindow(title: 'Destination'),
      ),
    );

    markers.add(
      Marker(
        markerId: const MarkerId('current'),
        position: sourceLocation,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
        infoWindow: const InfoWindow(title: 'Position actuelle'),
      ),
    );

    update();
  }

  Future<void> _fetchRoute() async {
    try {
      routePoints = await DirectionsService.getDirections(
        sourceLocation,
        destination,
        API_KEY,
      );
      
      polylines.clear();
      polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: routePoints,
          color: Colors.blue,
          width: 5,
        ),
      );
      
      update();

      // Ajuster la caméra pour voir tout le trajet
      LatLngBounds bounds = _getBounds(routePoints);
      mapController?.animateCamera(CameraUpdate.newLatLngBounds(bounds, 100));
      
    } catch (e) {
      print('Erreur lors de la récupération du trajet: $e');
    }
  }

  LatLngBounds _getBounds(List<LatLng> points) {
    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (var point in points) {
      if (point.latitude < minLat) minLat = point.latitude;
      if (point.latitude > maxLat) maxLat = point.latitude;
      if (point.longitude < minLng) minLng = point.longitude;
      if (point.longitude > maxLng) maxLng = point.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  void startJourney() {
    if (isMoving || routePoints.isEmpty) return;
    isMoving = true;
    _currentIndex = 0;

    // Ralentir l'animation (toutes les 500ms au lieu de 2s)
    _timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_currentIndex < routePoints.length) {
        // Interpolation pour un mouvement plus fluide
        int nextIndex = _currentIndex + 1;
        if (nextIndex < routePoints.length) {
          LatLng currentPoint = routePoints[_currentIndex];
          LatLng nextPoint = routePoints[nextIndex];
          
          double lat = currentPoint.latitude + 
              (nextPoint.latitude - currentPoint.latitude) * 0.1;
          double lng = currentPoint.longitude + 
              (nextPoint.longitude - currentPoint.longitude) * 0.1;
          
          // Update current position marker
          int currentMarkerIndex = markers.indexWhere(
            (m) => m.markerId == const MarkerId('current')
          );
          if (currentMarkerIndex != -1) {
            markers[currentMarkerIndex] = Marker(
              markerId: const MarkerId('current'),
              position: LatLng(lat, lng),
              icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
              infoWindow: const InfoWindow(title: 'Position actuelle'),
            );
          }

          // Move camera smoothly
          mapController?.animateCamera(
            CameraUpdate.newLatLng(LatLng(lat, lng))
          );
        }
        
        _currentIndex++;
        update();
      } else {
        _timer?.cancel();
        isMoving = false;
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    mapController?.dispose();
    super.onClose();
  }
} */