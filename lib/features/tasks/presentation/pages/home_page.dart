import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_task_manager/features/tasks/presentation/pages/create_task_page.dart';
import 'package:smart_task_manager/features/tasks/presentation/providers/tasks_provider.dart';
import 'package:smart_task_manager/features/tasks/presentation/widgets/task_card.dart';
import 'package:smart_task_manager/l10n/l10n.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final SearchController _searchController = SearchController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _query = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final allTasks = ref.watch(allTasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.homePageTitle),
        actions: [
          SearchAnchor(
            searchController: _searchController,
            builder: (context, controller) {
              return IconButton(
                icon: const Icon(Icons.search),
                onPressed: () => controller.openView(),
              );
            },
            suggestionsBuilder: (context, controller) {
              return allTasks.when(
                data: (tasks) {
                  final filteredTasks = tasks
                      .where(
                        (task) => task.title.toLowerCase().contains(
                          _query.toLowerCase(),
                        ),
                      )
                      .toList();
                  return filteredTasks.map((task) {
                    return ListTile(
                      title: Text(task.title),
                      onTap: () => controller.closeView(task.title),
                    );
                  });
                },
                loading: () => [
                  const Center(child: CircularProgressIndicator()),
                ],
                error: (e, st) => [ListTile(title: Text('Error: $e'))],
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(allTasksProvider),
          ),
        ],
      ),
      body: allTasks.when(
        data: (tasks) {
          final displayedTasks = _query.isEmpty
              ? tasks
              : tasks
                    .where(
                      (task) => task.title.toLowerCase().contains(
                        _query.toLowerCase(),
                      ),
                    )
                    .toList();

          if (displayedTasks.isEmpty) {
            return const Center(child: Text('No tasks yet.'));
          }
          return ListView.builder(
            itemCount: displayedTasks.length,
            itemBuilder: (context, index) {
              return TaskCard(task: displayedTasks[index]);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const CreateTaskPage()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
