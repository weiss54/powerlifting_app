import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:powerlifting_app/bench_entry.dart';

class BenchPerformanceChart extends StatelessWidget {
  const BenchPerformanceChart({super.key, required this.entries});

  final List<BenchEntry> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const Center(child: Text('Aucune série au développé couché'));
    }

    // Tri chronologique pour que l'axe X suive le temps
    final sorted = [...entries]..sort((a, b) => a.date.compareTo(b.date));

    final spots = [
      for (var i = 0; i < sorted.length; i++)
        FlSpot(i.toDouble(), sorted[i].estimated1RM),
    ];

    final values = spots.map((s) => s.y);
    final minY = values.reduce((a, b) => a < b ? a : b) - 5;
    final maxY = values.reduce((a, b) => a > b ? a : b) + 5;

    return AspectRatio(
      aspectRatio: 1.7,
      child: LineChart(
        LineChartData(
          minY: minY,
          maxY: maxY,
          gridData: const FlGridData(show: true),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  final i = value.toInt();
                  if (i < 0 || i >= sorted.length) return const SizedBox.shrink();
                  final d = sorted[i].date;
                  return Text(
                    '${d.day}/${d.month}',
                    style: const TextStyle(fontSize: 10),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 3,
              dotData: const FlDotData(show: true),
            ),
          ],
        ),
      ),
    );
  }
}

/// Preview avec données de test (widget previewer de Flutter)
@Preview(name: 'Développé couché - données de test')
Widget benchChartPreview() {
  final entries = [
    BenchEntry(date: DateTime(2026, 10, 1), weightKg: 80, reps: 8),
    BenchEntry(date: DateTime(2026, 10, 8), weightKg: 82.5, reps: 6),
    BenchEntry(date: DateTime(2026, 10, 15), weightKg: 85, reps: 5),
    BenchEntry(date: DateTime(2026, 10, 22), weightKg: 85, reps: 6),
    BenchEntry(date: DateTime(2026, 10, 29), weightKg: 87.5, reps: 4),
  ];

  return MaterialApp(
    theme: ThemeData.dark(useMaterial3: true),
    home: Scaffold(
      appBar: AppBar(title: const Text('Développé couché')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: BenchPerformanceChart(entries: entries),
      ),
    ),
  );
}