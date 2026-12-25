import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/progress.dart';
import '../core/theme.dart';
import '../data/database.dart';
import '../l10n/app_localizations.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final now = DateTime.now();
    return SafeArea(
      child: ListView(padding: const EdgeInsets.all(Space.l), children: [
        Text(now.hour < 12 ? l.morning : l.evening, style: text.headlineMedium),
        Text(MaterialLocalizations.of(context).formatFullDate(now)),
        const SizedBox(height: Space.l),
        ref.watch(tasksProvider).when(
              loading: () => const LinearProgressIndicator(),
              error: (_, __) => Text(l.error),
              data: (tasks) {
                if (tasks.isEmpty) return Text(l.empty);
                final done = tasks.where((t) => t.done).length;
                return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l.progress(done, tasks.length), style: text.titleLarge),
                      const SizedBox(height: Space.s),
                      LinearProgressIndicator(
                          value: completion(tasks.map((t) => t.done)),
                          minHeight: 10),
                    ]);
              },
            ),
      ]),
    );
  }
}
