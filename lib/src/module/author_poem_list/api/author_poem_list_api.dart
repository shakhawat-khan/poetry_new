import 'package:http/http.dart';
import 'package:poetry/src/api/api_service.dart';
import 'package:poetry/src/api/base_url.dart';

Future<Response?> getAuthorAllPoem({required String authorName}) async {
  final response = ApiClient().getData(url: '$author/$authorName');
  return response;
}
