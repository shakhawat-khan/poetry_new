import 'package:flutter/material.dart';
import 'package:poetry/src/module/search_poem/components/search_poem_components.dart';

class SearchPoem extends StatelessWidget {
  const SearchPoem({super.key});

  Widget _buildOptionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.blue.shade100,
                child: Icon(icon, color: Colors.blue.shade700, size: 28),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Poem"),
        centerTitle: true,
        elevation: 2,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 12),
          _buildOptionCard(
            icon: Icons.person,
            title: "Search By Author",
            onTap: () {
              // TODO: Navigate to author search
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Search(
                      type: 'author',
                    ),
                  ));
            },
          ),
          _buildOptionCard(
            icon: Icons.book,
            title: "Search By Title",
            onTap: () {
              // TODO: Navigate to poem search
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Search(
                      type: 'title',
                    ),
                  ));
            },
          ),
          _buildOptionCard(
            icon: Icons.format_quote,
            title: "Search By Lines",
            onTap: () {
              // TODO: Navigate to line search
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Search(
                      type: 'lines',
                    ),
                  ));
            },
          ),
        ],
      ),
    );
  }
}
