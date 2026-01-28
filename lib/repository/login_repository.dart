import 'package:api_project/services/login_service.dart';

class LoginRepository extends LoginService{
  final WCLoginService _wcLoginService = WCLoginService();

  @override
  Future<bool> login(String username, String password) async{
    return await _wcLoginService.login(username,  password);
  }
}