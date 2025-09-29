import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'accueil_item_model.dart';

class AccueilModel {
  RxList<AccueilItemModel> accueilItemList = RxList<AccueilItemModel>();
  Rx<RxSet<Marker>> markers = RxSet<Marker>().obs;
}
