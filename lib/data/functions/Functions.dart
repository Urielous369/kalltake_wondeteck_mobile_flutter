import 'dart:convert';
import 'dart:core';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:zpickup_mobile/core/app_export.dart';
import 'package:zpickup_mobile/core/utils/responsive_layout.dart';
import 'package:zpickup_mobile/data/apiClient/api_client.dart';
import 'package:zpickup_mobile/widgets/custom_button.dart';

import '../../app/getxservice/UserSessionServiceInjected.dart';
import 'package:http/http.dart' as http;
import 'package:timeago/timeago.dart' as timeago;

import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

Future<String> getSharedPrefReturn(key) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  return prefs.getString(key).toString();
}

Future<void> saveSharedPref(key, value) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.setString(key, value.toString());
}

Future<void> removeSharedPref(key) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  // Remove data for the key.
  await prefs.remove(key);
}

Future<void> addOrRemoveFavoriteProducts({required String productId}) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  final userSessionServiceInjected = Get.find<UserSessionServiceInjected>();
  List<String> favoriteProductsIdList = [];
  prefs.getStringList(prefFavoriteProducts)?.forEach((element) {
    favoriteProductsIdList.add(element);
  });
  if (favoriteProductsIdList.contains(productId)) {
    print("containsss");
    favoriteProductsIdList.remove(productId);
  } else {
    favoriteProductsIdList.add(productId);
    print("not contains");
  }
  userSessionServiceInjected.favoris = favoriteProductsIdList;
  await prefs.setStringList(prefFavoriteProducts, favoriteProductsIdList);
}

setHeadersWithToken() async => {
      'Content-Type': 'application/json; charset=UTF-8',
      // 'Content-Type': 'multipart/form-data',
      'Accept': 'application/json',
      'Authorization': 'Bearer' + " " + (await getToken()),
    };

setHeadersWithoutToken() async => {
      'Content-Type': 'application/json; charset=UTF-8',
// 'Content-Type': 'multipart/form-data',
      'Accept': 'application/json',
    };

getToken() async {
  var token = await getSharedPrefReturn(prefToken);
  // print("token : "+token);
  return token;
}

String moneyFormat(String price) {
  if (price.length > 2) {
    var value = price;
    value = value.replaceAll(RegExp(r'\D'), '');
    value = value.replaceAll(RegExp(r'\B(?=(\d{3})+(?!\d))'), '.');
    return value;
  }
  return price;
}

openwhatsapp(whatsapp) async {
  var whatsappURl_android = "whatsapp://send?phone=" + whatsapp + "&text=hello";
  var whatappURL_ios = "https://wa.me/$whatsapp?text=${Uri.parse("hello")}";
  if (Platform.isIOS) {
    // for iOS phone only
    if (await canLaunch(whatappURL_ios)) {
      await launch(whatappURL_ios, forceSafariVC: false);
    } else {
      appSnackBar("error", "Whatsapp", "whatsapp_uninstalled".tr);
    }
  } else {
    // android , web
    if (await canLaunch(whatsappURl_android)) {
      await launch(whatsappURl_android);
    } else {
      appSnackBar("error", "Whatsapp", "whatsapp_uninstalled".tr);
    }
  }
}

appSnackBar(String type, title, message) {
  switch (type) {
    case "success":
      Get.snackbar(title, message,
          snackPosition: SnackPosition.TOP,
          colorText: ColorConstant.whiteA700,
          backgroundColor: ColorConstant.green);
      break;
    case "error":
      Get.snackbar(title, message ?? "",
          snackPosition: SnackPosition.TOP,
          colorText: ColorConstant.whiteA700,
          backgroundColor: ColorConstant.red);
      break;
    case "warning":
      Get.snackbar(title, message ?? "",
          snackPosition: SnackPosition.TOP,
          colorText: ColorConstant.whiteA700,
          backgroundColor: ColorConstant.orange600);
      break;
    case "info":
      Get.snackbar(title, message ?? "",
          snackPosition: SnackPosition.TOP,
          colorText: ColorConstant.whiteA700,
          backgroundColor: ColorConstant.indigo300,
          duration: Duration(seconds: 3));
      break;
  }
}

openWhatsappWithMessage(whatsapp, custom_message) async {
  var whatsappURl_android = "whatsapp://send?phone=" + whatsapp + "&text=hello";
  var whatappURL_ios =
      "https://wa.me/$whatsapp?text=${Uri.parse(custom_message)}";
  if (Platform.isIOS) {
    // for iOS phone only
    if (await canLaunch(whatappURL_ios)) {
      await launch(whatappURL_ios, forceSafariVC: false);
    } else {
      appSnackBar("error", "Whatsapp", "whatsapp_uninstalled".tr);
    }
  } else {
    // android , web
    if (await canLaunch(whatsappURl_android)) {
      await launch(whatsappURl_android);
    } else {
      appSnackBar("error", "Whatsapp", "whatsapp_uninstalled".tr);
    }
  }
}

Future makingPhoneCall(String tel) async {
  late String url = 'tel:' + tel;
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

Future googleMapRedirection(double latitude, double longitude) async {
  String url =
      'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

void sendEmail(mail) {
  String? encodeQueryParameters(Map<String, String> params) {
    return params.entries
        .map((e) =>
            '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
        .join('&');
  }

  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: mail,
    query: encodeQueryParameters(
        <String, String>{'subject': 'Imoglobal', 'body': ' '}),
  );
  launchUrl(emailLaunchUri);
}

getCode(pays) {
  switch (pays) {
    case "1":
      return "+229";
    case "2":
      return "+228";
    case "3":
      return "+225";
  }
}

validationText(value) {
  if (value == null || value.isEmpty) {
    return false;
  }
  return true;
}

validationEmail(value) {
  return RegExp(
          r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$')
      .hasMatch(value);
}

Future<Position> determinePosition() async {
  bool serviceEnabled;
  LocationPermission permission;

  serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    appSnackBar("warning", "Localisation",
        "Les services de localisation sont désactivés.");
    throw Exception('Les services de localisation sont désactivés.');
  }

  permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    requestPermissionAcceptation();
  }

  if (permission == LocationPermission.deniedForever) {
    throw Exception('Les permissions sont définitivement refusées.');
  }

  return await Geolocator.getCurrentPosition();
}

requestPermissionAcceptation() {
  Get.bottomSheet(
      ResponsiveLayout(
        mobile: Container(
            padding: getPadding(
        left: 29,
        top: 27,
        right: 29,
        bottom: 27,
            ),
            decoration: AppDecoration.fillGray100.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
            ),
            height: size.height * 0.6,
            child: SingleChildScrollView(
        child: Column(
          children: [
            Text("title_ask_acception_geolocation".tr,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                style: AppStyle.txtPoppinsBold14Red400.copyWith(
                  height: getVerticalSize(1.00),
                  fontSize: 18,
                )),
            SizedBox(
              height: 20,
            ),
            Text("msg_ask_acception_geolocation_client".tr,
                overflow: TextOverflow.clip,
                textAlign: TextAlign.center,
                style: AppStyle.txtPoppinsRegular30
                    .copyWith(height: getVerticalSize(1.50), fontSize: 16)),
            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  height: 54,
                  width: size.width * 0.35,
                  text: "lbl_refused".tr,
                  margin: getMargin(
                    top: 26,
                    bottom: 5,
                  ),
                  variant: ButtonVariant.OutlineBlueGrey800,
                  fontStyle: ButtonFontStyle.PoppinsBold16White,
                  alignment: Alignment.center,
                  onTap: () {
                    Get.back();
                  },
                ),
                CustomButton(
                  height: 54,
                  width: size.width * 0.35,
                  text: "lbl_accepted".tr,
                  margin: getMargin(
                    top: 26,
                    bottom: 5,
                  ),
                  variant: ButtonVariant.OutlineIndigo300,
                  fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                  alignment: Alignment.center,
                  onTap: () async {
                    LocationPermission permission;

                    permission = await Geolocator.requestPermission();
                    if (permission == LocationPermission.denied) {
                      return Future.error('Location permissions are denied');
                    }

                    Get.back();
                  },
                )
              ],
            )
          ],
        ),
            ),
          ),
        tablet: Container(
          padding: getPadding(
            left: 29,
            top: 27,
            right: 29,
            bottom: 27,
          ),
          decoration: AppDecoration.fillGray100.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
          ),
          height: size.height * 0.6,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text("title_ask_acception_geolocation".tr,
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: AppStyle.txtPoppinsBold14Red400.copyWith(
                      height: getVerticalSize(1.00),
                      fontSize: 18,
                    )),
                SizedBox(
                  height: 20,
                ),
                Text("msg_ask_acception_geolocation_client".tr,
                    overflow: TextOverflow.clip,
                    textAlign: TextAlign.center,
                    style: AppStyle.txtPoppinsRegular30
                        .copyWith(height: getVerticalSize(1.50), fontSize: 16)),
                SizedBox(
                  height: 20,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomButton(
                      height: 54,
                      width: size.width * 0.35,
                      text: "lbl_refused".tr,
                      margin: getMargin(
                        top: 26,
                        bottom: 5,
                      ),
                      variant: ButtonVariant.OutlineBlueGrey800,
                      fontStyle: ButtonFontStyle.PoppinsBold16White,
                      alignment: Alignment.center,
                      onTap: () {
                        Get.back();
                      },
                    ),
                    CustomButton(
                      height: 54,
                      width: size.width * 0.35,
                      text: "lbl_accepted".tr,
                      margin: getMargin(
                        top: 26,
                        bottom: 5,
                      ),
                      variant: ButtonVariant.OutlineIndigo300,
                      fontStyle: ButtonFontStyle.PoppinsBold16Indigo300,
                      alignment: Alignment.center,
                      onTap: () async {
                        LocationPermission permission;

                        permission = await Geolocator.requestPermission();
                        if (permission == LocationPermission.denied) {
                          return Future.error('Location permissions are denied');
                        }

                        Get.back();
                      },
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ));
}

formatDate(var date) {
  /// Convert into local date format.
  var localDate = DateTime.parse(date).toLocal();

  /// inputFormat - format getting from api or other func.
  /// e.g If 2021-05-27 9:34:12.781341 then format should be yyyy-MM-dd HH:mm
  /// If 27/05/2021 9:34:12.781341 then format should be dd/MM/yyyy HH:mm
  var inputFormat = DateFormat('yyyy-MM-dd HH:mm');
  var inputDate = inputFormat.parse(localDate.toString());

  /// outputFormat - convert into format you want to show.
  var outputFormat = DateFormat('dd-MM-yyyy | HH:mm');
  var outputDate = outputFormat.format(inputDate);

  return outputDate.toString();
}

currentPosition() async {
  Position position = await determinePosition();
  print("position " + position.toString());

  return LatLng(position.latitude, position.longitude);
}

Future<String?> getCityName({required double lat, required double lng}) async {
  final String apiUrl =
      'https://maps.googleapis.com/maps/api/geocode/json?latlng=$lat,$lng&key=AIzaSyDX4MVyTaZuPq_c30dr7jKbIoFSjTzMo4Q';
  final response = await http.get(Uri.parse(apiUrl));
  if (response.statusCode == 200) {
    final decoded = json.decode(response.body);
    final results = decoded['results'];
    if (results.isNotEmpty) {
      return results[0]['formatted_address'];
    }
  }
  return null;
}

String getDay(String date) {
  date = formatDate(date);
  List<String> expressions = date.split('|');
  return expressions[0].trim();
}

String getHour(String date) {
  date = formatDate(date);
  List<String> expressions = date.split('|');
  return expressions[1].trim();
}

dynamic convertStringToJson(String jsonString) {
  final jsonData = json.decode(jsonString);
  return jsonData;
}

String extractDate(String dateTimeString) {
  DateTime dateTime = DateTime.parse(dateTimeString);
  String date = dateTime.toIso8601String().split('T')[0];
  return date;
}

updateFcmToken(user_id, fcm_token) {
  String updateUserUrl = '$completeRegistrationUrl/' + user_id;
  Map<String, dynamic> map = {
    "fcm_token": fcm_token,
  };
  final apiClient = ApiClient();
  apiClient.patchFromApi(updateUserUrl, map);
}

badgetStatus(status) {
  print("badge status : " + status.toString());
  switch (status) {
    case "pending":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: ColorConstant.orange600,
            borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_pending".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
    case "accepted":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.lightGreen, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_accepted".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
    case "start":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.blueAccent, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_start".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
    case "end":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.green, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_end".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
      case "stopped":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.red, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_stopped".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
      case "zem_before_started":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.orange, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_waiting_start".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
    case "zem_before_ended":
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: Colors.purple, borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_waiting_end".tr,
          style: TextStyle(color: Colors.white),
        ),
      );

    default:
      return Container(
        padding: EdgeInsets.only(right: 10, left: 10),
        decoration: BoxDecoration(
            color: ColorConstant.orange600,
            borderRadius: BorderRadius.circular(50)),
        child: Text(
          "lbl_race_pending".tr,
          style: TextStyle(color: Colors.white),
        ),
      );
  }
}

formatNumber(value, number) {
  return value.toStringAsFixed(number);
}

String timeAgoFormat(dateString) {
  DateTime dateTime = DateTime.parse(dateString).toLocal();
  timeago.setLocaleMessages('fr', timeago.FrMessages());

  String timeAgo = timeago.format(dateTime, locale: 'fr');
  print(timeAgo);
  return timeAgo;
}

String timeBetween(
  startDateString,
  endDateString,
) {
  DateTime start = DateTime.parse(startDateString).toLocal();
  DateTime end = DateTime.parse(endDateString).toLocal();

  Duration difference = end.difference(start);
  int days = difference.inDays;
  int hours = difference.inHours % 24;
  int minutes = difference.inMinutes % 60;
  int seconds = difference.inSeconds % 60;
  return "$hours h · $minutes min · $seconds s";
}

String getFormattedDate(String createdAt) {
  DateTime dateTime = DateTime.parse(createdAt).toUtc(); // Parse la date
  tz.initializeTimeZones();
  final beninZone = tz.getLocation('Africa/Porto-Novo');
  final ourTime = tz.TZDateTime.from(dateTime, beninZone);
  final formatted = DateFormat('EEE. dd MMM yyyy', 'fr_FR').format(ourTime);
  return formatted;
}

String getFormattedDateTime(String createdAt) {
  DateTime dateTime = DateTime.parse(createdAt).toUtc();
  tz.initializeTimeZones();
  final beninZone = tz.getLocation('Africa/Porto-Novo');
  final ourTime = tz.TZDateTime.from(dateTime, beninZone);
  final formatted =
      DateFormat('EEE. dd-MM-yyyy à HH:mm:ss', 'fr_FR').format(ourTime);

  return formatted; // Formate la date
}

String getFormattedTime(String createdAt) {
  DateTime dateTime = DateTime.parse(createdAt).toUtc();
  tz.initializeTimeZones();
  final beninZone = tz.getLocation('Africa/Porto-Novo');
  final ourTime = tz.TZDateTime.from(dateTime, beninZone);
  final formatted = DateFormat('HH:mm:ss', 'fr_FR').format(ourTime);
  return formatted; // Formate l'heure
}

String getInitials(String firstName, String lastName) {
  // Prend le premier caractère du prénom
  String firstInitial = firstName.isNotEmpty
      ? firstName.trim().split(' ')[0][0].toUpperCase()
      : '';

  // Prend le premier caractère du nom
  String lastInitial =
      lastName.isNotEmpty ? lastName.trim()[0].toUpperCase() : '';

  return '$firstInitial$lastInitial';
}

String getYoutubeVideoId(String url) {
  final uri = Uri.parse(url);
  if (uri.queryParameters.containsKey('v')) {
    return uri.queryParameters['v']!;
  }
  return url.split('/').last;
}

getValue(value) {
  return (value == null || value == "") ? 0 : int.parse(value);
}

getDoubleValue(value) {
  return (value == null || value == "") ? 0 : double.parse(value);
}

String getMessageDateLabel(String dateStr) {
  DateTime messageDate = DateTime.parse(dateStr);
  DateTime now = DateTime.now();
  DateTime today = DateTime(now.year, now.month, now.day);
  DateTime messageDay =
      DateTime(messageDate.year, messageDate.month, messageDate.day);

  Duration difference = today.difference(messageDay);

  if (difference.inDays == 0) {
    return "Aujourd'hui";
  } else if (difference.inDays == 1) {
    return "Hier";
  } else if (difference.inDays < 7) {
    return "Il y a ${difference.inDays} jours";
  } else if (difference.inDays < 14) {
    return "Il y a une semaine";
  } else if (difference.inDays < 30) {
    int weeks = (difference.inDays / 7).floor();
    return "Il y a $weeks semaines";
  } else {
    return "${messageDate.day}/${messageDate.month}/${messageDate.year}";
  }
}

String getDateKey(String dateStr) {
  DateTime date = DateTime.parse(dateStr);
  return "${date.year}-${date.month}-${date.day}";
}

String getRemainingDays(String expirationDateStr) {
  DateTime expirationDate = DateTime.parse(expirationDateStr).toLocal();
  DateTime now = DateTime.now();

  Duration difference = expirationDate.difference(now);
  int remainingDays = difference.inDays;

  if (remainingDays < 0) {
    return "Compte expiré";
  } else if (remainingDays == 0) {
    // Si c'est le même jour, calculons les heures restantes
    int remainingHours = difference.inHours;
    if (remainingHours > 0) {
      return "$remainingHours h";
    } else {
      // Si moins d'une heure, affichons les minutes
      int remainingMinutes = difference.inMinutes;
      return "$remainingMinutes min";
    }
  } else if (remainingDays == 1) {
    return "Expire demain";
  } else {
    return "$remainingDays j";
  }
}
