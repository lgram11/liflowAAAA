import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/database.dart';
import '../l10n/app_localizations.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  Future<void> _add(BuildContext context, AppDatabase db) async {
    final l = AppLocalizations.of(context)!;
    var value = '';
    final title = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.add),
        content: TextField(
          autofocus: true,
          maxLength: 200,
          decoration: InputDecoration(labelText: l.title),
          onChanged: (v) => value = v,
          onSubmitted: (v) => Navigator.pop(c, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c), child: Text(l.cancel)),
          FilledButton(
              onPressed: () => Navigator.pop(c, value), child: Text(l.add)),
        ],
      ),
    );
    if (title != null && title.trim().isNotEmpty) {
      await db.addTask(title.trim());
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final db = ref.watch(databaseProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.tasks)),
      floatingActionButton: FloatingActionButton(
          tooltip: l.add,
          onPressed: () => _add(context, db),
          child: const Icon(Icons.add)),
      body: ref.watch(tasksProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => Center(child: Text(l.error)),
            data: (tasks) => tasks.isEmpty
                ? Center(child: Text(l.empty))
                : ListView(children: [
                    for (final t in tasks)
                      CheckboxListTile(
                        key: ValueKey(t.id),
                        controlAffinity: ListTileControlAffinity.leading,
                        value: t.done,
                        onChanged: (_) => db.toggle(t),
                        title: Text(t.title),
                        secondary: IconButton(
                            tooltip: l.delete,
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => db.remove(t)),
                      ),
                  ]),
          ),
    );
  }
}
