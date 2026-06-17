import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  Widget box(Color color, EdgeInsets padding, String text) {
    return Container(
      color: color,
      padding: padding,
      child: Text(text, style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // 👈 added this
      appBar: AppBar(
        title: const Text('CONGCAN'),
        backgroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            box(Colors.red[500]!, const EdgeInsets.all(30), 'EdgeInsets.all(30)'),
            const SizedBox(height: 12),
            box(
              Colors.yellow[500]!,
              const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              'EdgeInsets.symmetric(...)',
            ),
            const SizedBox(height: 12),
            box(
              Colors.blue[500]!,
              const EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 20),
              'EdgeInsets.only(...)',
            ),
            const SizedBox(height: 12),
            box(
              Colors.green[500]!,
              const EdgeInsets.fromLTRB(10, 20, 30, 40),
              'EdgeInsets.fromLTRB(10, 20, 30, 40)',
            ),
          ],
        ),
      ),
    );
  }
}