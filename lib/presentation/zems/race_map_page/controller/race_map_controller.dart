import 'dart:math';

import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter/material.dart';
import 'package:intram_sdk_flutter/core/api_client.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'dart:async';

import 'package:zpickup_mobile/data/functions/google_maps_direction.dart';

class RaceMapController extends GetxController {

  late GoogleMapController mapController;
  var currentAddress = ''.obs;
  var routePoints = <LatLng>[].obs;
  var traveledPoints = <LatLng>[].obs;
  UserSessionServiceInjected userSessionServiceInjected =
  Get.find<UserSessionServiceInjected>();
  // Positions réactives
  var currentZemPosition = Rx<LatLng?>(null);
  var currentUserPosition = Rx<LatLng?>(null);
  dynamic raceData = {}.obs;

  StreamSubscription<Position>? positionStream;
  StreamSubscription<Position>? userPositionStream;
  LatLng? lastZemPosition;

  Timer? periodicLocationLogger;

  final LocationSettings locationSettings = LocationSettings(
    accuracy: LocationAccuracy.high,
    distanceFilter: 10,
  );

  final apiClient = ApiClient();

  Rx<CameraPosition> kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 14.4746,
  ).obs;

  Rx<Map<String, Marker>> markers = Rx<Map<String, Marker>>({});

  BitmapDescriptor zemIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor startIcon = BitmapDescriptor.defaultMarker;

  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;

  int zoom_index = 0;

  Future<void> setCustomMarkerIcon() async {
    zemIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)), // Taille personnalisée pour l'icône
      'assets/images/zem_icon.png',
    );

    customerIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)), // Taille personnalisée pour l'icône
      'assets/images/customer_icon.png',
    );

    startIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)), // Taille personnalisée pour l'icône
      'assets/images/start_point.png',
    );

  }

  @override
  void onInit() async{
    super.onInit();
    setCustomMarkerIcon();
  }

  void initializePositions(dynamic race) {
     syncLiveLocation(race);
  }

  Future<void> onMapCreated(GoogleMapController controller) async {
    mapController = controller;
    initializePositions(userSessionServiceInjected.user["race"]);
    startPeriodicLocationLogging();
  }

  Future<void> updateRoute() async {
    if (currentZemPosition.value == null || currentUserPosition.value == null) {
      print('Les positions ne sont pas initialisées');
      return;
    }

    try {
      print('Début de la mise à jour de l\'itinéraire');
      print('Position Zem: ${currentZemPosition.value!.latitude}, ${currentZemPosition.value!.longitude}');
      print('Position User: ${currentUserPosition.value!.latitude}, ${currentUserPosition.value!.longitude}');

      final points = await getDirections(
        currentZemPosition.value!,
        currentUserPosition.value!,
      );

      print('Points reçus de l\'API: ${points.length}');

      if (points.isNotEmpty) {
        // Utilisation de update() pour forcer la mise à jour
        routePoints.assignAll(points);
        update();
        print('Route mise à jour avec ${points.length} points');
      } else {
        print('Aucun point reçu de l\'API');
      }
    } catch (e) {
      print('Erreur lors de la mise à jour de l\'itinéraire: $e');
    }
    print("kGooglePlex");
    if(zoom_index==0){
      if(userSessionServiceInjected.user['user_type']=="zem"){
        updateCameraPosition(currentZemPosition.value!, 13);
      }else{
        updateCameraPosition(currentUserPosition.value!, 13);
      }
      zoom_index++;
    }
  }
  void updateCameraPosition(LatLng position, double zoom) {
    mapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: position,
          zoom: zoom,
        ),
      ),
    );
  }

  void startPeriodicLocationLogging() {
    periodicLocationLogger = Timer.periodic(Duration(seconds: 10), (timer) async {
      print("periodicLocationLogger");
      if(userSessionServiceInjected.user["race"]!=null){
        syncLiveLocation(userSessionServiceInjected.user["race"]);
      }else{
        timer.cancel();
      }
    });
  }

  void startLocationTracking() {
    print("startLocationTracking");
    // Suivi de la position du Zem
    positionStream = Geolocator.getPositionStream(locationSettings: locationSettings)
        .listen((Position position) async {
      // Mise à jour de la position du Zem
      currentZemPosition.value = LatLng(position.latitude, position.longitude);

      print('Position Zem actuelle:');
      print('Latitude: ${position.latitude}');
      print('Longitude: ${position.longitude}');

      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          currentAddress.value = '${place.locality}, ${place.administrativeArea}, ${place.country}';
        }
      } catch (e) {
        print('Erreur lors de la géocodification inverse: $e');
      }

      // Vérification de la déviation et mise à jour de l'itinéraire si nécessaire
      if (lastZemPosition != null) {
        double deviationThreshold = 50; // mètres
        double deviation = Geolocator.distanceBetween(
          lastZemPosition!.latitude,
          lastZemPosition!.longitude,
          position.latitude,
          position.longitude,
        );

        if (deviation > deviationThreshold) {
          print('Déviation détectée, recalcul de l\'itinéraire');
          updateRoute();
          lastZemPosition = LatLng(position.latitude, position.longitude);
        }
      }

      updateTraveledPoints();
      updateMapView();
    });

    // Suivi de la position de l'utilisateur
    userPositionStream = Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      currentUserPosition.value = LatLng(position.latitude, position.longitude);
      updateMapView();
    });
  }

  void updateTraveledPoints() {
    if (routePoints.isEmpty || currentZemPosition.value == null) return;

    int closestPointIndex = 0;
    double minDistance = double.infinity;

    for (int i = 0; i < routePoints.length; i++) {
      double distance = Geolocator.distanceBetween(
        currentZemPosition.value!.latitude,
        currentZemPosition.value!.longitude,
        routePoints[i].latitude,
        routePoints[i].longitude,
      );

      if (distance < minDistance) {
        minDistance = distance;
        closestPointIndex = i;
      }
    }

    traveledPoints.value = routePoints.sublist(0, closestPointIndex + 1);
  }

  void updateMapView() {
    if (mapController != null && currentZemPosition.value != null && currentUserPosition.value != null) {
      final bounds = LatLngBounds(
        southwest: LatLng(
          min(currentUserPosition.value!.latitude, currentZemPosition.value!.latitude),
          min(currentUserPosition.value!.longitude, currentZemPosition.value!.longitude),
        ),
        northeast: LatLng(
          max(currentUserPosition.value!.latitude, currentZemPosition.value!.latitude),
          max(currentUserPosition.value!.longitude, currentZemPosition.value!.longitude),
        ),
      );

      mapController!.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 50),
      );
    }
  }

  @override
  void onClose() {
    periodicLocationLogger?.cancel();
    positionStream?.cancel();
    userPositionStream?.cancel();
    mapController?.dispose();
    super.onClose();
  }

  void syncLiveLocation(race) async{
    if(race!=null){
      var response =
      await apiClient.getFromApi(raceLiveLocationUrl + '/' + race["_id"]);
      if (response['result'] != null) {
        raceData.value = response['result']["race"];

        if(response['result']['race_zem_live_history'] != null) {
          currentZemPosition.value = new LatLng(
              response['result']['race_zem_live_history']['latitude'],
              response['result']['race_zem_live_history']['longitude']);
        }else{
          currentZemPosition.value = new LatLng(
              response['result']['race']["zem"]['service_latitude'],
              response['result']['race']["zem"]['service_longitude']);
        }
        switch(race["status"]){
          case "accepted":
          case "pending":
            currentUserPosition.value = new LatLng(race['initial_latitude'], race['initial_longitude']);
            break;
          case "start":
            if(response['result']['race_user_live_history'] != null){
              currentUserPosition.value = new LatLng(response['result']['race_user_live_history']['latitude'], response['result']['race_user_live_history']['longitude']);
            }else{
              currentUserPosition.value = new LatLng(race['initial_latitude'], race['initial_longitude']);
            }
            break;
        }
        print("live-locations");
        print(currentZemPosition.value.toString());
        print(currentUserPosition.value.toString());
        await setCustomMarkerIcon(); // Charger les icônes ici

        var marker = Marker(
          markerId: MarkerId('zem'),
          position: currentZemPosition.value!,
          icon: zemIcon,
        );
        markers.value["zem"] = marker;

        marker = Marker(
          markerId: MarkerId('user'),
          position: currentUserPosition.value!,
          icon: customerIcon,
        );
        markers.value["user"] = marker;
        markers.refresh();

        if(raceData.value["status"]=="start"){
           marker = Marker(
            markerId: MarkerId('start'),
            position: LatLng(raceData.value["latitude_start"], raceData.value["longitude_start"]),
            icon: startIcon,
          );
          markers.value["start"] = marker;
        }

        Future.delayed(Duration(milliseconds: 100), () {
          updateRoute();
        });
      }
    }

  }

}