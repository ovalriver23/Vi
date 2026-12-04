// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The single app database instance, closed when the provider is disposed.

@ProviderFor(appDatabase)
final appDatabaseProvider = AppDatabaseProvider._();

/// The single app database instance, closed when the provider is disposed.

final class AppDatabaseProvider
    extends $FunctionalProvider<AppDatabase, AppDatabase, AppDatabase>
    with $Provider<AppDatabase> {
  /// The single app database instance, closed when the provider is disposed.
  AppDatabaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appDatabaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appDatabaseHash();

  @$internal
  @override
  $ProviderElement<AppDatabase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppDatabase create(Ref ref) {
    return appDatabase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppDatabase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppDatabase>(value),
    );
  }
}

String _$appDatabaseHash() => r'59cce38d45eeaba199eddd097d8e149d66f9f3e1';

@ProviderFor(taskRepository)
final taskRepositoryProvider = TaskRepositoryProvider._();

final class TaskRepositoryProvider
    extends $FunctionalProvider<TaskRepository, TaskRepository, TaskRepository>
    with $Provider<TaskRepository> {
  TaskRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'taskRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$taskRepositoryHash();

  @$internal
  @override
  $ProviderElement<TaskRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  TaskRepository create(Ref ref) {
    return taskRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TaskRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TaskRepository>(value),
    );
  }
}

String _$taskRepositoryHash() => r'6d33b061fdc59c9d541e9f0649801dbc2dc27424';

/// The day the user is currently looking at. This one value drives everything:
/// the visible week is its Monday, and the task list is this day's tasks.

@ProviderFor(SelectedDay)
final selectedDayProvider = SelectedDayProvider._();

/// The day the user is currently looking at. This one value drives everything:
/// the visible week is its Monday, and the task list is this day's tasks.
final class SelectedDayProvider
    extends $NotifierProvider<SelectedDay, LocalDate> {
  /// The day the user is currently looking at. This one value drives everything:
  /// the visible week is its Monday, and the task list is this day's tasks.
  SelectedDayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedDayProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedDayHash();

  @$internal
  @override
  SelectedDay create() => SelectedDay();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalDate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalDate>(value),
    );
  }
}

String _$selectedDayHash() => r'32f4d93c4fefda97cab065a8de4ee15864d28a6b';

/// The day the user is currently looking at. This one value drives everything:
/// the visible week is its Monday, and the task list is this day's tasks.

abstract class _$SelectedDay extends $Notifier<LocalDate> {
  LocalDate build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LocalDate, LocalDate>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LocalDate, LocalDate>,
              LocalDate,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// The Monday of the week that contains [SelectedDay].

@ProviderFor(visibleWeekStart)
final visibleWeekStartProvider = VisibleWeekStartProvider._();

/// The Monday of the week that contains [SelectedDay].

final class VisibleWeekStartProvider
    extends $FunctionalProvider<LocalDate, LocalDate, LocalDate>
    with $Provider<LocalDate> {
  /// The Monday of the week that contains [SelectedDay].
  VisibleWeekStartProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'visibleWeekStartProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$visibleWeekStartHash();

  @$internal
  @override
  $ProviderElement<LocalDate> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocalDate create(Ref ref) {
    return visibleWeekStart(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalDate value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalDate>(value),
    );
  }
}

String _$visibleWeekStartHash() => r'c235847e92f75c23aca9503983754d7dff2e3824';

/// All tasks in the visible week, ordered by day and in-day order.

@ProviderFor(weekTasks)
final weekTasksProvider = WeekTasksProvider._();

/// All tasks in the visible week, ordered by day and in-day order.

final class WeekTasksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Task>>,
          List<Task>,
          Stream<List<Task>>
        >
    with $FutureModifier<List<Task>>, $StreamProvider<List<Task>> {
  /// All tasks in the visible week, ordered by day and in-day order.
  WeekTasksProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'weekTasksProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$weekTasksHash();

  @$internal
  @override
  $StreamProviderElement<List<Task>> $createElement($ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<List<Task>> create(Ref ref) {
    return weekTasks(ref);
  }
}

String _$weekTasksHash() => r'26ee1897d5a7992a728ad8adb496c51276873a1e';
