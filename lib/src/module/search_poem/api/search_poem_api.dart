import 'dart:convert';

import 'package:http/http.dart';
import 'package:poetry/src/api/api_service.dart';
import 'package:poetry/src/api/base_url.dart';
import 'package:poetry/src/module/home/model/random_poem_list_model.dart';

Future<Response?> getSearchLines({required String searchData}) async {
  final response =
      await ApiClient().getData(url: '$searchLine,poemcount/$searchData;50');
  return response;
}

Future<Response?> getSearchAuthor({required String searchData}) async {
  final response = await ApiClient().getData(url: '$searchAuthor/$searchData');
  return response;
}

Future<Response?> getSearchTitle({required String searchData}) async {
  final response = await ApiClient().getData(url: '$searchTitle/$searchData');
  return response;
}

// top-level function (not inside a class)
List<RandomPoemListModel> decodePoems(String responseBody) {
  final List<dynamic> decoded = jsonDecode(responseBody);
  return decoded
      .map((e) => RandomPoemListModel.fromJson(e as Map<String, dynamic>))
      .toList();
}
