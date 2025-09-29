import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:zpickup_mobile/real_time_c/controller/map_controller.dart';

class MapScreen extends GetView<MapController> {
  MapScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(MapController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Suivi de Trajet'),
      ),
      body: GetBuilder<MapController>(
        builder: (controller) {
          return GoogleMap(
            initialCameraPosition: CameraPosition(
              target: controller.currentPosition,
              zoom: 12.0,
            ),
            markers: Set<Marker>.of(controller.markers),
            polylines: Set<Polyline>.of(controller.polylines),
            mapType: MapType.normal,
            onMapCreated: controller.onMapCreated,
          );
        },
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: 25.0),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GetBuilder<MapController>(
                  builder: (controller) => FloatingActionButton(
                    onPressed: controller.toggleJourney,
                    child: Icon(
                      controller.hasStarted 
                        ? (controller.isPaused ? Icons.play_arrow : Icons.pause)
                        : Icons.play_arrow
                    ),
                    heroTag: 'playPause',
                  ),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  onPressed: () => controller.simulateRouteDeviation(),
                  child: const Icon(Icons.route),
                  heroTag: 'deviate',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}