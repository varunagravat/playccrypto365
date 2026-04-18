import 'package:dio/dio.dart';
import '../models/game_model.dart';
import '../models/game_category_model.dart';

class ApiService {
  static const String _baseUrl = 'https://useruatapi.coinbet91.com/api';
  static const String _cdnBase = 'https://cdn.coinbet91.com/P65';
  static const String _siteCode = 'P65';

  late final Dio _dio;

  ApiService() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Add logging interceptor in debug mode
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => print(obj),
      ),
    );
  }

  /// Fetch all games from CDN
  Future<List<GameModel>> getAllGames() async {
    try {
      final response = await _dio.get('$_cdnBase/gamelist/allgames_v2.json');
      if (response.statusCode == 200 && response.data is List) {
        return (response.data as List)
            .map((json) => GameModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Fetch exclusive/turnover game list
  Future<List<GameModel>> getTurnoverGames() async {
    try {
      final response = await _dio.get(
        '$_baseUrl/GameV1/GetTurnoverGameList',
        queryParameters: {
          'GameCategory': 'turnover',
          'SiteCode': _siteCode,
        },
      );
      if (response.statusCode == 200) {
        final data = response.data;
        if (data is List) {
          return data
              .map((json) => GameModel.fromJson(json as Map<String, dynamic>))
              .toList();
        } else if (data is Map && data['data'] is List) {
          return (data['data'] as List)
              .map((json) => GameModel.fromJson(json as Map<String, dynamic>))
              .toList();
        }
      }
      return [];
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Fetch game names by language
  Future<Map<String, String>> getGameNamesByLanguage({
    String languageCode = 'en',
  }) async {
    try {
      final response = await _dio.get(
        '$_baseUrl/common/GetGameNameByLanguage',
        queryParameters: {'SiteCode': _siteCode},
        options: Options(
          headers: {'LanguageCode': languageCode},
        ),
      );
      if (response.statusCode == 200 && response.data is List) {
        final Map<String, String> names = {};
        for (var item in (response.data as List)) {
          if (item is Map && item['gameId'] != null && item['name'] != null) {
            names[item['gameId'].toString()] = item['name'].toString();
          }
        }
        return names;
      }
      return {};
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Login API call
  Future<Map<String, dynamic>> login({
    required String username,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/auth/login',
        data: {
          'username': username,
          'password': password,
          'siteCode': _siteCode,
        },
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Register API call
  Future<Map<String, dynamic>> register({
    required String whatsappNumber,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        '$_baseUrl/auth/register',
        data: {
          'phone': whatsappNumber,
          'email': email,
          'password': password,
          'siteCode': _siteCode,
        },
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please check your internet.';
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        if (statusCode == 401) return 'Unauthorized. Please login again.';
        if (statusCode == 404) return 'Resource not found.';
        if (statusCode != null && statusCode >= 500) {
          return 'Server error. Please try again later.';
        }
        return 'Request failed with status: $statusCode';
      case DioExceptionType.cancel:
        return 'Request was cancelled.';
      default:
        return 'Network error. Please check your connection.';
    }
  }
}
