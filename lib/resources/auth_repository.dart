<<<<<<< HEAD


import 'package:travel_claim/configs/api_constants.dart';
import 'package:travel_claim/models/token_response.dart';
import 'package:travel_claim/models/user.dart';
=======
import 'package:travel_claim/models/user.dart';
import 'package:travel_claim/configs/api_constants.dart';
import 'package:travel_claim/models/token_response.dart';
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
import 'package:travel_claim/utils/api_base_helper.dart';
import 'package:travel_claim/utils/shared_preferences_data_provider.dart';

class AuthRepository {
  late final ApiBaseHelper _api = ApiBaseHelper();

  late final _preferences = SharedPreferencesDataProvider();

<<<<<<< HEAD

=======
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  Future<String> getAccessToken() async {
    return await _preferences.getAccessToken();
  }

  Future<void> saveAccessToken(String token) async {
    _preferences.saveAccessToken(token);
  }

<<<<<<< HEAD

=======
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  Future<void> saveIsGuestUser(bool guest) async {
    _preferences.saveIsGuestUser(guest);
  }

  Future<bool> getIsGuestUser() async {
<<<<<<< HEAD
   return await _preferences.getIsGuestUser();
  }


=======
    return await _preferences.getIsGuestUser();
  }

>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  Future<String> getRefreshToken() async {
    return await _preferences.getRefreshToken();
  }

  Future<void> saveRefreshToken(String token) async {
    _preferences.saveRefreshToken(token);
  }

  Future<bool> logoutUser() async {
    String refreshToken = await _preferences.getRefreshToken();
<<<<<<< HEAD
    await _api.post(ApiConstants.logout,headers: {},body: {'random_string':refreshToken});
    return true;
  }

  Future<TokenResponse> login(String username,String password) async {
    var body =  {
      "emp_id": username,
      "password": password
    };
    final response = await _api.post(ApiConstants.login,body: body,headers: {});
=======
    await _api.post(ApiConstants.logout,
        headers: {}, body: {'random_string': refreshToken});
    return true;
  }

  Future<TokenResponse> login(String username, String password) async {
    var body = {"emp_id": username, "password": password};
    final response =
        await _api.post(ApiConstants.login, body: body, headers: {});
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
    return TokenResponse.fromJson(response);
  }

  Future<UserResponse> getUser() async {
<<<<<<< HEAD
    final response = await _api.get(ApiConstants.profile,headers: {});
    return UserResponse.fromJson(response);
  }

=======
    final response = await _api.get(ApiConstants.profile, headers: {});
    return UserResponse.fromJson(response);
  }
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
}
