import 'package:three_api/Utils/Config.dart';

class ApiEndpoints {
  static const String apiurl = "${Appconfig.baseUrl}/products";
  static Uri allpost = Uri.parse("$apiurl?limit=100&skip=0");
  static String singlepost = apiurl;
}
