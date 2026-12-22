import "package:flutter/material.dart";
void main() { runApp(const TestApp()); }
class TestApp extends StatelessWidget {
  const TestApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: "Flutter Test App",
        theme: ThemeData(colorSchemeSeed: Colors.indigo),
        home: const CounterPage());
}
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});
  @override
  State<CounterPage> createState() => _CounterPageState();
}
class _CounterPageState extends State<CounterPage> {
  int _taps = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Test App")),
      body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text("Taps: $_taps", style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 20),
        FilledButton.icon(onPressed: () => setState(() => _taps++), icon: const Icon(Icons.add), label: const Text("Tap me")),
      ])),
    );
  }
}
