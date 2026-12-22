import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../state/app_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// 13. Activities Screen (Calendar / List)
class ActivitiesScreen extends StatefulWidget {
  const ActivitiesScreen({super.key});

  @override
  State<ActivitiesScreen> createState() => _ActivitiesScreenState();
}

class _ActivitiesScreenState extends State<ActivitiesScreen> {
  int _mode = 0; // 0 = Calendar, 1 = List
  int _selectedDay = 26;

  void _openAddPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Add Activity',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 14),
              _sheetAction(Icons.water_drop_outlined, 'Record Irrigation', () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const RecordIrrigationScreen(),
                  ),
                );
              }),
              _sheetAction(Icons.eco_outlined, 'Fertilization Record', () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const FertilizationRecordScreen(),
                  ),
                );
              }),
              _sheetAction(Icons.shield_outlined, 'Pest Control', () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const PestControlScreen(),
                  ),
                );
              }),
              _sheetAction(Icons.calendar_month_outlined, 'Irrigation Schedule',
                  () {
                Navigator.pop(context);
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const IrrigationScheduleScreen(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sheetAction(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: AppColors.primarySoft,
        child: Icon(icon, color: AppColors.primary),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final todayTasks =
        store.activities.where((a) => a.status == 'Due Today').toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(store.tr('Activities', 'Aktiviti')),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: 'Activity History',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const ActivityHistoryScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SegmentedPillToggle(
              options: const ['Calendar', 'List'],
              selectedIndex: _mode,
              onChanged: (i) => setState(() => _mode = i),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  if (_mode == 0) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(Icons.chevron_left_rounded),
                        Text(
                          'March 2025',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildCalendarGrid(store),
                    const SizedBox(height: 18),
                  ],
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Today's Tasks",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const ActivityHistoryScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'See All',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  ...todayTasks.map((t) => _activityRow(context, store, t)),
                  if (_mode == 1) ...[
                    const SizedBox(height: 12),
                    const Text(
                      'Completed Recently',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...store.activities
                        .where((a) => a.status != 'Due Today')
                        .map((t) => _activityRow(context, store, t)),
                  ],
                  const SizedBox(height: 14),
                  OutlineGreenButton(
                    label: 'Irrigation Schedule',
                    icon: Icons.water_drop_outlined,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const IrrigationScheduleScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            PrimaryButton(
              label: 'Add Activity',
              icon: Icons.add_rounded,
              onPressed: () => _openAddPicker(context),
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(AppStore store) {
    const weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final activeDays = store.activities.map((a) => a.dayOfMonth).toSet();

    // March 2025 starts on Saturday (offset 6)
    final cells = <int?>[
      null, null, null, null, null, null,
      for (int d = 1; d <= 31; d++) d,
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: weekdays
              .map((w) => SizedBox(
                    width: 36,
                    child: Text(
                      w,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ))
              .toList(),
        ),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 6,
            childAspectRatio: 1.05,
          ),
          itemCount: cells.length,
          itemBuilder: (_, i) {
            final day = cells[i];
            if (day == null) return const SizedBox.shrink();
            final selected = day == _selectedDay;
            final hasDot = activeDays.contains(day);
            return GestureDetector(
              onTap: () => setState(() => _selectedDay = day),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '$day',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight:
                            selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                  ),
                  if (hasDot && !selected)
                    Container(
                      margin: const EdgeInsets.only(top: 2),
                      width: 4,
                      height: 4,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _activityRow(BuildContext context, AppStore store, FarmActivity a) {
    final icon = switch (a.kind) {
      ActivityKind.irrigation => Icons.water_drop_outlined,
      ActivityKind.fertilization => Icons.eco_outlined,
      ActivityKind.pestControl => Icons.shield_outlined,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: InkWell(
        onTap: () {
          if (a.status == 'Due Today') {
            store.completeActivity(a.id);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${a.title} marked as Completed'),
                backgroundColor: AppColors.primary,
              ),
            );
          }
        },
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.primaryTint,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    a.title,
                    style: const TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    a.plotLabel,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            StatusBadge.fromStatus(a.status),
            const SizedBox(width: 4),
            const Icon(Icons.chevron_right_rounded,
                color: AppColors.textSecondary, size: 20),
          ],
        ),
      ),
    );
  }
}

/// 14. Irrigation Schedule Screen
class IrrigationScheduleScreen extends StatelessWidget {
  const IrrigationScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Irrigation Schedule')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryTint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: const [
                Icon(Icons.water_drop_outlined,
                    color: AppColors.primary, size: 26),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Next Irrigation',
                          style: TextStyle(
                              fontSize: 12.5, color: AppColors.textSecondary)),
                      Text('Tomorrow, Mar 27',
                          style: TextStyle(
                              fontSize: 15.5, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
                Icon(Icons.schedule_rounded, size: 18),
                SizedBox(width: 4),
                Text('8:00 AM', style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Upcoming Schedule',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              Text('See All',
                  style: TextStyle(
                      color: AppColors.primary, fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 12),
          ...store.irrigationSchedules.map(
            (s) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                children: [
                  CropThumb(imageAsset: s.imageAsset, size: 64, radius: 10),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.plotLabel,
                            style:
                                const TextStyle(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text('${s.dateLabel}\n${s.timeLabel}',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: AppColors.textSecondary,
                            )),
                      ],
                    ),
                  ),
                  StatusBadge.fromStatus(s.status),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          OutlineGreenButton(
            label: 'Add Schedule',
            icon: Icons.calendar_today_outlined,
            onPressed: () {
              store.addIrrigationSchedule(
                const IrrigationSchedule(
                  id: 's_new',
                  plotLabel: 'Plot A - Wheat',
                  dateLabel: 'Apr 5, 2025',
                  timeLabel: '7:30 AM',
                  status: 'Upcoming',
                  imageAsset: 'assets/images/crop_wheat.jpg',
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('New irrigation schedule added!'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
          const SizedBox(height: 22),
          const Text('Quick Actions',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _quickCard(
                  Icons.water_drop_outlined,
                  'Record\nIrrigation',
                  () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const RecordIrrigationScreen()),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickCard(
                  Icons.history_rounded,
                  'View History',
                  () => Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const ActivityHistoryScreen()),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickCard(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600)),
            ),
            const Icon(Icons.chevron_right_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}

/// 15. Record Irrigation Screen
class RecordIrrigationScreen extends StatefulWidget {
  const RecordIrrigationScreen({super.key});

  @override
  State<RecordIrrigationScreen> createState() => _RecordIrrigationScreenState();
}

class _RecordIrrigationScreenState extends State<RecordIrrigationScreen> {
  String _plot = 'Plot A - Wheat';
  String _duration = '2 Hours';
  final TextEditingController _qtyCtrl = TextEditingController();
  final TextEditingController _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Record Irrigation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Select Plot',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _plot,
              items: const ['Plot A - Wheat', 'Plot B - Tomato', 'Plot C - Corn']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _plot = v);
              },
            ),
            const SizedBox(height: 16),
            const FormCardRow(
              icon: Icons.calendar_today_outlined,
              label: 'Irrigation Date',
              value: 'Mar 26, 2025',
            ),
            const SizedBox(height: 16),
            const Text('Duration',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _duration,
              items: const ['1 Hour', '2 Hours', '3 Hours', '4 Hours']
                  .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _duration = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Water Quantity (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.water_drop_outlined),
                hintText: 'Enter quantity (m³)',
              ),
            ),
            const SizedBox(height: 16),
            const Text('Notes (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Add notes...'),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Save Record',
              icon: Icons.check_rounded,
              onPressed: () {
                store.addActivity(
                  FarmActivity(
                    id: 'a${DateTime.now().millisecondsSinceEpoch}',
                    kind: ActivityKind.irrigation,
                    title: 'Irrigation',
                    plotLabel: _plot,
                    dateLabel: 'Mar 26, 2025',
                    timeLabel: '8:00 AM',
                    dayOfMonth: 26,
                    status: 'Completed',
                    details: '$_duration • ${_qtyCtrl.text.trim()} m³',
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Irrigation record saved!'),
                    backgroundColor: AppColors.primary,
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// 16. Fertilization Record Screen
class FertilizationRecordScreen extends StatefulWidget {
  const FertilizationRecordScreen({super.key});

  @override
  State<FertilizationRecordScreen> createState() =>
      _FertilizationRecordScreenState();
}

class _FertilizationRecordScreenState extends State<FertilizationRecordScreen> {
  String _plot = 'Plot A - Wheat';
  String _fert = 'Urea Fertilizer';
  final TextEditingController _qtyCtrl = TextEditingController(text: '50');
  final TextEditingController _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Fertilization Record')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Add details about fertilizer application',
                style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 18),
            const Text('Select Plot',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _plot,
              items: const ['Plot A - Wheat', 'Plot B - Tomato', 'Plot C - Corn']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _plot = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Fertilizer Type',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _fert,
              items: const ['Urea Fertilizer', 'NPK 20-20-20', 'Organic Compost']
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _fert = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Quantity (kg)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.scale_outlined),
              ),
            ),
            const SizedBox(height: 16),
            const FormCardRow(
              icon: Icons.calendar_today_outlined,
              label: 'Application Date',
              value: 'Mar 27, 2025',
            ),
            const SizedBox(height: 16),
            const Text('Notes (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Add notes...'),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Save Record',
              icon: Icons.save_outlined,
              onPressed: () {
                store.addActivity(
                  FarmActivity(
                    id: 'a${DateTime.now().millisecondsSinceEpoch}',
                    kind: ActivityKind.fertilization,
                    title: 'Fertilization',
                    plotLabel: _plot,
                    dateLabel: 'Mar 27, 2025',
                    timeLabel: '9:00 AM',
                    dayOfMonth: 27,
                    status: 'Completed',
                    details: '$_fert • ${_qtyCtrl.text.trim()} kg',
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Fertilization record saved!'),
                    backgroundColor: AppColors.primary,
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// 17. Pest Control Screen
class PestControlScreen extends StatefulWidget {
  const PestControlScreen({super.key});

  @override
  State<PestControlScreen> createState() => _PestControlScreenState();
}

class _PestControlScreenState extends State<PestControlScreen> {
  String _crop = 'Tomato';
  String _problem = 'Aphids';
  String _treatment = 'Organic Pesticide';
  final TextEditingController _notesCtrl = TextEditingController();

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pest Control')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Record treatment for pests or diseases',
                style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 18),
            const Text('Select Crop',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _crop,
              items: const ['Tomato', 'Wheat', 'Corn', 'Onion']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _crop = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Problem Type',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _problem,
              items: const ['Aphids', 'Fungal Blight', 'Whiteflies', 'Leaf Miner']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _problem = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Treatment Details',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _treatment,
              items: const [
                'Organic Pesticide',
                'Neem Oil Spray',
                'Fungicide Copper'
              ]
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _treatment = v);
              },
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.cardBorder,
                  style: BorderStyle.solid,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.camera_alt_outlined,
                      color: AppColors.textSecondary),
                  SizedBox(width: 8),
                  Text('Tap to add photo (Optional)',
                      style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Notes (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              maxLines: 2,
              decoration: const InputDecoration(hintText: 'Add notes...'),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Save Record',
              icon: Icons.save_outlined,
              onPressed: () {
                store.addActivity(
                  FarmActivity(
                    id: 'a${DateTime.now().millisecondsSinceEpoch}',
                    kind: ActivityKind.pestControl,
                    title: 'Pest Control',
                    plotLabel: _crop,
                    dateLabel: 'Mar 26, 2025',
                    timeLabel: '4:00 PM',
                    dayOfMonth: 26,
                    status: 'Completed',
                    details: '$_problem • $_treatment',
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Pest control record saved!'),
                    backgroundColor: AppColors.primary,
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// 18. Activity History Screen
class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  @override
  State<ActivityHistoryScreen> createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  int _filter = 0; // 0=All, 1=Irrigation, 2=Fertilization, 3=Pest Control
  static const _filters = [
    'All',
    'Irrigation',
    'Fertilization',
    'Pest Control'
  ];

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final items = store.activities.where((a) {
      if (_filter == 0) return true;
      if (_filter == 1) return a.kind == ActivityKind.irrigation;
      if (_filter == 2) return a.kind == ActivityKind.fertilization;
      return a.kind == ActivityKind.pestControl;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Activity History')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('View all farm activities',
                style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final active = i == _filter;
                  return ChoiceChip(
                    label: Text(_filters[i]),
                    selected: active,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _filter = i),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide.none,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final a = items[i];
                  final icon = switch (a.kind) {
                    ActivityKind.irrigation => Icons.water_drop_outlined,
                    ActivityKind.fertilization => Icons.eco_outlined,
                    ActivityKind.pestControl => Icons.bug_report_outlined,
                  };
                  return Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      children: [
                        Icon(icon, color: AppColors.primary, size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(a.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15)),
                              Text('${a.dateLabel} • ${a.timeLabel}',
                                  style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary)),
                              Text(a.plotLabel,
                                  style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.textSecondary)),
                            ],
                          ),
                        ),
                        StatusBadge.fromStatus(a.status),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
