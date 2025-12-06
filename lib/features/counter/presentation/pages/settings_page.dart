import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/theme_controller.dart';
import '../../state/counter_controller.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late TextEditingController _goalCtrl;
  late TextEditingController _weightCtrl;
  bool _isDark = false;

  @override
  void initState() {
    super.initState();
    final ctrl = Provider.of<CounterController>(context, listen: false);
    _goalCtrl = TextEditingController(text: ctrl.dailyGoal.toString());
    _weightCtrl = TextEditingController(text: ctrl.weightKg.toStringAsFixed(1));
    _isDark = ctrl.themeIsDark;
  }

  @override
  void dispose() {
    _goalCtrl.dispose();
    _weightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CounterController>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _goalCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Daily goal (pushups)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _weightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'Weight (kg)'),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Theme:'),
                const Spacer(),
                Text(_isDark ? 'Dark' : 'Light'),
                Switch(
                  value: ThemeController.instance.themeMode.value == ThemeMode.dark,
                  onChanged: (v){
                    ThemeController.instance.toggleTheme();
                    setState(() => _isDark = v);
                  }
                ),
                // Switch(
                //   value: _isDark,
                //   onChanged: (v) {
                //     setState(() => _isDark = v);
                //     ctrl.setThemeIsDark(v);
                //   },
                // ),
              ],
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: () async {
                final g = int.tryParse(_goalCtrl.text) ?? ctrl.dailyGoal;
                final w = double.tryParse(_weightCtrl.text) ?? ctrl.weightKg;
                await ctrl.setDailyGoal(g);
                await ctrl.setWeightKg(w);
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settings saved')));
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (c) => AlertDialog(
                    title: const Text('Clear history?'),
                    content: const Text('This will remove all saved sessions permanently.'),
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
              child: const Text('Clear History'),
            )
          ],
        ),
      ),
    );
  }
}