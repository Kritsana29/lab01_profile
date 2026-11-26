import 'package:material_ui/material_ui.dart';

void main() => runApp(const MaterialApp(home: HomePage()));

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _likes = 0;

  void _like() => setState(() => _likes++);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab L1 · 67109116'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.person, size: 96),
                const SizedBox(height: 16),
                const Text('กฤษณะ ภิรมย์ - 67109116'),
                const SizedBox(height: 8),
                Text('Likes: $_likes'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _like,
                  child: const Text('Like'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
