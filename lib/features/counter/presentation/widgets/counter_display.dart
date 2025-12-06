// lib/features/counter/presentation/widgets/counter_display.dart
import 'package:flutter/material.dart';

class CounterDisplay extends StatelessWidget {
  final int count;
  final int elapsedSeconds;
  final double calories;
  final bool isDark;

  const CounterDisplay({
    super.key,
    required this.count,
    required this.elapsedSeconds,
    required this.calories,
    required this.isDark,
  });

  String get formattedTime {
    final m = (elapsedSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (elapsedSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 22),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              children: [
                Text('Time', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text(formattedTime, style: TextStyle(fontWeight: FontWeight.bold, color: primary)),
              ],
            ),
            Column(
              children: [
                Text('Calories', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text('${calories.toStringAsFixed(1)} kcal', style: TextStyle(fontWeight: FontWeight.bold, color: primary)),
              ],
            ),
            Column(
              children: [
                Text('Sessions', style: Theme.of(context).textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text('—', style: TextStyle(fontWeight: FontWeight.bold, color: primary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}