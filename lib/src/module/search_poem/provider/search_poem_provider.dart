import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart';
import 'package:poetry/src/module/home/model/random_poem_list_model.dart';
import 'package:poetry/src/module/search_poem/api/search_poem_api.dart';
import 'package:poetry/src/provider/global_provider.dart';

class SearchNotifier extends AsyncNotifier<List<RandomPoemListModel>> {
  @override
  FutureOr<List<RandomPoemListModel>> build() async {
    return [];
  }

  Future<void> searchLines() async {
    state = const AsyncLoading();

    final searchText =
        ref.read(textControllerProvider('searchTextfield')).text.trim();

    if (searchText.isEmpty) {
      state = const AsyncData([]);
      return;
    }

    try {
      final response = await getSearchLines(searchData: searchText);

      // ✅ run parsing in background isolate
      final poems = await compute(decodePoems, response!.body);

      state = AsyncData(poems);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> searchAuthor() async {
    state = const AsyncLoading();

    final searchText =
        ref.read(textControllerProvider('searchTextfield')).text.trim();

    if (searchText.isEmpty) {
      state = const AsyncData([]);
      return;
    }

    try {
      final response = await getSearchAuthor(searchData: searchText);

      // ✅ run parsing in background isolate
      final poems = await compute(decodePoems, response!.body);

      state = AsyncData(poems);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> searchTitle() async {
    state = const AsyncLoading();

    final searchText =
        ref.read(textControllerProvider('searchTextfield')).text.trim();

    if (searchText.isEmpty) {
      state = const AsyncData([]);
      return;
    }

    try {
      final response = await getSearchTitle(searchData: searchText);

      // ✅ run parsing in background isolate
      final poems = await compute(decodePoems, response!.body);

      state = AsyncData(poems);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}

final searchPoemProvider =
    AsyncNotifierProvider<SearchNotifier, List<RandomPoemListModel>>(
        SearchNotifier.new);
