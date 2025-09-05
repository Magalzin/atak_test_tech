import 'dart:convert';

import 'package:http/http.dart' as http;

abstract interface class IScrappingDataSource {
  Future<List<Map<String, dynamic>>> getJsonFromBackend(String query);
}

class ScrappignDataSource implements IScrappingDataSource {
  static const numberOfItemsToFetch = 20;
  static const localHttpPath = "http://localhost:5021/";
  static const androidSimulatorHttpPath = "http://10.0.2.2:5021/";
  //  http://<IP-do-computador>:5021
  //  tem que estar na mesma rede para rodar e pegar o back-end localmente
  //  lembre-se de mudar o ip no ios/Runner/Info.plist e no android/app/src/main/AndroidManifest.xml
  static const usbOrWifiDeviceHttpPath = "http://192.168.110.22:5021/";

  ScrappignDataSource();

  @override
  Future<List<Map<String, dynamic>>> getJsonFromBackend(String query) async {
    final response = await http.get(Uri.parse('${usbOrWifiDeviceHttpPath}search?query=$query&count=$numberOfItemsToFetch'));

    if (response.statusCode == 200) {
      final jsonData = response.body;
      List<dynamic> decoded = jsonDecode(jsonData);
      List<Map<String, dynamic>> result = decoded
          .map((item) => item as Map<String, dynamic>)
          .toList();
      return result;
    } else {
      throw Exception('Failed to load data');
    }
  }
}