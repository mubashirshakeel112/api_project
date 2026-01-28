import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

abstract class _Key{
  static const String accessToken = 'accessToken';
  static const String refreshAccessToken = 'refreshAccessToken';

  static Map<String, dynamic> defaultValue = {
    _Key.accessToken: '',
    _Key.refreshAccessToken: ''
  };
}

class PreferencesService{
  static final _preference = PreferencesService._internal();

  PreferencesService._internal();

  factory PreferencesService() => _preference;

  static late final SharedPreferences _instance;

  /// Set Access Token Initial Value is Empty
  static final String initialAccessTokenValue = _Key.defaultValue[_Key.accessToken];
  /// Set Refresh Token Initial Value is Empty
  static final String initialRefreshAccessTokenValue = _Key.defaultValue[_Key.refreshAccessToken];
  /// Set Theme Key
  static const String themeStatus = 'THEMESTATUS';

  /// Check Token Availability
  static bool get isTokenAvailable => accessToken.isNotEmpty;

  /// Initialize
  static Future<void> init() async{
    try{
      _instance = await SharedPreferences.getInstance();
    }catch(e){
      log('Error: $e');
      rethrow;
    }
  }

  /// Set Access Token
  static Future<void> setAccessToken(String value) async{
    await _instance.setString(_Key.accessToken, value);
  }

  /// Get Access Token
  static String get accessToken{
    return _instance.getString(_Key.accessToken) ?? initialAccessTokenValue;
  }

  /// Set Refresh Token
  static Future<void> setRefreshToken(String value) async{
    await _instance.setString(_Key.refreshAccessToken, value);
  }

  /// Get Refresh Token
  static String get refreshToken{
    return _instance.getString(_Key.refreshAccessToken) ?? initialRefreshAccessTokenValue;
  }

  /// Set Theme
  static Future<void> setTheme(bool value) async{
    await _instance.setBool(themeStatus, value);
  }

  /// Get Theme Status
  static bool get theme{
    return _instance.getBool(themeStatus) ?? false;
  }

  /// Clear
  static Future<bool> clear() async{
    return await _instance.clear();
  }
}