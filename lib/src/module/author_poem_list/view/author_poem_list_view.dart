import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:poetry/src/components/poem_reader.dart';
import 'package:poetry/src/module/author_poem_list/provider/author_poem_list_provider.dart';
import 'package:poetry/src/module/home/provider/home_provider.dart';

class AuthorPoemList extends ConsumerWidget {
  const AuthorPoemList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authorName = ref.read(authorNameProvider)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          authorName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: ref.watch(authorAllPoemProvider).when(
            data: (data) {
              if (data.isEmpty) {
                return const Center(
                  child: Text("No poems found for this author"),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final poem = data[index];
                  final previewLines =
                      poem.lines != null && poem.lines!.length > 3
                          ? poem.lines!.take(3).join("\n")
                          : poem.lines?.join("\n") ?? "";

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 5,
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
                          const SizedBox(height: 12),

                          // Preview lines
                          Text(
                            previewLines,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 12),

                          // "Read more" button
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                // showModalBottomSheet(
                                //   context: context,
                                //   isScrollControlled: true,
                                //   backgroundColor: Colors.white,
                                //   shape: const RoundedRectangleBorder(
                                //     borderRadius: BorderRadius.vertical(
                                //         top: Radius.circular(24)),
                                //   ),
                                //   builder: (context) {
                                //     return DraggableScrollableSheet(
                                //       expand: false,
                                //       initialChildSize: 0.9,
                                //       minChildSize: 0.6,
                                //       maxChildSize: 0.95,
                                //       builder: (_, controller) => Padding(
                                //         padding: const EdgeInsets.symmetric(
                                //             horizontal: 20, vertical: 16),
                                //         child: Column(
                                //           crossAxisAlignment:
                                //               CrossAxisAlignment.start,
                                //           children: [
                                //             // Drag Handle
                                //             Center(
                                //               child: Container(
                                //                 width: 40,
                                //                 height: 4,
                                //                 margin: const EdgeInsets.only(
                                //                     bottom: 16),
                                //                 decoration: BoxDecoration(
                                //                   color: Colors.grey[400],
                                //                   borderRadius:
                                //                       BorderRadius.circular(2),
                                //                 ),
                                //               ),
                                //             ),

                                //             // Title
                                //             Text(
                                //               poem.title ?? "Untitled",
                                //               style: const TextStyle(
                                //                 fontSize: 24,
                                //                 fontWeight: FontWeight.bold,
                                //               ),
                                //             ),
                                //             const SizedBox(height: 10),

                                //             // Author
                                //             Text(
                                //               "by $authorName",
                                //               style: TextStyle(
                                //                 fontSize: 16,
                                //                 fontStyle: FontStyle.italic,
                                //                 color: Colors.grey[700],
                                //               ),
                                //             ),
                                //             const SizedBox(height: 20),

                                //             // Full poem body
                                //             Expanded(
                                //               child: ListView(
                                //                 controller: controller,
                                //                 children: [
                                //                   Text(
                                //                     poem.lines?.join("\n") ??
                                //                         "",
                                //                     style: const TextStyle(
                                //                       fontSize: 18,
                                //                       height: 1.6,
                                //                       fontFamily: "serif",
                                //                     ),
                                //                   ),
                                //                 ],
                                //               ),
                                //             ),
                                //           ],
                                //         ),
                                //       ),
                                //     );
                                //   },
                                // );
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PoemAudioReaderPage(
                                        author: poem.author!,
                                        lines: poem.lines!,
                                        title: poem.title!,
                                      ),
                                    ));
                              },
                              child: const Text(
                                "Read More →",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.blue,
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
    );
  }
}
