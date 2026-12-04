import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// The stored shape of a task. The generated row class is named `TaskRow` so it
/// does not clash with the domain `Task`; the repository maps between them.
///
/// `day` is the `yyyymmdd` integer from `LocalDate`, and `startMinute` /
/// `endMinute` are minutes since midnight — see the core value types for why
/// dates and times are stored as plain integers rather than `DateTime`.
@DataClassName('TaskRow')
class Tasks extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  IntColumn get day => integer()();
  IntColumn get startMinute => integer().nullable()();
  IntColumn get endMinute => integer().nullable()();
  IntColumn get colorIndex => integer().withDefault(const Constant(0))();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Tasks])
class AppDatabase extends _$AppDatabase {
  /// Opens the on-device database file. Used by the app.
  new() : super(driftDatabase(name: 'vi'));

  /// Opens the database on a caller-provided executor, e.g. an in-memory one
  /// in tests (`NativeDatabase.memory()`).
  new forTesting(super.e);

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // No migrations yet. Each future schemaVersion bump adds its steps here.
    },
  );
}
