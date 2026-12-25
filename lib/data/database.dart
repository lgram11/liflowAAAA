import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

part 'database.g.dart';

class Tasks extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  BoolColumn get done => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [Tasks])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'liflow'));

  @override
  int get schemaVersion => 1;

  Stream<List<Task>> watchTasks() =>
      (select(tasks)..orderBy([(t) => OrderingTerm.desc(t.id)])).watch();
  Future<void> addTask(String title) =>
      into(tasks).insert(TasksCompanion.insert(title: title));
  Future<void> toggle(Task task) =>
      (update(tasks)..where((t) => t.id.equals(task.id)))
          .write(TasksCompanion(done: Value(!task.done)));
  Future<void> remove(Task task) =>
      (delete(tasks)..where((t) => t.id.equals(task.id))).go();
}

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final tasksProvider = StreamProvider<List<Task>>(
    (ref) => ref.watch(databaseProvider).watchTasks());
