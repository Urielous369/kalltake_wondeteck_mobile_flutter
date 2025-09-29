import 'dart:convert';

import 'package:zpickup_mobile/core/app_export.dart';
import 'package:dio/dio.dart' as Dio;
import '../functions/Functions.dart';

class ApiClient extends GetConnect {
  Future<dynamic> getFromApi(url, {Map<String, dynamic>? parameters}) async {
    print("get request : " + url);
    print(parameters.toString());
    try {
      Dio.Dio dio = new Dio.Dio();
      dio.options.headers = await setHeadersWithToken();
      var response = await dio.get(url, queryParameters: parameters);
      var apiResponse = response.data;
      print("api get response  " + url + " : " + apiResponse.toString());
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("get response error : " + e.response.toString());
      // errorFormSnackBar(map, jsonDecode(json), e.response?.statusCode);
      print(jsonDecode(json));
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? " "
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> postFromApi(url, dynamic map) async {
    print("post request : " + url);
    print(map.toString());
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> map2 = await setHeadersWithToken();
      print("voici le token ${map2["Authorization"]}");
      var response =
          await dio.post(url, data: map, options: Dio.Options(headers: map2));
      var apiResponse = response.data;
      print("post response : " + apiResponse.toString());
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("post response error : " + json);
      // errorFormSnackBar(map, jsonDecode(json), e.response?.statusCode);
      //   print(jsonDecode(json));
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? "Something wrong"
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> putFromApi(url, Map<String, dynamic> map) async {
    print("post request : " + url);
    print(map.toString());
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> map2 = await setHeadersWithToken();
      print("voici le token ${map2["Authorization"]}");
      var response =
          await dio.put(url, data: map, options: Dio.Options(headers: map2));
      var apiResponse = response.data;
      print("post response : " + apiResponse.toString());
      if (apiResponse.containsKey("errors")) {
        var errors = apiResponse["errors"];
        errors.forEach((k, v) =>
            appSnackBar("error", "update_user_failed".tr, v["message"]));
      }
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("post response error : " + json);
      // errorFormSnackBar(map, jsonDecode(json), e.response?.statusCode);
      //   print(jsonDecode(json));
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? " "
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> patchFromApi(url, Map<String, dynamic> map) async {
    print("patch request : " + url);
    print(map.toString());
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> map2 = await setHeadersWithToken();
      print("voici le token ${map2["Authorization"]}");
      var response =
          await dio.patch(url, data: map, options: Dio.Options(headers: map2));
      var apiResponse = response.data;
      print("patch response : " + apiResponse.toString());
      if (apiResponse.containsKey("errors")) {
        var errors = apiResponse["errors"];
        errors.forEach((k, v) =>
            appSnackBar("error", "update_user_failed".tr, v["message"]));
      }
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("post response error : " + json);
      // errorFormSnackBar(map, jsonDecode(json), e.response?.statusCode);
      //   print(jsonDecode(json));
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? " "
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> postWithFileFromApi(url, Dio.FormData formData) async {
    print("post request : " + url);
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> map2 = await setHeadersWithToken();
      print("voici le token ${map2["Authorization"]}");
      var response = await dio.post(url,
          data: formData, options: Dio.Options(headers: map2));
      var apiResponse = response.data;
      print("post response : " + apiResponse.toString());
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("post response error : " + json);
      // errorFormSnackBar(map, jsonDecode(json), e.response?.statusCode);
      //   print(jsonDecode(json));
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? " "
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> patchWithFileFromApi(url, Dio.FormData formData) async {
    print("patch request : " + url);
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> map2 = await setHeadersWithToken();
      print("voici le token ${map2["Authorization"]}");
      var response = await dio.patch(url,
          data: formData, options: Dio.Options(headers: map2));
      var apiResponse = response.data;
      print("patch response : " + apiResponse.toString());
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("patch response error : " + json);
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? " "
            : jsonDecode(json)['message'].toString()
      };
    }
  }

  Future<dynamic> deleteFromApi(String url) async {
    print("delete request : " + url);
    try {
      Dio.Dio dio = new Dio.Dio();
      Map<String, dynamic> headers = await setHeadersWithToken();
      print("voici le token ${headers["Authorization"]}");

      var response =
          await dio.delete(url, options: Dio.Options(headers: headers));

      var apiResponse = response.data;
      print("delete response : " + apiResponse.toString());
      return {"result": apiResponse};
    } on Dio.DioError catch (e) {
      var json = e.response.toString();
      print("delete response error : " + json);
      return {
        "result": null,
        "error": jsonDecode(json) == null
            ? "Une erreur est survenue"
            : jsonDecode(json)['message'].toString()
      };
    }
  }
}
