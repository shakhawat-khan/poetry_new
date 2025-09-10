import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:poetry/src/module/home/api/home_api.dart';
import 'package:poetry/src/module/home/model/all_author_list_model.dart';
import 'package:poetry/src/module/home/model/random_poem_list_model.dart';

class AllAuthorNotifier extends AutoDisposeAsyncNotifier<AllAuthorModel?> {
  @override
  FutureOr<AllAuthorModel?> build() async {
    state = const AsyncLoading();

    Response? response = await getAllAuthor();

    // talker.debug('machine_breakdown_status_data_in_provider_build: $machineStatusResult');
    if (response == null) {
      state = const AsyncError('Error in  provider', StackTrace.empty);
      return null;
    }
    AllAuthorModel? readingBookModel = AllAuthorModel.fromJson(
      jsonDecode(response.body),
    );
    state = AsyncData(readingBookModel);

    return readingBookModel;
  }
}

final allAuthorProvider =
    AsyncNotifierProvider.autoDispose<AllAuthorNotifier, AllAuthorModel?>(
  AllAuthorNotifier.new,
);

class RandomPoemNotifier extends AsyncNotifier<List<RandomPoemListModel>> {
  @override
  FutureOr<List<RandomPoemListModel>> build() async {
    state = const AsyncLoading();

    Response? response = await getRandomPoem();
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

final randomPoemProvider =
    AsyncNotifierProvider<RandomPoemNotifier, List<RandomPoemListModel>>(
        RandomPoemNotifier.new);
