import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:api_project/constant/endpoints.dart';
import 'package:api_project/domain/models/auth_data_model.dart';
import 'package:api_project/extension.dart';
import 'package:api_project/infrastructure/api_exception.dart';
import 'package:api_project/services/preferences_service.dart';
import 'package:http/http.dart' as http;

abstract class LoginService {
  Future<bool> login(String username, String password);
}

class WCLoginService extends LoginService {
  @override
  Future<bool> login(String username, String password) async {
    try {
      Uri uri = Uri.parse(Endpoints.login);
      http.Response response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(Duration(seconds: 30));
      if (response.isApiSuccessful) {
        Map<String, dynamic> res = jsonDecode(response.body);
        AuthDataModel model = AuthDataModel.fromJson(res);
        PreferencesService.setAccessToken(model.accessToken ?? '');
        return true;
      } else {
        throw ApiException('POST', response.statusCode, response.body);
      }
    } on SocketException {
      throw Exception('No Internet Connection');
    } on TimeoutException {
      throw Exception('Please Try Again');
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
