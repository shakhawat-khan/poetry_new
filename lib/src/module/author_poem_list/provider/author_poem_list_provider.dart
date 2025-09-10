import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:poetry/src/module/author_poem_list/api/author_poem_list_api.dart';
import 'package:poetry/src/module/home/model/random_poem_list_model.dart';

class AuthorAllPoemNotifier extends AsyncNotifier<List<RandomPoemListModel>> {
  @override
  FutureOr<List<RandomPoemListModel>> build() async {
    state = const AsyncLoading();

    Response? response =
        await getAuthorAllPoem(authorName: ref.watch(authorNameProvider)!);
    if (response == null) {
      state = const AsyncError('Error in provider', StackTrace.empty);
      return []; // empty list if no response
    }

    final List<dynamic> decoded = jsonDecode(response.body);
    final poems = decoded
        .map((e) => RandomPoemListModel.fromJson(e as Map<String, dynamic>))
        .toList();

    state = AsyncData(poems);
    return poems;
  }
}

final authorAllPoemProvider =
    AsyncNotifierProvider<AuthorAllPoemNotifier, List<RandomPoemListModel>>(
        AuthorAllPoemNotifier.new);

final authorNameProvider = StateProvider<String?>((ref) {
  return;
});
