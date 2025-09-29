import 'package:get/get.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/presentation/profil_screen/controller/profil_controller.dart';
import 'package:zpickup_mobile/presentation/race_history_screen/model/race_history_model.dart';
import 'package:zpickup_mobile/presentation/zems/zem_race_history_screen/zem_race_history_screen.dart';

class ZemRaceHistoryController extends GetxController {
  var isLoading = true.obs;
  var zemRaceList = <RaceHistoryModel>[].obs;
  dynamic racesList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchZemRace();
  }

  final apiClient = ApiClient();
  ProfilController controller = Get.put(ProfilController());
  var zemId;

  Future<void> fetchZemRace() async {
    zemId = controller.userProfil.value['zem']['_id'];
    try {
      isLoading.value = true;

      var response = await apiClient.getFromApi(getZemRaceListUrl + '/$zemId');

      if (response != null &&
          response['result'] != null &&
          response['result'] is List<dynamic>) {
        racesList = response['result'];
        var zemRaces = response['result'] as List<dynamic>;

        zemRaceList.value =  zemRaces.map((zemRace) => RaceHistoryModel.fromJson(zemRace)).toList();
        Get.find<ZemRaceHistoryScreen>().filteredZemRaces.value = zemRaceList;
        print("Liste des courses du zem récupérée avec succès : ${zemRaceList.value}");
      } else {
        print("Erreur : réponse inattendue de l'API -> $response");
      }
    } catch(e) {
      print("Erreur lors de la récupération des courses : $e");
    } finally {
      isLoading.value = false;
    }
  }
}