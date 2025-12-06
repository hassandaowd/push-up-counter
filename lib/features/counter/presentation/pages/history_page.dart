// lib/features/counter/presentation/pages/history_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/models/session.dart';
import '../../state/counter_controller.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  String _formatDuration(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final sec = (s % 60).toString().padLeft(2, '0');
    return '$m:$sec';
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CounterController>(context);
    final list = ctrl.history;
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: () async {
              final ok = await showDialog<bool>(
                context: context,
                builder: (c) => AlertDialog(
                  title: const Text('Clear history?'),
                  content: const Text('This will delete all saved sessions.'),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(c).pop(false), child: const Text('Cancel')),
                    ElevatedButton(onPressed: () => Navigator.of(c).pop(true), child: const Text('Clear')),
                  ],
                ),
              );
              if (ok == true) {
                await ctrl.clearHistory();
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('History cleared')));
              }
            },
          ),
        ],
      ),
      body: list.isEmpty
          ? const Center(child: Text('No sessions yet — go do some push-ups!'))
          : ListView.separated(
        padding: const EdgeInsets.all(12),
        itemBuilder: (ctx, i) {
          final Session s = list[i];
          return Card(
            child: ListTile(
              title: Text('${s.count} push-ups'),
              subtitle: Text('${s.date.toLocal().toString().split('.').first}\nDuration: ${_formatDuration(s.durationSeconds)}'),
              trailing: Text('${s.calories.toStringAsFixed(1)} kcal'),
              isThreeLine: true,
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemCount: list.length,
      ),
    );
  }
}