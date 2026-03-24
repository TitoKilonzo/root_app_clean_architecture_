import 'package:flutter/material.dart';
import 'src/presentation/navigation/app_router.dart';
import 'src/presentation/navigation/navigation_service.dart';
import 'src/presentation/themes/app_theme.dart';
import 'src/services/storage/storage_service.dart';
import 'src/state_management/app_state_notifier.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(const RootApp());
}

class RootApp extends StatefulWidget {
  const RootApp({super.key});
  @override
  State<RootApp> createState() => _RootAppState();
}

class _RootAppState extends State<RootApp> {
  final _nav   = NavigationService();
  final _state = AppStateNotifier();

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _state,
    builder: (_, __) => MaterialApp(
      title: 'RootApp',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      navigatorKey: _nav.navigatorKey,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: AppRouter.login,
      debugShowCheckedModeBanner: false,
    ),
  );
}
