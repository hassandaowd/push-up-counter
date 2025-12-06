// lib/features/counter/presentation/widgets/big_goal_circle.dart
import 'package:flutter/material.dart';

class BigGoalCircle extends StatelessWidget {
  final int counter;
  final int goal;
  final double progress;
  final bool isDark;

  const BigGoalCircle({
    super.key,
    required this.counter,
    required this.goal,
    required this.progress,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final bg = isDark ? Colors.white12 : Colors.grey.shade200;

    return SizedBox(
      width: 300,
      height: 300,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: progress),
            duration: const Duration(milliseconds: 700),
            builder: (context, value, child) {
              return SizedBox(
                width: 300,
                height: 300,
                child: CircularProgressIndicator(
                  value: value,
                  strokeWidth: 18,
                  backgroundColor: bg,
                  valueColor: AlwaysStoppedAnimation(primary),
                ),
              );
            },
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                child: Text(
                  '$counter',
                  key: ValueKey<int>(counter),
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$counter / $goal',
                style: TextStyle(fontSize: 18, color: isDark ? Colors.white70 : Colors.black54),
              )
            ],
          ),
        ],
      ),
    );
  }
}