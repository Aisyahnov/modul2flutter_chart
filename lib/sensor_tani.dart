import 'dart:convert';
import 'package:csv/csv.dart';
import 'package:flutter/services.dart' show rootBundle;

class SensorData {
  final double x;
  final double soilHum; // Kolom 1
  final double hum;     // Kolom 8

  SensorData({required this.x, required this.soilHum, required this.hum});
}

Future<List<SensorData>> getPoints() async {
  // Membaca file CSV dari assets
  final rawData = await rootBundle.loadString("assets/data_sensor.csv");
  
  // Konversi CSV ke List (asumsi pemisah adalah koma dan ada header)
  List<List<dynamic>> listData = const CsvToListConverter().convert(rawData, eol: '\n');

  List<SensorData> out = [];
  
  // Loop mulai dari index 1 (melewati header)
  for (int i = 1; i < listData.length; i++) {
    if (listData[i].length >= 8) {
      out.add(SensorData(
        x: i.toDouble(),
        soilHum: double.tryParse(listData[i][0].toString()) ?? 0.0,
        hum: double.tryParse(listData[i][7].toString()) ?? 0.0,
      ));
    }
  }

  // Ambil 20-30 data pertama saja agar grafik tidak terlalu penuh
  return out.take(30).toList(); 
}