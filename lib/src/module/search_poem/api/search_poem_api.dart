import 'dart:convert';
import 'package:http/http.dart';
import 'package:poetry/src/api/api_service.dart';
import 'package:poetry/src/api/base_url.dart';
import 'package:poetry/src/module/home/model/random_poem_list_model.dart';

Future<Response?> getSearchLines({required String searchData}) async {
  final response =
      await ApiClient().getData(url: '$searchLine,poemcount/$searchData;50');

  // ✅ Handle not found
  if (response.statusCode == 404) {
    return Response("[]", 404); // return empty list as body
  }
  return response;
}

Future<Response?> getSearchAuthor({required String searchData}) async {
  final response = await ApiClient().getData(url: '$searchAuthor/$searchData');

  if (response.statusCode == 404) {
    return Response("[]", 404);
  }
  return response;
}

Future<Response?> getSearchTitle({required String searchData}) async {
  final response = await ApiClient().getData(url: '$searchTitle/$searchData');

  if (response.statusCode == 404) {
    return Response("[]", 404);
  }
  return response;
}

// ✅ Safe parser
List<RandomPoemListModel> decodePoems(String responseBody) {
  if (responseBody.isEmpty) return [];
  try {
    final List<dynamic> decoded = jsonDecode(responseBody);
    return decoded
        .map((e) => RandomPoemListModel.fromJson(e as Map<String, dynamic>))
        .toList();
  } catch (_) {
    return []; // fallback in case of invalid JSON
  }
}
