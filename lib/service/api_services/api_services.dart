// service/api_services/api_services.dart
import 'package:http/http.dart' as http;
import 'package:shopping_cart/ap_config/ap_config.dart';



class ApiServices {
  static Future<String?> getData(String enpointUrl) async {
    final url = Uri.parse("${AppConfig.baseUrl}$enpointUrl");
    final response = await http.get(url);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return response.body;
    }
    return null;
  }

  void postData() {}
  void putData() {}
  void patchData() {}
  void deleteData() {}
}