class AppConfig {
  // static const String baseUrl = 'https://13.232.65.165'; //live url
  static const String baseUrl = 'https://claims.mygoal.biz'; //live url
  static const String imageBaseUrl = 'https://claims.mygoal.biz/storage/app/';
  static const String imageLiveBaseUrl = 'https://claims.mygoal.biz/storage/';

  // static const String baseUrl = 'https://43.205.38.30';                      //test url
  // static const String imageBaseUrl = 'https://43.205.38.30/storage/app/';
<<<<<<< HEAD
  //   static const String imageLiveBaseUrl = 'https://43.205.38.30/storage/';
=======
  // static const String imageLiveBaseUrl = 'https://43.205.38.30/storage/';
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };static const Map<String, String> headersMultipart = {
    'Content-Type': 'application/x-www-form-urlencoded',
    'Accept': 'application/json',
  };
}

