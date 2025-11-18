import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flexible',
      home: Scaffold(
        appBar: AppBar(title: const Text('Flexible')),
        body: Center(
          child: Row(
            children: [
              Flexible(
                fit: FlexFit.tight,
                flex: 1,
                child: KotakBiruJempolKecil(),
              ),
              Flexible(
                fit: FlexFit.tight,
                flex: 3,
                child: KotakBiruJempolKecil(),
              ),
              Flexible(
                fit: FlexFit.loose,
                flex: 2,
                child: KotakBiruJempolKecil(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class KotakBiruJempolKecil extends StatelessWidget {
  const KotakBiruJempolKecil({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 75,
      height: 75,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 2),
        color: Colors.blue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(Icons.thumb_up, color: Colors.white, size: 40),
    );
  }
}
