import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import '../pages/add_edit_task_page.dart';

/// Item de la lista de tareas
class TaskListItem extends ConsumerWidget {
  const TaskListItem({super.key, required this.task, this.showDivider = true});

  final Task task;
  final bool showDivider;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        CupertinoListTile(
          padding: const EdgeInsets.all(AppConstants.spacing),
          leading: GestureDetector(
            onTap: () => _toggleCompletion(ref),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: task.isCompleted
                    ? CupertinoColors.systemGreen
                    : CupertinoColors.transparent,
                border: task.isCompleted
                    ? null
                    : Border.all(color: CupertinoColors.systemGrey, width: 2),
              ),
              child: task.isCompleted
                  ? const Icon(
                      CupertinoIcons.check_mark,
                      color: CupertinoColors.white,
                      size: 16,
                    )
                  : null,
            ),
          ),
          title: Text(
            task.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: task.isCompleted
                  ? CupertinoColors.systemGrey
                  : CupertinoColors.label,
              decoration: task.isCompleted
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
            ),
          ),
          subtitle: task.description?.isNotEmpty == true
              ? Text(
                  task.description!,
                  style: TextStyle(
                    fontSize: 14,
                    color: task.isCompleted
                        ? CupertinoColors.systemGrey3
                        : CupertinoColors.secondaryLabel,
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                )
              : null,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Botón de editar
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _navigateToEdit(context),
                child: const Icon(
                  CupertinoIcons.pencil,
                  color: CupertinoColors.systemBlue,
                  size: 20,
                ),
              ),

              const SizedBox(width: AppConstants.smallSpacing),

              // Botón de eliminar
              CupertinoButton(
                padding: EdgeInsets.zero,
                onPressed: () => _showDeleteConfirmation(context, ref),
                child: const Icon(
                  CupertinoIcons.trash,
                  color: CupertinoColors.systemRed,
                  size: 20,
                ),
              ),
            ],
          ),
          onTap: () => _navigateToEdit(context),
        ),

        if (showDivider)
          Container(
            height: 1,
            margin: const EdgeInsets.only(left: 64),
            color: CupertinoColors.separator,
          ),
      ],
    );
  }

  void _toggleCompletion(WidgetRef ref) {
    ref.read(taskNotifierProvider.notifier).toggleTaskCompletion(task);
  }

  void _navigateToEdit(BuildContext context) {
    Navigator.of(context).push(
      CupertinoPageRoute(builder: (context) => AddEditTaskPage(task: task)),
    );
  }

  void _showDeleteConfirmation(BuildContext context, WidgetRef ref) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Eliminar tarea'),
        content: Text('¿Estás seguro de que quieres eliminar "${task.title}"?'),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          CupertinoDialogAction(
            onPressed: () async {
              Navigator.of(context).pop();
              final success = await ref
                  .read(taskNotifierProvider.notifier)
                  .deleteTask(task);

              if (success && context.mounted) {
                // Mostrar feedback de éxito
                _showSuccessMessage(context, 'Tarea eliminada');
              }
            },
            isDestructiveAction: true,
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }

  void _showSuccessMessage(BuildContext context, String message) {
    // En iOS se podría usar un toast o banner, aquí usamos un simple feedback
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 60,
        left: AppConstants.spacing,
        right: AppConstants.spacing,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          child: Container(
            padding: const EdgeInsets.all(AppConstants.spacing),
            decoration: BoxDecoration(
              color: CupertinoColors.systemGreen,
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              boxShadow: [
                BoxShadow(
                  color: CupertinoColors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(
                  CupertinoIcons.checkmark_circle_fill,
                  color: CupertinoColors.white,
                  size: 20,
                ),
                const SizedBox(width: AppConstants.smallSpacing),
                Text(
                  message,
                  style: const TextStyle(
                    color: CupertinoColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    // Remover después de 2 segundos
    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }
}
