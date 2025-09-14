import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("About Poetry Hub"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // App logo or icon
            CircleAvatar(
              radius: 50,
              backgroundColor: theme.primaryColor.withOpacity(0.1),
              child: Icon(
                Icons.menu_book_rounded,
                size: 50,
                color: theme.primaryColor,
              ),
            ),
            const SizedBox(height: 16),

            // App name
            Text(
              "Poetry Hub",
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),

            // App version
            Text(
              "Version 1.0.0",
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),

            // Description
            Text(
              "Poetry Hub is your gateway to a world of verses. "
              "Discover poems by title, author, or lines. "
              "Listen, explore, and save your favorites all in one place. "
              "Our mission is to make poetry accessible and enjoyable for everyone.",
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Divider
            Divider(color: Colors.grey[600], thickness: 0.5),

            const SizedBox(height: 16),

            // Contact section
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text("Contact Us"),
              subtitle: const Text("shakha0watt@gmail.com"),
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Visit Website"),
              subtitle: const Text("https://github.com/shakhawat-khan"),
            ),
          ],
        ),
      ),
    );
  }
}
