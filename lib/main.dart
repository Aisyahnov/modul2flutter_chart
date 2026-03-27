import 'package:flutter/material.dart';
import 'sensor_tani.dart';
import 'line_chart_widget.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Monitoring Kelembapan')),
        body: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const Text("Legenda: Merah (Tanah), Biru (Lingkungan)", 
            style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          FutureBuilder<List<SensorData>>(
            future: getPoints(),
            builder: (context, snapshot) {
              if (snapshot.hasData) {
                return BarChartWidget(snapshot.data!);
              } else {
                return const CircularProgressIndicator();
              }
            },
          ),
        ],
      ),
    );
  }
}