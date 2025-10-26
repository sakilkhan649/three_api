import 'package:http/http.dart' as http;
import 'package:three_api/Models/Post_ditails_model.dart';
import 'package:three_api/Utils/Apiendpoints.dart';
import 'dart:convert';
import '../Models/postModel.dart';

class ApiServices {
  static Future<List<Factorymodel>?> fetcData() async {
    try {
      final response = await http.get(ApiEndpoints.allpost);
      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        final postList = jsonData["products"] as List;
        return postList
            .map((postJson) => Factorymodel.fromJson(postJson))
            .toList();
      } else {
        print("Failed with status ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Error: $e");
      return null;
    }
  }

  static Future<PostDitailsModel?> getSinglepost(String id) async {
    try {
      final url = Uri.parse("${ApiEndpoints.singlepost}/$id");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return PostDitailsModel.fromJson(decoded);
      } else {
        print("Failed with status: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("Error fetching single post: $e");
      return null;
    }
  }
}
