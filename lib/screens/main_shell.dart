import 'package:material_ui/material_ui.dart';
import '../state/app_store.dart';
import '../theme/app_theme.dart';
import 'activities_screens.dart';
import 'finance_screens.dart';
import 'plots_screens.dart';
import 'reports_profile_screens.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<Widget> _pages = [
    FarmPlotsScreen(),
    ActivitiesScreen(),
    FinanceScreen(),
    FarmReportsScreen(),
    ProfileSettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primarySoft,
        elevation: 4,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.grass_outlined),
            selectedIcon: const Icon(Icons.grass_rounded, color: AppColors.primary),
            label: store.tr('Plots', 'Petak'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
            label: store.tr('Activities', 'Aktiviti'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: const Icon(Icons.account_balance_wallet_rounded, color: AppColors.primary),
            label: store.tr('Finance', 'Kewangan'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart_rounded, color: AppColors.primary),
            label: store.tr('Reports', 'Laporan'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded, color: AppColors.primary),
            label: store.tr('Profile', 'Profil'),
          ),
        ],
      ),
    );
  }
}
