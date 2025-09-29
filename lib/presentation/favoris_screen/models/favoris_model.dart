import 'package:get/get.dart';
import 'favoris_item_model.dart';

class FavorisModel {
  RxList<FavorisItemModel> favorisItemList =
      RxList.filled(8, FavorisItemModel());
}
