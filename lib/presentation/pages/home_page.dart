import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import '../providers/user_provider.dart';
import '../widgets/task_list_item.dart';

import '../widgets/empty_state_widget.dart';
import '../widgets/error_widget.dart';
import 'add_edit_task_page.dart';

/// Pantalla principal con la lista de tareas
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    // Cargar tareas al inicializar la pantalla
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(taskNotifierProvider.notifier).refreshTasks();
    });
  }

  Future<void> _refreshTasks() async {
    await ref.read(taskNotifierProvider.notifier).refreshTasks();
  }

  void _navigateToAddTask() {
    Navigator.of(
      context,
    ).push(CupertinoPageRoute(builder: (context) => const AddEditTaskPage()));
  }

  void _showSettingsBottomSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => _buildSettingsBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userNotifierProvider);
    final taskState = ref.watch(taskNotifierProvider);

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: _buildNavigationBar(userState),
      child: SafeArea(child: _buildBody(taskState)),
    );
  }

  CupertinoNavigationBar _buildNavigationBar(UserState userState) {
    return CupertinoNavigationBar(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      border: null,
      middle: Column(
        children: [
          const Text(
            AppConstants.appName,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          if (userState.user != null)
            Text(
              'Hola, ${userState.user!.name}',
              style: const TextStyle(
                fontSize: 12,
                color: CupertinoColors.secondaryLabel,
              ),
            ),
        ],
      ),
      leading: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: _showSettingsBottomSheet,
        child: const Icon(CupertinoIcons.gear_alt_fill, size: 24),
      ),
      trailing: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: _navigateToAddTask,
        child: const Icon(CupertinoIcons.add, size: 28),
      ),
    );
  }

  Widget _buildBody(TaskState taskState) {
    if (taskState.isLoading) {
      return const Center(child: CupertinoActivityIndicator(radius: 20));
    }

    if (taskState.error != null) {
      return ErrorDisplayWidget(
        message: taskState.error!,
        onRetry: () => ref.read(taskNotifierProvider.notifier).loadTasks(),
        onDismiss: () => ref.read(taskNotifierProvider.notifier).clearError(),
      );
    }

    if (taskState.tasks.isEmpty) {
      return EmptyStateWidget(
        icon: CupertinoIcons.checkmark_circle,
        title: '¡Todo listo!',
        message: 'No tienes tareas pendientes.\n¿Qué tal si añades una nueva?',
        actionText: 'Crear tarea',
        onAction: _navigateToAddTask,
      );
    }

    return CustomScrollView(
      slivers: [
        // Pull to refresh
        CupertinoSliverRefreshControl(onRefresh: _refreshTasks),

        // Lista de tareas
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(AppConstants.spacing),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Estadísticas rápidas
                _buildTasksStats(taskState),

                const SizedBox(height: AppConstants.largeSpacing),

                // Tareas pendientes
                if (taskState.pendingTasks.isNotEmpty) ...[
                  const Text(
                    'Pendientes',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.label,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacing),
                  _buildTasksList(taskState.pendingTasks),
                  const SizedBox(height: AppConstants.largeSpacing),
                ],

                // Tareas completadas
                if (taskState.completedTasks.isNotEmpty) ...[
                  const Text(
                    'Completadas',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: CupertinoColors.label,
                    ),
                  ),
                  const SizedBox(height: AppConstants.spacing),
                  _buildTasksList(taskState.completedTasks),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTasksStats(TaskState taskState) {
    final totalTasks = taskState.tasks.length;
    final completedTasks = taskState.completedTasks.length;
    final pendingTasks = taskState.pendingTasks.length;
    final completionRate = totalTasks > 0 ? (completedTasks / totalTasks) : 0.0;

    return Container(
      padding: const EdgeInsets.all(AppConstants.spacing),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildStatItem(
              'Total',
              totalTasks.toString(),
              CupertinoIcons.list_bullet,
              CupertinoColors.systemBlue,
            ),
          ),
          Expanded(
            child: _buildStatItem(
              'Pendientes',
              pendingTasks.toString(),
              CupertinoIcons.clock,
              CupertinoColors.systemOrange,
            ),
          ),
          Expanded(
            child: _buildStatItem(
              'Completadas',
              '${(completionRate * 100).round()}%',
              CupertinoIcons.checkmark_circle_fill,
              CupertinoColors.systemGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: AppConstants.smallSpacing),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: CupertinoColors.label,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: CupertinoColors.secondaryLabel,
          ),
        ),
      ],
    );
  }

  Widget _buildTasksList(List<Task> tasks) {
    return Container(
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: tasks.asMap().entries.map((entry) {
          final index = entry.key;
          final task = entry.value;
          final isLast = index == tasks.length - 1;

          return TaskListItem(task: task, showDivider: !isLast);
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsBottomSheet() {
    return CupertinoActionSheet(
      title: const Text('Configuración'),
      actions: [
        CupertinoActionSheetAction(
          onPressed: () {
            Navigator.of(context).pop();
            _showLogoutConfirmation();
          },
          isDestructiveAction: true,
          child: const Text('Cerrar sesión'),
        ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () => Navigator.of(context).pop(),
        child: const Text('Cancelar'),
      ),
    );
  }

  void _showLogoutConfirmation() {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text(
          '¿Estás seguro de que quieres cerrar sesión? Se eliminarán todos los datos locales.',
        ),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          CupertinoDialogAction(
            onPressed: () async {
              final navigator = Navigator.of(context);
              navigator.pop();
              await ref.read(userNotifierProvider.notifier).clearUser();
              if (mounted) {
                navigator.pushReplacementNamed('/onboarding');
              }
            },
            isDestructiveAction: true,
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
  }
}
