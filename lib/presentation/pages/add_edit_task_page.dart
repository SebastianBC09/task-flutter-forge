import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../../domain/entities/task.dart';
import '../providers/task_provider.dart';
import '../widgets/ios_style_button.dart';
import '../widgets/ios_style_text_field.dart';

/// Pantalla para agregar o editar una tarea
class AddEditTaskPage extends ConsumerStatefulWidget {
  const AddEditTaskPage({super.key, this.task});

  final Task? task;

  @override
  ConsumerState<AddEditTaskPage> createState() => _AddEditTaskPageState();
}

class _AddEditTaskPageState extends ConsumerState<AddEditTaskPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  final _formKey = GlobalKey<FormState>();

  String? _titleError;
  String? _descriptionError;
  bool _isLoading = false;

  bool get _isEditing => widget.task != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );

    // Agregar listeners para validación en tiempo real
    _titleController.addListener(_validateTitle);
    _descriptionController.addListener(_validateDescription);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _validateTitle() {
    setState(() {
      _titleError = Validators.validateTaskTitle(_titleController.text);
    });
  }

  void _validateDescription() {
    setState(() {
      _descriptionError = Validators.validateTaskDescription(
        _descriptionController.text,
      );
    });
  }

  Future<void> _saveTask() async {
    _validateTitle();
    _validateDescription();

    if (_titleError != null || _descriptionError != null) return;

    setState(() {
      _isLoading = true;
    });

    bool success;

    if (_isEditing) {
      success = await ref
          .read(taskNotifierProvider.notifier)
          .updateTask(
            task: widget.task!,
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
          );
    } else {
      success = await ref
          .read(taskNotifierProvider.notifier)
          .createTask(
            title: _titleController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
          );
    }

    setState(() {
      _isLoading = false;
    });

    if (success && mounted) {
      Navigator.of(context).pop();
      _showSuccessMessage(_isEditing ? 'Tarea actualizada' : 'Tarea creada');
    }
  }

  void _showSuccessMessage(String message) {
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

    Future.delayed(const Duration(seconds: 2), () {
      overlayEntry.remove();
    });
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskNotifierProvider);

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemGroupedBackground,
        border: null,
        middle: Text(_isEditing ? 'Editar tarea' : 'Nueva tarea'),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancelar'),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _canSave() ? _saveTask : null,
          child: Text(
            _isEditing ? 'Guardar' : 'Crear',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: _canSave()
                  ? CupertinoColors.systemBlue
                  : CupertinoColors.systemGrey,
            ),
          ),
        ),
      ),
      child: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppConstants.spacing),
            children: [
              // Información contextual
              Container(
                padding: const EdgeInsets.all(AppConstants.spacing),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(
                    AppConstants.borderRadius,
                  ),
                  border: Border.all(
                    color: CupertinoColors.systemBlue.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _isEditing ? CupertinoIcons.pencil : CupertinoIcons.add,
                      color: CupertinoColors.systemBlue,
                      size: 20,
                    ),
                    const SizedBox(width: AppConstants.smallSpacing),
                    Expanded(
                      child: Text(
                        _isEditing
                            ? 'Modifica los detalles de tu tarea'
                            : 'Añade una nueva tarea a tu lista',
                        style: const TextStyle(
                          color: CupertinoColors.systemBlue,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: AppConstants.largeSpacing),

              // Campo de título
              const Text(
                'Título',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: CupertinoColors.label,
                ),
              ),
              const SizedBox(height: AppConstants.smallSpacing),
              IOSStyleTextField(
                controller: _titleController,
                placeholder: 'Ingresa el título de la tarea',
                prefixIcon: CupertinoIcons.textformat,
                textCapitalization: TextCapitalization.sentences,
                maxLength: AppConstants.maxTaskTitleLength,
                errorText: _titleError,
                autofocus: !_isEditing,
              ),

              const SizedBox(height: AppConstants.largeSpacing),

              // Campo de descripción
              const Text(
                'Descripción (opcional)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: CupertinoColors.label,
                ),
              ),
              const SizedBox(height: AppConstants.smallSpacing),
              IOSStyleTextField(
                controller: _descriptionController,
                placeholder: 'Añade una descripción...',
                prefixIcon: CupertinoIcons.text_alignleft,
                textCapitalization: TextCapitalization.sentences,
                maxLines: 4,
                maxLength: AppConstants.maxTaskDescriptionLength,
                errorText: _descriptionError,
              ),

              const SizedBox(height: AppConstants.largeSpacing * 2),

              // Botón de acción principal
              IOSStyleButton(
                text: _isEditing ? 'Guardar cambios' : 'Crear tarea',
                onPressed: _canSave() ? _saveTask : null,
                isLoading: _isLoading,
                style: IOSButtonStyle.filled,
                icon: _isEditing
                    ? CupertinoIcons.checkmark
                    : CupertinoIcons.add,
              ),

              // Mostrar error del estado global si existe
              if (taskState.error != null) ...[
                const SizedBox(height: AppConstants.spacing),
                Container(
                  padding: const EdgeInsets.all(AppConstants.spacing),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemRed.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(
                      AppConstants.borderRadius,
                    ),
                    border: Border.all(
                      color: CupertinoColors.systemRed.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.exclamationmark_triangle_fill,
                        color: CupertinoColors.systemRed,
                        size: 20,
                      ),
                      const SizedBox(width: AppConstants.smallSpacing),
                      Expanded(
                        child: Text(
                          taskState.error!,
                          style: const TextStyle(
                            color: CupertinoColors.systemRed,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  bool _canSave() {
    return _titleController.text.trim().isNotEmpty &&
        _titleError == null &&
        _descriptionError == null &&
        !_isLoading;
  }
}
