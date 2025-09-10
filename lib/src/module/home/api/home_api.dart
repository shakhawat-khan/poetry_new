import 'package:http/http.dart';
import 'package:poetry/src/api/api_service.dart';
import 'package:poetry/src/api/base_url.dart';

Future<Response?> getAllAuthor() async {
  final response = ApiClient().getData(url: author);
  return response;
}

Future<Response?> getRandomPoem() async {
  final response = ApiClient().getData(url: randomPoem);
  return response;
}
