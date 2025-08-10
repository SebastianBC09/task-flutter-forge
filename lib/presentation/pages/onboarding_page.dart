import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../../core/utils/validators.dart';
import '../providers/user_provider.dart';
import '../widgets/ios_style_button.dart';
import '../widgets/ios_style_text_field.dart';

/// Pantalla de onboarding para capturar el nombre del usuario
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _nameError;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _validateName() {
    setState(() {
      _nameError = Validators.validateUserName(_nameController.text);
    });
  }

  Future<void> _createUser() async {
    _validateName();

    if (_nameError != null) return;

    final success = await ref
        .read(userNotifierProvider.notifier)
        .createUser(_nameController.text);

    if (success && mounted) {
      // Marcamos el primer lanzamiento como completado
      ref.read(setFirstLaunchCompletedProvider(true));

      // Navegamos a la pantalla principal
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final userState = ref.watch(userNotifierProvider);

    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.largeSpacing),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),

              // Logo/Icono de la app
              const Icon(
                CupertinoIcons.checkmark_circle_fill,
                size: 80,
                color: CupertinoColors.systemBlue,
              ),

              const SizedBox(height: AppConstants.largeSpacing),

              // Título de bienvenida
              const Text(
                'Bienvenido a ${AppConstants.appName}',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: CupertinoColors.label,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppConstants.spacing),

              // Subtítulo
              const Text(
                'Organiza tus tareas de manera simple y eficiente',
                style: TextStyle(
                  fontSize: 18,
                  color: CupertinoColors.secondaryLabel,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppConstants.largeSpacing * 2),

              // Campo de nombre
              Form(
                key: _formKey,
                child: IOSStyleTextField(
                  controller: _nameController,
                  placeholder: 'Tu nombre',
                  prefixIcon: CupertinoIcons.person_fill,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (_) => _validateName(),
                  errorText: _nameError,
                ),
              ),

              const SizedBox(height: AppConstants.largeSpacing),

              // Botón de continuar
              IOSStyleButton(
                text: 'Comenzar',
                onPressed:
                    _nameController.text.trim().isNotEmpty && _nameError == null
                    ? _createUser
                    : null,
                isLoading: userState.isLoading,
                style: IOSButtonStyle.filled,
              ),

              // Mostrar error si existe
              if (userState.error != null) ...[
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
                          userState.error!,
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

              const Spacer(flex: 2),

              // Texto informativo
              const Text(
                'Tus datos se guardan de forma segura en tu dispositivo',
                style: TextStyle(
                  fontSize: 12,
                  color: CupertinoColors.tertiaryLabel,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
