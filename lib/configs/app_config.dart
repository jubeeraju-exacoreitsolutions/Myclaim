class AppConfig {
  // --------------------------local-----------------------------------------
  // static const String baseUrl = 'http://65.0.187.111';                      //test url
  // static const String imageBaseUrl = 'http://65.0.187.111/storage/app/';
  // static const String imageLiveBaseUrl = 'http://65.0.187.111/storage/';

  //https://claimdemo.mygoal.biz/

  //-----------------------demo url-----------------------------------------/
  static const String baseUrl = 'https://claimdemo.mygoal.biz';
  static const String imageBaseUrl =
      'https://claimdemo.mygoal.biz/storage/app/';
  static const String imageLiveBaseUrl =
      'https://claimdemo.mygoal.biz/storage/';

  //-----------------------live url-----------------------------------------
  // static const String baseUrl = 'https://claims.mygoal.biz'; //
  // static const String imageBaseUrl = 'https://claims.mygoal.biz/storage/app/';
  // static const String imageLiveBaseUrl = 'https://claims.mygoal.biz/storage/';

  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  static const Map<String, String> headersMultipart = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': 'application/json',
  };
}
