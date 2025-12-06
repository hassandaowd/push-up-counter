// lib/features/counter/presentation/pages/counter_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../state/counter_controller.dart';
import '../widgets/big_goal_circle.dart';
import '../widgets/counter_display.dart';
import 'history_page.dart';
import 'settings_page.dart';
import 'state_page.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CounterController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Push-Ups Counter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StatsPage())),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage())),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage())),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
            child: Column(
              children: [
                BigGoalCircle(
                  counter: ctrl.count,
                  goal: ctrl.dailyGoal,
                  progress: ctrl.progressToGoal,
                  isDark: ctrl.themeIsDark,
                ),
                const SizedBox(height: 18),
                CounterDisplay(
                  count: ctrl.count,
                  elapsedSeconds: ctrl.elapsedSeconds,
                  calories: ctrl.estimateCaloriesFor(ctrl.count),
                  isDark: ctrl.themeIsDark,
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: () => ctrl.toggleStartPause(),
                      child: Text(ctrl.isStarted ? 'Pause' : 'Start'),
                    ),
                    const SizedBox(width: 14),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
                      onPressed: () async {
                        // Save then reset
                        if (ctrl.count > 0) {
                          await ctrl.saveCurrentSession();
                        }
                        await ctrl.reset(saveSession: false);
                      },
                      child: const Text('Reset'),
                    ),
                    const SizedBox(width: 14),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text('Save'),
                      onPressed: () async {
                        if (ctrl.count > 0) {
                          await ctrl.saveCurrentSession();
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Session saved')));
                        }
                      },
                    )
                  ],
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const Text('Goal'),
                            const SizedBox(height: 6),
                            Text('${ctrl.dailyGoal}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Column(
                          children: [
                            const Text('Progress'),
                            const SizedBox(height: 6),
                            Text('${(ctrl.progressToGoal * 100).toStringAsFixed(0)}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Column(
                          children: [
                            const Text('Saved'),
                            const SizedBox(height: 6),
                            Text('${ctrl.history.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ],
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}