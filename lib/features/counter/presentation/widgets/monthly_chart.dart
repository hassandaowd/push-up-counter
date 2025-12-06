// lib/features/counter/presentation/widgets/monthly_chart.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'dart:collection';

import '../../../../core/models/session.dart';

class MonthlyChart extends StatelessWidget {
  final List<Session> sessions;
  const MonthlyChart({super.key, required this.sessions});

  // aggregate by week-of-month (1..5)
  Map<int,int> _aggregateByWeekOfMonth() {
    final now = DateTime.now();
    // final firstOfMonth = DateTime(now.year, now.month, 1);
    final Map<int,int> map = {1:0,2:0,3:0,4:0,5:0};
    for (final s in sessions) {
      if (s.date.year == now.year && s.date.month == now.month) {
        final week = ((s.date.day - 1) ~/ 7) + 1;
        map[week] = (map[week] ?? 0) + s.count;
      }
    }
    return SplayTreeMap<int,int>.from(map);
  }

  @override
  Widget build(BuildContext context) {
    final data = _aggregateByWeekOfMonth();
    final groups = <BarChartGroupData>[];
    int i = 0;
    for (final k in data.keys) {
      groups.add(BarChartGroupData(x: i, barRods: [BarChartRodData(toY: data[k]!.toDouble(), width: 20)]));
      i++;
    }
    return BarChart(BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: (data.values.isEmpty) ? 10 : (data.values.reduce((a,b)=>a>b?a:b).toDouble() + 10),
      barTouchData: BarTouchData(enabled: true),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true)),
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (idx, meta) {
          final labels = ['W1','W2','W3','W4','W5'];
          return SideTitleWidget(axisSide: meta.axisSide, child: Text(labels[idx.toInt()]));
        })),
      ),
      borderData: FlBorderData(show: false),
      barGroups: groups,
    ));
  }
}