import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poetry/src/module/author_poem_list/provider/author_poem_list_provider.dart';
import 'package:poetry/src/module/author_poem_list/view/author_poem_list_view.dart';
import 'package:poetry/src/module/home/provider/home_provider.dart';

class AllAuthorList extends ConsumerStatefulWidget {
  const AllAuthorList({super.key});

  @override
  ConsumerState<AllAuthorList> createState() => _AllAuthorListState();
}

class _AllAuthorListState extends ConsumerState<AllAuthorList> {
  String query = "";
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final allAuthorsAsync = ref.watch(allAuthorProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'All Authors',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 🔍 Search bar
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search authors...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
              ),
              onChanged: (value) {
                setState(() => query = value.toLowerCase());
              },
            ),
          ),

          Expanded(
            child: allAuthorsAsync.when(
              data: (data) {
                final authors = data?.authors ?? [];
                final filtered = authors
                    .where((a) => a.toLowerCase().contains(query))
                    .toList()
                  ..sort((a, b) => a.compareTo(b));

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text(
                      "No authors found",
                      style: TextStyle(fontSize: 16),
                    ),
                  );
                }

                return RawScrollbar(
                  controller: _scrollController,
                  thumbVisibility: true, // always visible
                  thickness: 8,
                  radius: const Radius.circular(12),
                  thumbColor: Colors.blue.shade400,
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: filtered.length,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    itemBuilder: (context, index) {
                      final author = filtered[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 2,
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: Colors.blue.shade400,
                            child: Text(
                              author[0].toUpperCase(),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          title: Text(
                            author,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios,
                              size: 16, color: Colors.black54),
                          onTap: () {
                            ref.read(authorNameProvider.notifier).state =
                                author;
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AuthorPoemList(),
                                ));
                          },
                        ),
                      );
                    },
                  ),
                );
              },
              error: (error, stackTrace) =>
                  Center(child: Text("Error: $error")),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }
}
