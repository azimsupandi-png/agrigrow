import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'screens/auth_screens.dart';
import 'state/app_store.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const AgriGrowApp());
}

class AgriGrowApp extends StatefulWidget {
  const AgriGrowApp({super.key});

  @override
  State<AgriGrowApp> createState() => _AgriGrowAppState();
}

class _AgriGrowAppState extends State<AgriGrowApp> {
  final AppStore _store = AppStore();

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppStoreScope(
      store: _store,
      child: MaterialApp(
        title: 'AgriGrow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const SplashScreen(),
      ),
    );
  }
}
