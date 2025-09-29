import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zpickup_mobile/app/getxservice/UserSessionServiceInjected.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/model/race_history_model.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/race_history_screen.dart';
import 'package:http/http.dart' as http;

class RaceHistoryController extends GetxController {
  RxBool isLoading = true.obs;
  var raceList = <RaceHistoryModel>[].obs;
  dynamic availableRaceInfos = {}.obs;
  dynamic racesList = [].obs;

  dynamic raceStatus = {}.obs;
  dynamic zem_accepted = null.obs;
  Rx<CameraPosition> kGooglePlex = CameraPosition(
    target: LatLng(6.371274272084531, 2.3920554778066268),
    zoom: 14.4746,
  ).obs;
  Rx<LatLng> currentLocation = LatLng(0.0, 0.0).obs;
  BitmapDescriptor customerIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor driverIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor startIcon = BitmapDescriptor.defaultMarker;

  RxList<LatLng> polylineCoordinates = <LatLng>[].obs;
  RxMap<PolylineId, Polyline> polylines = <PolylineId, Polyline>{}.obs;
  RxDouble markerRotation = 0.0.obs;
  Rx<LatLng> currentPosition = LatLng(0, 0).obs;
  Rx<RxSet<Marker>> markers = RxSet<Marker>().obs;
  GoogleMapController? googleMapController;

  dynamic faq_bonus = {}.obs;

  UserSessionServiceInjected userSessionServiceInjected = Get.find<UserSessionServiceInjected>();

  @override
  void onInit() {
    super.onInit();
    fetchRaces();
    getFAQSeed();
  }

  Future<void> fetchRaces() async {
    final apiClient = ApiClient();
    try {
      isLoading.value = true;

      var response = await apiClient.getFromApi(getUserRaceListUrl);

      if (response != null &&
          response['result'] != null &&
          response['result'] is List<dynamic>) {
        racesList = response['result'];
        var races = response['result'] as List<dynamic>;

        raceList.value =
            races.map((race) => RaceHistoryModel.fromJson(race)).toList();
        Get.find<RaceHistoryScreen>().filteredRaces.value = raceList;
        print("Liste des courses récupérée avec succès : ${raceList.value}");
      } else {
        print("Erreur : réponse inattendue de l'API -> $response");
      }
    } catch (e) {
      print("Erreur lors de la récupération des courses : $e");
    } finally {
      isLoading.value = false;
    }
  }

  getARace(id) async {
    final apiClient = ApiClient();

    var response = await apiClient.getFromApi(createRaceUrl + "/" + id);

    if (response['result'] != null) {
      availableRaceInfos.value = response['result'];
    }
  }

  getFAQSeed() async {
    final apiClient = ApiClient();
    var response =
        await apiClient.getFromApi(faqSeedUrl + "by-faq-key/bonus-faq");

    if (response["result"] != null) {
      faq_bonus.value = response["result"];
      print("FAQ bonus récupérée avec succès : ${faq_bonus.value}");
    }
  }


  Future<void> getDirections(LatLng origin, LatLng destination) async {
    final String apiKey = googleApiKey;
    final String url =
        "https://maps.googleapis.com/maps/api/directions/json?origin=${origin.latitude},${origin.longitude}&destination=${destination.latitude},${destination.longitude}&key=$apiKey";

    final response = await http.get(Uri.parse(url));

    print("mapurl : "+url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = json.decode(response.body);
      if ((data['routes'] as List).isNotEmpty) {
        final List<LatLng> polylineCoordinates = [];
        final points = data['routes'][0]['overview_polyline']['points'];
        polylineCoordinates.addAll(_decodePolyline(points));

        // Add polyline to the map
        polylines[PolylineId('route')] = Polyline(
          polylineId: PolylineId('route'),
          points: polylineCoordinates,
          color: Colors.blue,
          width: 12,
        );
        update();
      } else {
        print('No route found');
      }
    } else {
      print('Error fetching directions: ${response.body}');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> polyline = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1F) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = (result & 1) != 0 ? ~(result >> 1) : (result >> 1);
      lng += dlng;

      polyline.add(LatLng(lat / 1E5, lng / 1E5));
    }
    return polyline;
  }


  void updateDataWhenAcceptedRace(dynamic the_race) async {
    print("newData : " + the_race.toString());
    List<Marker> listmarkers = [];
    await setCustomMarkerIcon();


    LatLng origin = LatLng(the_race['latitude_start'], the_race['longitude_start']);
    LatLng destination =
        LatLng(the_race['latitude_end'], the_race['longitude_end']);
    Marker marker = Marker(
      markerId: MarkerId('depart_point'),
      position: origin,
      icon: BitmapDescriptor.defaultMarker,
    );
    listmarkers.add(marker);

    if(userSessionServiceInjected.user["user_type"]=="customer"){
      Marker marker = Marker(
          markerId: MarkerId('driver'),
          position: destination,
          icon: driverIcon,
      );
      listmarkers.add(marker);
    }else{
      Marker marker = Marker(
        markerId: MarkerId('customer'),
        position: destination,
        icon: customerIcon,
      );
      listmarkers.add(marker);
    }

    markers.value.clear();
    markers.value.addAll(listmarkers.toSet());
    markers.refresh();



  }

  Future<void> setCustomMarkerIcon() async {
    customerIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)),
      // Taille personnalisée pour l'icône
      'assets/images/customer_icon.png',
    );

    driverIcon = await BitmapDescriptor.fromAssetImage(
      ImageConfiguration(size: Size(48, 48)),
      // Taille personnalisée pour l'icône
      'assets/images/zem_icon.png',
    );
  }

}
