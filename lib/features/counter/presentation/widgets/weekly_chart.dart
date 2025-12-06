// lib/features/counter/presentation/widgets/weekly_chart.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'dart:collection';

import '../../../../core/models/session.dart';

class WeeklyChart extends StatelessWidget {
  final List<Session> sessions;
  const WeeklyChart({super.key, required this.sessions});

  // return map weekday->sum
  Map<int, int> _aggregateLast7Days() {
    final now = DateTime.now();

    // initialize map for the last 7 days (keys are weekday numbers 1..7)
    final Map<int, int> map = {};
    for (var i = 0; i < 7; i++) {
      final day = now.subtract(Duration(days: i)).weekday; // int 1..7
      map[day] = 0;
    }

    // sum sessions that happened in the last 7 days
    for (final s in sessions) {
      final daysAgo = now.difference(s.date).inDays;
      if (daysAgo < 7) {
        final w = s.date.weekday;
        map[w] = (map[w] ?? 0) + s.count;
      }
    }

    // ensure keys are ordered (1..7 -> Mon..Sun)
    final ordered = SplayTreeMap<int, int>.from(map);
    return ordered;
  }
  @override
  Widget build(BuildContext context) {
    final data = _aggregateLast7Days();
    final spots = <BarChartGroupData>[];
    int i = 0;
    for (final weekday in data.keys) {
      final count = data[weekday]!;
      spots.add(BarChartGroupData(x: i, barRods: [BarChartRodData(toY: count.toDouble(), width: 12)], showingTooltipIndicators: [0]));
      i++;
    }

    return BarChart(BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: (data.values.isEmpty) ? 10 : (data.values.reduce((a,b)=>a>b?a:b).toDouble() + 5),
      barTouchData: BarTouchData(enabled: true),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (idx, meta) {
          final labels = ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'];
          return SideTitleWidget(axisSide: meta.axisSide, child: Text(labels[idx.toInt()]));
        })),
      ),
      borderData: FlBorderData(show: false),
      barGroups: spots,
    ));
  }
}