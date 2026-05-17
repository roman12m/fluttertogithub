import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CodeforcesPracticePage extends StatelessWidget {
  const CodeforcesPracticePage({super.key});

  final List<Map<String, String>> problems = const [
    {
      "name": "1. Watermelon (4A)",
      "url": "https://codeforces.com/problemset/problem/4/A"
    },
    {
      "name": "2. Way Too Long Words (71A)",
      "url": "https://codeforces.com/problemset/problem/71/A"
    },
    {
      "name": "3. Team (231A)",
      "url": "https://codeforces.com/problemset/problem/231/A"
    },
    {
      "name": "4. Next Round (158A)",
      "url": "https://codeforces.com/problemset/problem/158/A"
    },
    {
      "name": "5. Domino piling (50A)",
      "url": "https://codeforces.com/problemset/problem/50/A"
    },
    {
      "name": "6. Bit++ (282A)",
      "url": "https://codeforces.com/problemset/problem/282/A"
    },
    {
      "name": "7. Petya and Strings (112A)",
      "url": "https://codeforces.com/problemset/problem/112/A"
    },
    {
      "name": "8. Beautiful Matrix (263A)",
      "url": "https://codeforces.com/problemset/problem/263/A"
    },
    {
      "name": "9. Helpful Maths (339A)",
      "url": "https://codeforces.com/problemset/problem/339/A"
    },
    {
      "name": "10. Word Capitalization (281A)",
      "url": "https://codeforces.com/problemset/problem/281/A"
    },
  ];

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url,
            mode: LaunchMode
                .externalApplication);
      } else {
        throw 'Could not launch $urlString';
      }
    } catch (e) {
      debugPrint("Error opening link: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Codeforces Practice",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.deepOrange.shade600,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: problems.length,
        itemBuilder: (context, index) {
          final problem = problems[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepOrange.shade100,
                child:
                    const Icon(Icons.star, color: Colors.deepOrange, size: 20),
              ),
              title: Text(
                problem["name"]!,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: const Text("Click to solve this problem"),
              trailing:
                  const Icon(Icons.open_in_new_rounded, color: Colors.grey),
              onTap: () =>
                  _launchURL(problem["url"]!),
            ),
          );
        },
      ),
    );
  }
}
