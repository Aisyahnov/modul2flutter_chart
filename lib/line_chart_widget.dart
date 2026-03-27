import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'sensor_tani.dart';

class BarChartWidget extends StatelessWidget {
  final List<SensorData> points;

  const BarChartWidget(this.points, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 100, // Karena kelembapan biasanya 0-100%
          
          // Konfigurasi Judul/Label
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) => Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 10),
                ),
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (value, meta) => Text('${value.toInt()}%'),
              ),
            ),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),

          // Data Batang
          barGroups: points.map((p) {
            return BarChartGroupData(
              x: p.x.toInt(),
              barRods: [
                // Batang 1: Kelembapan Tanah (Merah)
                BarChartRodData(
                  toY: p.soilHum,
                  color: Colors.red,
                  width: 8,
                  borderRadius: BorderRadius.circular(2),
                ),
                // Batang 2: Kelembapan Lingkungan (Biru)
                BarChartRodData(
                  toY: p.hum,
                  color: Colors.blue,
                  width: 8,
                  borderRadius: BorderRadius.circular(2),
                ),
              ],
            );
          }).toList(),
          
          gridData: const FlGridData(show: true, drawVerticalLine: false),
          borderData: FlBorderData(show: false),
        ),
      ),
    );
  }
}