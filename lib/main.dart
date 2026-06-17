import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Congcan Edgeinsets',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CONGCAN'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(  
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,  
            crossAxisAlignment: CrossAxisAlignment.center, 
            children: [
              // 1. EdgeInsets.all
              Container(
                color: Colors.blue[100],
                child: const Padding(
                  padding: EdgeInsets.all(30.0),
                  child: Text(
                    'EdgeInsets.all(30)',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 2. EdgeInsets.symmetric
              Container(
                color: Colors.green[100],
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  child: Text(
                    'EdgeInsets.symmetric(horizontal: 40, vertical: 10)',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 3. EdgeInsets.only
              Container(
                color: Colors.orange[100],
                child: const Padding(
                  padding: EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 20),
                  child: Text(
                    'EdgeInsets.only(left: 30, top: 10, right: 5, bottom: 20)',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              
              // 4. EdgeInsets.fromLTRB
              Container(
                color: Colors.purple[100],
                child: const Padding(
                  padding: EdgeInsets.fromLTRB(10, 20, 30, 40),
                  child: Text(
                    'EdgeInsets.fromLTRB(10, 20, 30, 40)',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}