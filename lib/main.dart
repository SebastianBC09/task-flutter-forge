import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/onboarding_page.dart';
import 'presentation/providers/user_provider.dart';

void main() {
  runApp(const ProviderScope(child: TaskForgeApp()));
}

class TaskForgeApp extends StatelessWidget {
  const TaskForgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: AppConstants.appName,
      theme: const CupertinoThemeData(
        primaryColor: CupertinoColors.systemBlue,
        brightness: Brightness.light,
      ),
      home: const AppInitializer(),
      routes: {
        '/onboarding': (context) => const OnboardingPage(),
        '/home': (context) => const HomePage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Widget que decide qué pantalla mostrar al iniciar la app
class AppInitializer extends ConsumerWidget {
  const AppInitializer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFirstLaunchAsync = ref.watch(isFirstLaunchProvider);
    final userState = ref.watch(userNotifierProvider);

    return isFirstLaunchAsync.when(
      loading: () => const _LoadingScreen(),
      error: (_, __) =>
          const OnboardingPage(), // Si hay error, vamos al onboarding
      data: (isFirstLaunch) {
        // Si es el primer lanzamiento, mostrar onboarding
        if (isFirstLaunch) {
          return const OnboardingPage();
        }

        // Si no es el primer lanzamiento, verificar si hay usuario
        if (userState.user != null) {
          return const HomePage();
        }

        // Si no hay usuario pero no es primer lanzamiento, algo está mal
        // Mejor mostrar onboarding
        return const OnboardingPage();
      },
    );
  }
}

/// Pantalla de carga inicial
class _LoadingScreen extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              CupertinoIcons.checkmark_circle_fill,
              size: 80,
              color: CupertinoColors.systemBlue,
            ),
            SizedBox(height: 24),
            Text(
              AppConstants.appName,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: CupertinoColors.label,
              ),
            ),
            SizedBox(height: 16),
            CupertinoActivityIndicator(radius: 16),
          ],
        ),
      ),
    );
  }
}
