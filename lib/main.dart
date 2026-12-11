import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const KarinitoStoreApp());
}

class KarinitoStoreApp extends StatelessWidget {
  const KarinitoStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KARIÑITO STORE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD98BAE)),
        scaffoldBackgroundColor: const Color(0xFFFFF5F9),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_florist_outlined, size: 100, color: Color(0xFFD98BAE)),
            const SizedBox(height: 20),
            const Text('KARIÑITO STORE', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF803D5B))),
            const SizedBox(height: 8),
            const Text('Administración de tienda', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 30),
            FilledButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Flutter funciona correctamente')),
                );
              },
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('Comenzar'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFD98BAE),
                foregroundColor: const Color(0xFF381B29),
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}