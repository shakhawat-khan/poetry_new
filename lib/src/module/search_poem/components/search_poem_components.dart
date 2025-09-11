import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poetry/src/components/poem_reader.dart';
import 'package:poetry/src/module/search_poem/provider/search_poem_provider.dart';
import 'package:poetry/src/provider/global_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poetry/src/module/search_poem/provider/search_poem_provider.dart';
import 'package:poetry/src/provider/global_provider.dart';

class Search extends ConsumerWidget {
  final String type;
  const Search({super.key, required this.type});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchState = ref.watch(searchPoemProvider);
    final ScrollController scrollController = ScrollController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Poems"),
        centerTitle: true,
      ),
      body: Scrollbar(
        controller: scrollController,
        thumbVisibility: true, // always show thumb
        thickness: 8,
        radius: const Radius.circular(12),
        child: CustomScrollView(
          controller: scrollController,
          slivers: [
            // Search input + button as a SliverToBoxAdapter
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Search input
                    TextFormField(
                      controller:
                          ref.watch(textControllerProvider('searchTextfield')),
                      decoration: InputDecoration(
                        hintText: "Enter author, title, or line...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Search button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (type == 'author') {
                            ref
                                .read(searchPoemProvider.notifier)
                                .searchAuthor();
                          } else if (type == 'lines') {
                            ref.read(searchPoemProvider.notifier).searchLines();
                          } else {
                            ref.read(searchPoemProvider.notifier).searchTitle();
                          }
                        },
                        icon: const Icon(Icons.search),
                        label: const Text("Search"),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Results
            searchState.when(
              data: (poems) {
                if (poems.isEmpty) {
                  return SliverFillRemaining(
                    hasScrollBody: false,
                    child: const Center(
                      child: Text(
                        "No results found.",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final poem = poems[index];
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 12),
                        child: ListTile(
                          title: Text(poem.title ?? "Untitled"),
                          subtitle: Text("by ${poem.author ?? "Unknown"}"),
                          trailing:
                              const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PoemAudioReaderPage(
                                      title: poem.title ?? '',
                                      author: poem.author ?? '',
                                      lines: poem.lines ?? []),
                                ));
                          },
                        ),
                      );
                    },
                    childCount: poems.length,
                  ),
                );
              },
              loading: () => const SliverFillRemaining(
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (err, _) => SliverFillRemaining(
                child: Center(child: Text("Error: $err")),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
