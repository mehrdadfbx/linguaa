import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../../core/error/exceptions.dart';
import '../models/level_detail_model.dart';

class LevelRemoteDataSource {
  static const baseUrl = "https://linguaaio.com/api";

  Future<LevelDetailModel> getLevel(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/levels/$id"));

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      return LevelDetailModel.fromJson(json["Data"]["level"]);
    }

    throw ServerException("Failed ${response.statusCode}");
  }
}
