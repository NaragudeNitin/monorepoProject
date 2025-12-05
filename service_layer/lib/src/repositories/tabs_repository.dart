import 'package:network_layer/network_layer.dart';
import '../models/tabs/wallet_tab.dart';
import '../models/tabs/wallet_details.dart';

class TabsRepository {
  late final NetworkConfig _config;

  TabsRepository({String baseUrl = 'https://api.mock'}) {
    _config = NetworkConfig(baseUrl: baseUrl, useMockApi: true);
    HttpEngine.init(
      networkConfig: _config,
      httpEngineResponseCode: _DefaultHttpCodes(),
      retryCount: 3,
      retryDelayMs: 1500,
    );
  }

  Future<List<WalletTab>> fetchTabs() async {
    final response = await HttpEngine.call(
      payload: const HttpEnginePayload(
        url: Endpoints.tabs,
        requestType: RequestType.get,
        shouldRetry: true,
      ),
    );
    final map = response.decodedResponse ?? {};
    final List data = map['data'] as List;
    return data
        .map((e) => WalletTab.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  Future<List<WalletDetails>> fetchTabDetails() async {
    final response = await HttpEngine.call(
      payload: const HttpEnginePayload(
        url: Endpoints.tabDetails,
        requestType: RequestType.get,
        shouldRetry: true,
      ),
    );
    final map = response.decodedResponse ?? {};
    final List data = map['data'] as List;
    return data
        .map((e) => WalletDetails.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList(growable: false);
  }

  Future<WalletDetails?> fetchTabDetailsById(String id) async {
    final response = await HttpEngine.call(
      payload: HttpEnginePayload(
        url: Endpoints.tabDetailsById(id),
        requestType: RequestType.get,
        shouldRetry: true,
      ),
    );
    final map = response.decodedResponse ?? {};
    final data = map['data'];
    if (data == null) return null;
    return WalletDetails.fromMap(Map<String, dynamic>.from(data as Map));
  }
}

class _DefaultHttpCodes extends HttpEngineResponseCode {}

