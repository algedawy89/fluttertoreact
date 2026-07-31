import 'package:get/get.dart';

class ApiService extends GetConnect {
  static const String baseUrlString = "https://api.alkarmoshi-restaurants.com/v1";

  @override
  void onInit() {
    httpClient.baseUrl = baseUrlString;
    httpClient.timeout = const Duration(seconds: 30);
    
    // Request Authenticated Header Interceptor
    httpClient.addRequestModifier<dynamic>((request) {
      request.headers['Authorization'] = 'Bearer dummy_token_alkarmoshi';
      request.headers['Accept'] = 'application/json';
      return request;
    });

    // Response Logger / Error Handling Interceptor
    httpClient.addResponseModifier((request, response) {
      if (response.hasError) {
        Get.log("API Error [${response.statusCode}]: ${response.statusText}");
      }
      return response;
    });

    super.onInit();
  }

  // Generic HTTP GET method stub
  Future<Response<T>> getApi<T>(String path, {Map<String, String>? headers, Map<String, dynamic>? query}) async {
    return await get(path, headers: headers, query: query);
  }

  // Generic HTTP POST method stub
  Future<Response<T>> postApi<T>(String path, dynamic body, {Map<String, String>? headers}) async {
    return await post(path, body, headers: headers);
  }
}
