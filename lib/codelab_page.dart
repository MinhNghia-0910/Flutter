import 'package:flutter/material.dart';

class CodeLabPage extends StatelessWidget {
  const CodeLabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Code lab"),
      ),
      body: ListView(
        children: const [
          _ImageSection(),
          _TitleSection(),
          _ButtonSection(),
          _TextSection(),
        ],
      ),
    );
  }
}

// ===== IMAGE =====
class _ImageSection extends StatelessWidget {
  const _ImageSection();

  @override
  Widget build(BuildContext context) {
    return Image.network(
      "https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg",
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

// ===== TITLE =====
class _TitleSection extends StatelessWidget {
  const _TitleSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Oeschinen Lake Campground",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "Kandersteg, Switzerland",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
          const Icon(Icons.star, color: Colors.red),
          const SizedBox(width: 4),
          const Text("41"),
        ],
      ),
    );
  }
}

// ===== BUTTON =====
class _ButtonSection extends StatelessWidget {
  const _ButtonSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          _ActionButton(icon: Icons.call, label: "CALL"),
          _ActionButton(icon: Icons.navigation, label: "ROUTE"),
          _ActionButton(icon: Icons.share, label: "SHARE"),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.blue,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// ===== TEXT =====
class _TextSection extends StatelessWidget {
  const _TextSection();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. "
        "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
        "A gondola ride from Kandersteg, followed by a half-hour walk through pastures "
        "and pine forest, leads you to the lake, which warms to 20 degrees Celsius "
        "in the summer. Activities enjoyed here include rowing, and riding the "
        "summer toboggan run.",
        style: TextStyle(fontSize: 16),
        textAlign: TextAlign.justify,
      ),
    );
  }
}
