import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/core/network/dio_client.dart';
import 'package:smart_task_manager/core/network/network_exceptions.dart';
import 'package:smart_task_manager/features/tasks/data/datasources/tasks_remote_datasource.dart';
import 'package:smart_task_manager/features/tasks/data/repositories/tasks_repository_impl.dart';
import 'package:smart_task_manager/features/tasks/domain/entities/task.dart';
import 'package:smart_task_manager/features/tasks/domain/repositories/tasks_repository.dart';
import 'package:smart_task_manager/features/tasks/domain/usecases/create_task.dart';
import 'package:smart_task_manager/features/tasks/domain/usecases/get_all_tasks.dart';

// This is a simplified setup for dependency injection.
// In a real app, this would be more structured.

final Provider<DioClient> dioClientProvider = Provider((ref) => DioClient());

final Provider<TasksRemoteDataSource> tasksRemoteDataSourceProvider = Provider(
  (ref) => TasksRemoteDataSource(ref.watch(dioClientProvider)),
);

final tasksRepositoryProvider = Provider<TasksRepository>(
  (ref) => TasksRepositoryImpl(ref.watch(tasksRemoteDataSourceProvider)),
);

final Provider<CreateTask> createTaskUseCaseProvider = Provider(
  (ref) => CreateTask(ref.watch(tasksRepositoryProvider)),
);

final Provider<GetAllTasks> getAllTasksUseCaseProvider = Provider(
  (ref) => GetAllTasks(ref.watch(tasksRepositoryProvider)),
);

final allTasksProvider = FutureProvider<List<Task>>((ref) {
  final getAllTasks = ref.watch(getAllTasksUseCaseProvider);
  return getAllTasks();
});

final tasksProvider =
    StateNotifierProvider<TasksNotifier, AsyncValue<void>>((ref) {
  return TasksNotifier(ref.watch(createTaskUseCaseProvider));
});

class TasksNotifier extends StateNotifier<AsyncValue<void>> {

  TasksNotifier(this._createTask) : super(const AsyncData(null));
  final CreateTask _createTask;

  Future<void> createTask(String title, String description) async {
    state = const AsyncLoading();
    try {
      await _createTask(Task(title: title, description: description));
      state = const AsyncData(null);
    } on NetworkException catch (e, st) {
      state = AsyncError(e, st);
      rethrow;
    }
  }
}