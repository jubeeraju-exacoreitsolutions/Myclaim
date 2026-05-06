class AppConfig {
  // static const String baseUrl = 'https://13.232.65.165'; //live url

  // --------------------------Your local url-----------------------------------------

  static const String baseUrl = 'http://65.0.187.111';                      //test url
  static const String imageBaseUrl = 'http://65.0.187.111/storage/app/';
  static const String imageLiveBaseUrl = 'http://65.0.187.111/storage/';

  //-----------------------First live url-----------------------------------------
  // static const String baseUrl = 'https://claims.mygoal.biz'; //live url
  // static const String imageBaseUrl = 'https://claims.mygoal.biz/storage/app/';
  // static const String imageLiveBaseUrl = 'https://claims.mygoal.biz/storage/';

  // ------------------------Second live url-----------------------------------------
  // static const String baseUrl = 'https://claimstest.mygoal.biz';
  // static const String imageBaseUrl =
  //     'https://claimstest.mygoal.biz/storage/app/';
  // static const String imageLiveBaseUrl =
  //     'https://claimstest.mygoal.biz/storage/';

  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  static const Map<String, String> headersMultipart = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': 'application/json',
  };
}
