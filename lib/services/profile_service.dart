import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:profile_explorer/models/profile_model.dart';

class ProfileService {
  final http.Client client = http.Client();

  Future<List<ProfileModel>> fetchProfiles({int results = 20}) async {
    final uri = Uri.parse('https://randomuser.me/api/?results=$results');
    final response = await client.get(
      uri,
      headers: {'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonData = json.decode(response.body);
      final List resultsList = jsonData['results'] as List;

      return resultsList.map((e) => ProfileModel.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch profiles');
    }
  }
}
