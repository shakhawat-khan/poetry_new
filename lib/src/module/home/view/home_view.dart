import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poetry/src/components/all_author_list.dart';
import 'package:poetry/src/module/author_poem_list/provider/author_poem_list_provider.dart';
import 'package:poetry/src/module/author_poem_list/view/author_poem_list_view.dart';
import 'package:poetry/src/module/home/provider/home_provider.dart';
import 'package:poetry/src/module/search_poem/view/search_poem_view.dart';
import 'package:poetry/src/provider/global_provider.dart';
import 'package:poetry/src/utils/app_sizer.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Poetry Hub',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            Consumer(
              builder: (context, ref, _) {
                // Watch the themeModeProvider
                final currentThemeMode = ref.watch(themeModeProvider);

                return IconButton(
                  icon: Icon(
                    currentThemeMode == ThemeMode.dark
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                  onPressed: () {
                    // Toggle the theme
                    ref.read(themeModeProvider.notifier).state =
                        currentThemeMode == ThemeMode.dark
                            ? ThemeMode.light
                            : ThemeMode.dark;
                  },
                );
              },
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.lightBlue, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white,
                      child:
                          Icon(Icons.book, size: 40, color: Colors.deepPurple),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Poetry Hub",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Explore the world of poems",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home, color: Colors.blueAccent),
                title: const Text("Home"),
                onTap: () {
                  // Navigator.pushNamed(context, '/home');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.people, color: Colors.blueAccent),
                title: const Text("All Authors"),
                onTap: () {
                  // Navigator.pushNamed(context, '/authors');
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AllAuthorList(),
                      ));
                },
              ),
              ListTile(
                leading: const Icon(Icons.search, color: Colors.blueAccent),
                title: const Text("Search Poem"),
                onTap: () {
                  // Navigator.pushNamed(context, '/search');
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchPoem(),
                      ));
                },
              ),
              // ListTile(
              //   leading: const Icon(Icons.favorite, color: Colors.blueAccent),
              //   title: const Text("Favorites"),
              //   onTap: () {
              //     // Navigator.pushNamed(context, '/favorites');
              //   },
              // ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.grey),
                title: const Text("Settings"),
                onTap: () {
                  // Navigator.pushNamed(context, '/settings');
                },
              ),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.grey),
                title: const Text("About"),
                onTap: () {
                  // Navigator.pushNamed(context, '/about');
                },
              ),
            ],
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Authors Section ---
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Top Authors Today",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            ref.watch(allAuthorProvider).when(
                  data: (data) {
                    final authors = data?.authors ?? [];
                    if (authors.isEmpty) {
                      return const Center(child: Text("No authors found"));
                    }

                    // Pick 5 random authors
                    final random = Random();
                    final shuffled = List<String>.from(authors)
                      ..shuffle(random);
                    final selectedAuthors = shuffled.take(5).toList();

                    return SizedBox(
                      height: 60,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: selectedAuthors.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) {
                          final author = selectedAuthors[index];
                          return GestureDetector(
                            onTap: () {
                              ref.read(authorNameProvider.notifier).state =
                                  author;
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AuthorPoemList(),
                                  ));
                            },
                            child: Chip(
                              elevation: 4,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              backgroundColor: Colors.blue.shade50,
                              avatar: CircleAvatar(
                                backgroundColor: Colors.blue.shade400,
                                child: Text(
                                  author[0].toUpperCase(),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              label: Text(
                                author,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  error: (error, stackTrace) =>
                      Center(child: Text(error.toString())),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),

            gapH12,

            // --- Random Poems Section ---
            Expanded(
              child: ref.watch(randomPoemProvider).when(
                    data: (data) {
                      return ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          final poem = data[index];
                          final previewLines =
                              poem.lines != null && poem.lines!.length > 3
                                  ? poem.lines!.take(3).join("\n")
                                  : poem.lines?.join("\n") ?? "";

                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 6,
                            shadowColor: Colors.black26,
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Title
                                  Text(
                                    poem.title ?? "Untitled",
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),

                                  // Author
                                  Text(
                                    "by ${poem.author ?? "Unknown"}",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontStyle: FontStyle.italic,
                                      color: Colors.grey[700],
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Preview lines
                                  Text(
                                    previewLines,
                                    style: const TextStyle(
                                        fontSize: 16, height: 1.4),
                                  ),
                                  const SizedBox(height: 12),

                                  // "See more" button
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      style: TextButton.styleFrom(
                                        foregroundColor: Colors.blue.shade700,
                                      ),
                                      onPressed: () {
                                        showModalBottomSheet(
                                          context: context,
                                          isScrollControlled: true,
                                          backgroundColor: Colors.white,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.vertical(
                                                top: Radius.circular(24)),
                                          ),
                                          builder: (context) {
                                            return DraggableScrollableSheet(
                                              expand: false,
                                              initialChildSize: 0.9,
                                              minChildSize: 0.6,
                                              maxChildSize: 0.95,
                                              builder: (_, controller) =>
                                                  Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 20,
                                                        vertical: 16),
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    // Drag Handle
                                                    Center(
                                                      child: Container(
                                                        width: 40,
                                                        height: 4,
                                                        margin: const EdgeInsets
                                                            .only(bottom: 16),
                                                        decoration:
                                                            BoxDecoration(
                                                          color:
                                                              Colors.grey[400],
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(2),
                                                        ),
                                                      ),
                                                    ),

                                                    // Title
                                                    Text(
                                                      poem.title ?? "Untitled",
                                                      style: const TextStyle(
                                                        fontSize: 24,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 6),

                                                    // Author
                                                    Text(
                                                      "by ${poem.author ?? "Unknown"}",
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontStyle:
                                                            FontStyle.italic,
                                                        color: Colors.grey[700],
                                                      ),
                                                    ),
                                                    const SizedBox(height: 20),

                                                    // Poem body (scrollable)
                                                    Expanded(
                                                      child: ListView(
                                                        controller: controller,
                                                        children: [
                                                          Text(
                                                            poem.lines?.join(
                                                                    "\n") ??
                                                                "",
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 18,
                                                              height: 1.6,
                                                              fontFamily:
                                                                  "serif", // gives a book-like feel
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: const Text(
                                        "See more →",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                    error: (error, stackTrace) => Center(
                      child: Text(error.toString()),
                    ),
                    loading: () => const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
            )
          ],
        ),
      ),
    );
  }
}
