import 'package:dio/dio.dart';
import '../config/endpoints.dart';

class TabsApi {
  final Dio _dio;
  TabsApi(this._dio);

  Future<Map<String, dynamic>> getTabList() async {
    final response = await _dio.get(Endpoints.tabs);
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> getTabDetails() async {
    final response = await _dio.get(Endpoints.tabDetails);
    return Map<String, dynamic>.from(response.data as Map);
  }

  Future<Map<String, dynamic>> getTabDetailsById(String id) async {
    final response = await _dio.get(Endpoints.tabDetailsById(id));
    return Map<String, dynamic>.from(response.data as Map);
  }
}















