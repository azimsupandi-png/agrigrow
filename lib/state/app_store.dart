import 'package:material_ui/material_ui.dart';
import '../models/models.dart';

class AppStore extends ChangeNotifier {
  static const List<CropCatalogItem> cropCatalog = [
    CropCatalogItem(
      name: 'Wheat',
      category: 'Grains',
      subtitle: 'Cereal Crop',
      imageAsset: 'assets/images/crop_wheat.jpg',
      fallbackIcon: Icons.grass_rounded,
      fallbackBg: Color(0xFFFFF4D6),
      fallbackColor: Color(0xFF9F6B00),
    ),
    CropCatalogItem(
      name: 'Tomato',
      category: 'Vegetables',
      subtitle: 'Fruiting Vegetable',
      imageAsset: 'assets/images/crop_tomato.jpg',
      fallbackIcon: Icons.eco_rounded,
      fallbackBg: Color(0xFFFDECEA),
      fallbackColor: Color(0xFFC62828),
    ),
    CropCatalogItem(
      name: 'Corn',
      category: 'Grains',
      subtitle: 'Cereal Crop',
      imageAsset: 'assets/images/crop_corn.jpg',
      fallbackIcon: Icons.agriculture_rounded,
      fallbackBg: Color(0xFFEAF4EC),
      fallbackColor: Color(0xFF1F6A36),
    ),
    CropCatalogItem(
      name: 'Potato',
      category: 'Vegetables',
      subtitle: 'Root Vegetable',
      imageAsset: null,
      fallbackIcon: Icons.spa_rounded,
      fallbackBg: Color(0xFFF5EBDC),
      fallbackColor: Color(0xFF8C5A2B),
    ),
    CropCatalogItem(
      name: 'Onion',
      category: 'Vegetables',
      subtitle: 'Bulb Vegetable',
      imageAsset: 'assets/images/crop_onion.jpg',
      fallbackIcon: Icons.blur_circular_rounded,
      fallbackBg: Color(0xFFF5E6F0),
      fallbackColor: Color(0xFF7B245A),
    ),
    CropCatalogItem(
      name: 'Citrus',
      category: 'Fruits',
      subtitle: 'Orchard Fruit',
      imageAsset: null,
      fallbackIcon: Icons.wb_sunny_rounded,
      fallbackBg: Color(0xFFFFF0DB),
      fallbackColor: Color(0xFFD97706),
    ),
  ];

  final List<String> farms = ['Green Valley Farm', 'Nile Oasis Farm'];
  String selectedFarm = 'Green Valley Farm';

  UserProfile profile = const UserProfile(
    name: 'Omar Mohamed',
    email: 'omar@example.com',
    phone: '+20 111 234 5678',
    governorate: 'Dakahlia',
    role: 'Farmer',
    language: 'English',
    measurementUnit: 'Feddan & Qirat',
    notificationsEnabled: true,
  );

  final List<FarmPlot> plots = [
    const FarmPlot(
      id: 'p1',
      farmName: 'Green Valley Farm',
      name: 'Plot A',
      cropName: 'Wheat',
      area: 5,
      areaUnit: 'Feddan',
      soilType: 'Loamy',
      irrigationType: 'Drip Irrigation',
      status: 'Growing',
      plantingDate: 'Mar 15, 2025',
      harvestDate: 'Jun 15, 2025',
      variety: 'Local Variety',
      growthStage: 'Vegetative',
      growthPercent: 75,
      estimatedYieldTon: 3.5,
      imageAsset: 'assets/images/crop_wheat.jpg',
    ),
    const FarmPlot(
      id: 'p2',
      farmName: 'Green Valley Farm',
      name: 'Plot B',
      cropName: 'Tomato',
      area: 3,
      areaUnit: 'Feddan',
      soilType: 'Clay',
      irrigationType: 'Sprinkler',
      status: 'Growing',
      plantingDate: 'Mar 02, 2025',
      harvestDate: 'May 28, 2025',
      variety: 'Roma VF',
      growthStage: 'Flowering',
      growthPercent: 62,
      estimatedYieldTon: 4.8,
      imageAsset: 'assets/images/crop_tomato.jpg',
    ),
    const FarmPlot(
      id: 'p3',
      farmName: 'Green Valley Farm',
      name: 'Plot C',
      cropName: 'Corn',
      area: 2,
      areaUnit: 'Feddan',
      soilType: 'Sandy Loam',
      irrigationType: 'Furrow',
      status: 'Planned',
      plantingDate: 'Apr 01, 2025',
      harvestDate: 'Jul 20, 2025',
      variety: 'Hybrid Yellow',
      growthStage: 'Planned',
      growthPercent: 18,
      estimatedYieldTon: 2.9,
      imageAsset: 'assets/images/crop_corn.jpg',
    ),
    const FarmPlot(
      id: 'p4',
      farmName: 'Nile Oasis Farm',
      name: 'North Plot',
      cropName: 'Onion',
      area: 4,
      areaUnit: 'Feddan',
      soilType: 'Alluvial',
      irrigationType: 'Drip Irrigation',
      status: 'Growing',
      plantingDate: 'Feb 18, 2025',
      harvestDate: 'May 30, 2025',
      variety: 'Giza Red',
      growthStage: 'Bulb Formation',
      growthPercent: 80,
      estimatedYieldTon: 5.2,
      imageAsset: 'assets/images/crop_onion.jpg',
    ),
  ];

  final List<FarmActivity> activities = [
    const FarmActivity(
      id: 'a1',
      kind: ActivityKind.irrigation,
      title: 'Irrigation',
      plotLabel: 'Plot A - Wheat',
      dateLabel: 'Mar 26, 2025',
      timeLabel: '8:00 AM',
      dayOfMonth: 26,
      status: 'Due Today',
      details: '2 Hours • 120 m³ water',
    ),
    const FarmActivity(
      id: 'a2',
      kind: ActivityKind.fertilization,
      title: 'Fertilization',
      plotLabel: 'Plot B - Tomato',
      dateLabel: 'Mar 26, 2025',
      timeLabel: '9:30 AM',
      dayOfMonth: 26,
      status: 'Due Today',
      details: 'Urea Fertilizer • 50 kg',
    ),
    const FarmActivity(
      id: 'a3',
      kind: ActivityKind.pestControl,
      title: 'Pest Control',
      plotLabel: 'Plot C - Corn',
      dateLabel: 'Mar 26, 2025',
      timeLabel: '4:00 PM',
      dayOfMonth: 26,
      status: 'Due Today',
      details: 'Aphids • Organic Pesticide',
    ),
    const FarmActivity(
      id: 'a4',
      kind: ActivityKind.irrigation,
      title: 'Irrigation',
      plotLabel: 'Plot A',
      dateLabel: 'Mar 24, 2025',
      timeLabel: '8:00 AM',
      dayOfMonth: 24,
      status: 'Completed',
      details: '2 Hours • Drip cycle completed',
    ),
    const FarmActivity(
      id: 'a5',
      kind: ActivityKind.fertilization,
      title: 'Fertilization',
      plotLabel: 'Plot B',
      dateLabel: 'Mar 20, 2025',
      timeLabel: '10:00 AM',
      dayOfMonth: 20,
      status: 'Completed',
      details: 'NPK 20-20-20 • 35 kg',
    ),
    const FarmActivity(
      id: 'a6',
      kind: ActivityKind.pestControl,
      title: 'Pest Control',
      plotLabel: 'Plot A',
      dateLabel: 'Mar 19, 2025',
      timeLabel: '7:30 AM',
      dayOfMonth: 19,
      status: 'Completed',
      details: 'Leaf spot preventive spray',
    ),
    const FarmActivity(
      id: 'a7',
      kind: ActivityKind.irrigation,
      title: 'Irrigation',
      plotLabel: 'Plot C',
      dateLabel: 'Mar 17, 2025',
      timeLabel: '7:30 AM',
      dayOfMonth: 17,
      status: 'Completed',
      details: '1.5 Hours • Soil prep soak',
    ),
    const FarmActivity(
      id: 'a8',
      kind: ActivityKind.fertilization,
      title: 'Fertilization',
      plotLabel: 'Plot C',
      dateLabel: 'Mar 16, 2025',
      timeLabel: '9:00 AM',
      dayOfMonth: 16,
      status: 'Completed',
      details: 'Compost base layer',
    ),
  ];

  final List<IrrigationSchedule> irrigationSchedules = [
    const IrrigationSchedule(
      id: 's1',
      plotLabel: 'Plot A - Wheat',
      dateLabel: 'Mar 27, 2025',
      timeLabel: '8:00 AM',
      status: 'Upcoming',
      imageAsset: 'assets/images/crop_banner_wheat.jpg',
    ),
    const IrrigationSchedule(
      id: 's2',
      plotLabel: 'Plot B - Tomato',
      dateLabel: 'Mar 30, 2025',
      timeLabel: '7:30 AM',
      status: 'Upcoming',
      imageAsset: 'assets/images/crop_tomato.jpg',
    ),
    const IrrigationSchedule(
      id: 's3',
      plotLabel: 'Plot C - Corn',
      dateLabel: 'Apr 2, 2025',
      timeLabel: '8:00 AM',
      status: 'Upcoming',
      imageAsset: 'assets/images/crop_corn.jpg',
    ),
  ];

  final List<FinanceTransaction> transactions = [
    const FinanceTransaction(
      id: 't1',
      isIncome: true,
      title: 'Income - Wheat Sale',
      category: 'Crop Sale',
      plotLabel: 'Plot A - Wheat',
      dateLabel: 'Mar 25, 2025',
      amount: 5000,
      note: '2 Ton sold to local mill',
    ),
    const FinanceTransaction(
      id: 't2',
      isIncome: false,
      title: 'Expense - Fuel',
      category: 'Fuel',
      plotLabel: 'Plot A - Wheat',
      dateLabel: 'Mar 24, 2025',
      amount: 800,
      note: 'Diesel for irrigation pump',
    ),
    const FinanceTransaction(
      id: 't3',
      isIncome: false,
      title: 'Expense - Seeds',
      category: 'Seeds',
      plotLabel: 'Plot B - Tomato',
      dateLabel: 'Mar 20, 2025',
      amount: 1200,
      note: 'Certified hybrid seed pack',
    ),
    const FinanceTransaction(
      id: 't4',
      isIncome: true,
      title: 'Income - Tomato Wholesale',
      category: 'Crop Sale',
      plotLabel: 'Plot B - Tomato',
      dateLabel: 'Mar 12, 2025',
      amount: 10000,
      note: 'Bulk harvest crate delivery',
    ),
    const FinanceTransaction(
      id: 't5',
      isIncome: false,
      title: 'Expense - Fertilizer & Labor',
      category: 'Fertilizer',
      plotLabel: 'Plot A - Wheat',
      dateLabel: 'Mar 08, 2025',
      amount: 6500,
      note: 'Seasonal urea and field crew',
    ),
  ];

  final List<AppNotification> notifications = [
    const AppNotification(
      id: 'n1',
      kind: NotificationKind.task,
      title: 'Irrigation Reminder',
      body: 'Your farm needs irrigation tomorrow.',
      timeAgo: '2h ago',
      unread: true,
    ),
    const AppNotification(
      id: 'n2',
      kind: NotificationKind.update,
      title: 'Crop Update',
      body: 'The wheat crop is now in vegetative stage.',
      timeAgo: '4h ago',
      unread: true,
    ),
    const AppNotification(
      id: 'n3',
      kind: NotificationKind.alert,
      title: 'Pest Alert',
      body: 'Possible pest detected in Plot B.',
      timeAgo: '1d ago',
      unread: false,
    ),
    const AppNotification(
      id: 'n4',
      kind: NotificationKind.task,
      title: 'Task Completed',
      body: 'Fertilization task has been completed.',
      timeAgo: '1d ago',
      unread: false,
    ),
    const AppNotification(
      id: 'n5',
      kind: NotificationKind.update,
      title: 'General Update',
      body: 'New farming tips are available in the app.',
      timeAgo: '2d ago',
      unread: false,
    ),
  ];

  final List<FarmReport> reports = [
    const FarmReport(id: 'r1', title: 'Monthly Report', period: 'Mar 2025'),
    const FarmReport(id: 'r2', title: 'Crop Performance', period: 'Feb 2025'),
  ];

  final List<String> observations = [
    'Healthy deep-green foliage across Plot A. Moisture optimal.',
  ];

  List<FarmPlot> get currentFarmPlots =>
      plots.where((p) => p.farmName == selectedFarm).toList();

  double get totalIncome => transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get totalExpenses => transactions
      .where((t) => !t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get netProfit => totalIncome - totalExpenses;

  int get unreadNotificationCount =>
      notifications.where((n) => n.unread).length;

  void selectFarm(String farmName) {
    selectedFarm = farmName;
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    profile = updated;
    notifyListeners();
  }

  void addPlot(FarmPlot plot) {
    plots.insert(0, plot);
    notifyListeners();
  }

  void addActivity(FarmActivity activity) {
    activities.insert(0, activity);
    notifyListeners();
  }

  void completeActivity(String id) {
    final idx = activities.indexWhere((a) => a.id == id);
    if (idx != -1) {
      activities[idx] = activities[idx].copyWith(status: 'Completed');
      notifyListeners();
    }
  }

  void addIrrigationSchedule(IrrigationSchedule schedule) {
    irrigationSchedules.insert(0, schedule);
    notifyListeners();
  }

  void addTransaction(FinanceTransaction tx) {
    transactions.insert(0, tx);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (var i = 0; i < notifications.length; i++) {
      notifications[i] = notifications[i].copyWith(unread: false);
    }
    notifyListeners();
  }

  void generateReport(String title, String period) {
    reports.insert(
      0,
      FarmReport(
        id: 'r${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        period: period,
      ),
    );
    notifyListeners();
  }

  void addObservation(String note) {
    observations.insert(0, note);
    notifyListeners();
  }

  String? assetForCrop(String cropName) {
    for (final c in cropCatalog) {
      if (c.name.toLowerCase() == cropName.toLowerCase()) {
        return c.imageAsset;
      }
    }
    return null;
  }

  bool get isMalay => profile.language == 'Bahasa Melayu';

  String tr(String en, String ms) => isMalay ? ms : en;
}

class AppStoreScope extends InheritedNotifier<AppStore> {
  const AppStoreScope({
    super.key,
    required AppStore store,
    required super.child,
  }) : super(notifier: store);

  static AppStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStoreScope>();
    assert(scope != null, 'No AppStoreScope found in context');
    return scope!.notifier!;
  }
}
