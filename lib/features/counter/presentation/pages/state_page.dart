// lib/features/counter/presentation/pages/stats_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/counter_controller.dart';
import '../widgets/weekly_chart.dart';
import '../widgets/monthly_chart.dart';

class StatsPage extends StatelessWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CounterController>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Stats')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    const Text('Weekly Push-ups', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    SizedBox(height: 220, child: WeeklyChart(sessions: ctrl.history)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    const Text('Monthly Push-ups', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    SizedBox(height: 220, child: MonthlyChart(sessions: ctrl.history)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}