import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../state/app_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// 7. Farm Plots Screen
class FarmPlotsScreen extends StatelessWidget {
  const FarmPlotsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final plots = store.currentFarmPlots;

    return Scaffold(
      appBar: AppBar(
        title: Text(store.tr('Farm Plots', 'Petak Ladang')),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded, size: 26),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AddPlotScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              initialValue: store.selectedFarm,
              decoration: const InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              ),
              items: store.farms
                  .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                  .toList(),
              onChanged: (v) {
                if (v != null) store.selectFarm(v);
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: plots.length,
                separatorBuilder: (_, _) => const Divider(height: 22),
                itemBuilder: (context, i) {
                  final p = plots[i];
                  return InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CropDetailsScreen(plot: p),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          CropThumb(
                            imageAsset: p.imageAsset,
                            size: 74,
                            radius: 12,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p.name,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  p.cropName,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  'Area: ${p.area.toStringAsFixed(0)} ${p.areaUnit}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                StatusBadge.fromStatus(p.status),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.chevron_right_rounded,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: store.tr('Add New Plot', 'Tambah Petak Baru'),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AddPlotScreen()),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

/// 8. Add Plot Screen
class AddPlotScreen extends StatefulWidget {
  const AddPlotScreen({super.key});

  @override
  State<AddPlotScreen> createState() => _AddPlotScreenState();
}

class _AddPlotScreenState extends State<AddPlotScreen> {
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _areaCtrl = TextEditingController(text: '3');
  String _unit = 'Feddan';
  String _soil = 'Loamy';
  String _irrigation = 'Drip Irrigation';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _areaCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Add Plot')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Plot Name',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(hintText: 'e.g. Plot D'),
            ),
            const SizedBox(height: 18),
            const Text('Plot Area',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _areaCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(hintText: 'Enter area'),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  width: 132,
                  child: DropdownButtonFormField<String>(
                    initialValue: _unit,
                    items: const ['Feddan', 'Acre', 'Hectare']
                        .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _unit = v);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Text('Soil Type',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _soil,
              items: const ['Loamy', 'Clay', 'Sandy Loam', 'Alluvial']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _soil = v);
              },
            ),
            const SizedBox(height: 18),
            const Text('Irrigation Type',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _irrigation,
              items: const ['Drip Irrigation', 'Sprinkler', 'Furrow', 'Manual']
                  .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _irrigation = v);
              },
            ),
            const SizedBox(height: 36),
            PrimaryButton(
              label: 'Save Plot',
              onPressed: () {
                final name = _nameCtrl.text.trim().isEmpty
                    ? 'Plot D'
                    : _nameCtrl.text.trim();
                final area = double.tryParse(_areaCtrl.text.trim()) ?? 3.0;
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => SelectCropScreen(
                      pendingFarm: store.selectedFarm,
                      pendingName: name,
                      pendingArea: area,
                      pendingUnit: _unit,
                      pendingSoil: _soil,
                      pendingIrrigation: _irrigation,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// 9. Select Crop Screen
class SelectCropScreen extends StatefulWidget {
  final String pendingFarm;
  final String pendingName;
  final double pendingArea;
  final String pendingUnit;
  final String pendingSoil;
  final String pendingIrrigation;

  const SelectCropScreen({
    super.key,
    required this.pendingFarm,
    required this.pendingName,
    required this.pendingArea,
    required this.pendingUnit,
    required this.pendingSoil,
    required this.pendingIrrigation,
  });

  @override
  State<SelectCropScreen> createState() => _SelectCropScreenState();
}

class _SelectCropScreenState extends State<SelectCropScreen> {
  String _query = '';
  String _category = 'All';
  String _selectedCrop = 'Tomato';

  static const _categories = ['All', 'Grains', 'Vegetables', 'Fruits'];

  @override
  Widget build(BuildContext context) {
    final items = AppStore.cropCatalog.where((c) {
      final catOk = _category == 'All' || c.category == _category;
      final qOk = _query.isEmpty ||
          c.name.toLowerCase().contains(_query.toLowerCase());
      return catOk && qOk;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Select Crop')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            const SizedBox(height: 6),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: 'Search crop (e.g. Wheat, Tomato)',
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _categories.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final cat = _categories[i];
                  final active = cat == _category;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: active,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _category = cat),
                    selectedColor: AppColors.primarySoft,
                    backgroundColor: AppColors.surface,
                    side: BorderSide(
                      color: active ? AppColors.primary : Colors.transparent,
                    ),
                    labelStyle: TextStyle(
                      color: active
                          ? AppColors.primary
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: items.length,
                separatorBuilder: (_, _) => const Divider(height: 16),
                itemBuilder: (_, i) {
                  final crop = items[i];
                  final selected = crop.name == _selectedCrop;
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => _selectedCrop = crop.name),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          CropThumb(
                            imageAsset: crop.imageAsset,
                            size: 56,
                            radius: 10,
                            fallbackIcon: crop.fallbackIcon,
                            fallbackBg: crop.fallbackBg,
                            fallbackColor: crop.fallbackColor,
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  crop.name,
                                  style: const TextStyle(
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  crop.category,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: selected
                                    ? AppColors.primary
                                    : AppColors.textMuted,
                                width: selected ? 6 : 1.8,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Continue',
              onPressed: () {
                final chosen = AppStore.cropCatalog.firstWhere(
                  (c) => c.name == _selectedCrop,
                  orElse: () => AppStore.cropCatalog.first,
                );
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CropSetupScreen(
                      farmName: widget.pendingFarm,
                      plotName: widget.pendingName,
                      area: widget.pendingArea,
                      unit: widget.pendingUnit,
                      soil: widget.pendingSoil,
                      irrigation: widget.pendingIrrigation,
                      crop: chosen,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

/// 10. Crop Setup Screen
class CropSetupScreen extends StatefulWidget {
  final String farmName;
  final String plotName;
  final double area;
  final String unit;
  final String soil;
  final String irrigation;
  final CropCatalogItem crop;

  const CropSetupScreen({
    super.key,
    required this.farmName,
    required this.plotName,
    required this.area,
    required this.unit,
    required this.soil,
    required this.irrigation,
    required this.crop,
  });

  @override
  State<CropSetupScreen> createState() => _CropSetupScreenState();
}

class _CropSetupScreenState extends State<CropSetupScreen> {
  String _plantingDate = 'Mar 15, 2025';
  String _harvestDate = 'Jun 15, 2025';
  String _variety = 'Local Variety';

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Crop Setup',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'Add crop information',
              style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryTint,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  CropThumb(
                    imageAsset: widget.crop.imageAsset,
                    size: 76,
                    radius: 14,
                    fallbackIcon: widget.crop.fallbackIcon,
                    fallbackBg: widget.crop.fallbackBg,
                    fallbackColor: widget.crop.fallbackColor,
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.crop.name,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        widget.crop.subtitle,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FormCardRow(
              icon: Icons.calendar_today_outlined,
              label: 'Planting Date',
              value: _plantingDate,
              onTap: () => setState(() => _plantingDate = 'Mar 20, 2025'),
            ),
            const SizedBox(height: 12),
            FormCardRow(
              icon: Icons.event_available_outlined,
              label: 'Expected Harvest Date',
              value: _harvestDate,
              onTap: () => setState(() => _harvestDate = 'Jun 28, 2025'),
            ),
            const SizedBox(height: 12),
            FormCardRow(
              icon: Icons.eco_outlined,
              label: 'Crop Variety',
              value: _variety,
              onTap: () => setState(() {
                _variety = _variety == 'Local Variety'
                    ? 'Hybrid High-Yield'
                    : 'Local Variety';
              }),
            ),
            const Spacer(),
            PrimaryButton(
              label: 'Save Crop',
              onPressed: () {
                store.addPlot(
                  FarmPlot(
                    id: 'p${DateTime.now().millisecondsSinceEpoch}',
                    farmName: widget.farmName,
                    name: widget.plotName,
                    cropName: widget.crop.name,
                    area: widget.area,
                    areaUnit: widget.unit,
                    soilType: widget.soil,
                    irrigationType: widget.irrigation,
                    status: 'Growing',
                    plantingDate: _plantingDate,
                    harvestDate: _harvestDate,
                    variety: _variety,
                    growthStage: 'Germination',
                    growthPercent: 25,
                    estimatedYieldTon: 3.2,
                    imageAsset: widget.crop.imageAsset,
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${widget.plotName} saved with ${widget.crop.name}!'),
                    backgroundColor: AppColors.primary,
                  ),
                );
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

/// 11. Crop Details Screen
class CropDetailsScreen extends StatelessWidget {
  final FarmPlot plot;
  const CropDetailsScreen({super.key, required this.plot});

  @override
  Widget build(BuildContext context) {
    final banner = plot.cropName == 'Wheat'
        ? 'assets/images/crop_banner_wheat.jpg'
        : plot.imageAsset;

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Crop Details',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'Complete overview of your crop',
              style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: banner != null
                      ? Image.asset(
                          banner,
                          width: double.infinity,
                          height: 158,
                          fit: BoxFit.cover,
                        )
                      : Container(
                          width: double.infinity,
                          height: 158,
                          color: AppColors.primarySoft,
                          child: const Icon(
                            Icons.eco_rounded,
                            size: 56,
                            color: AppColors.primary,
                          ),
                        ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.check_circle_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Healthy',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            InkWell(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CropMonitoringScreen(plot: plot),
                  ),
                );
              },
              borderRadius: BorderRadius.circular(14),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: AppColors.primarySoft,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.eco_rounded, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          plot.cropName,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '${plot.name} • ${plot.area.toStringAsFixed(1)} ${plot.areaUnit}',
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.1,
              children: [
                _statTile(Icons.calendar_today_outlined, 'Planting Date',
                    plot.plantingDate),
                _statTile(Icons.agriculture_outlined, 'Harvest Date',
                    plot.harvestDate),
                _statTile(
                    Icons.spa_outlined, 'Growth Stage', plot.growthStage),
                _statTile(Icons.bar_chart_rounded, 'Estimated Yield',
                    '${plot.estimatedYieldTon} Ton'),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Recent Activities',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Row(
                children: const [
                  Icon(Icons.water_drop_outlined, color: AppColors.textPrimary),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Irrigation',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        Text('Apr 20, 2025',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            )),
                      ],
                    ),
                  ),
                  StatusBadge(label: 'Done'),
                  SizedBox(width: 6),
                  Icon(Icons.chevron_right_rounded,
                      color: AppColors.textSecondary),
                ],
              ),
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              label: 'View Monitoring',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CropMonitoringScreen(plot: plot),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _statTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 12. Crop Monitoring Screen
class CropMonitoringScreen extends StatefulWidget {
  final FarmPlot plot;
  const CropMonitoringScreen({super.key, required this.plot});

  @override
  State<CropMonitoringScreen> createState() => _CropMonitoringScreenState();
}

class _CropMonitoringScreenState extends State<CropMonitoringScreen> {
  int _tab = 0;
  static const _tabs = ['Overview', 'Growth', 'Health', 'Weather'];

  void _showAddObservation(BuildContext context, AppStore store) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Add Observation'),
        content: TextField(
          controller: ctrl,
          maxLines: 3,
          decoration: const InputDecoration(
            hintText: 'Write field observation notes...',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                store.addObservation(ctrl.text.trim());
              }
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Crop Monitoring',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'Track your crop health and progress',
              style: TextStyle(fontSize: 14.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _tabs.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final active = i == _tab;
                  return ChoiceChip(
                    label: Text(_tabs[i]),
                    selected: active,
                    showCheckmark: false,
                    onSelected: (_) => setState(() => _tab = i),
                    selectedColor: AppColors.primary,
                    backgroundColor: AppColors.surface,
                    side: BorderSide.none,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            if (_tab == 3)
              _weatherCard()
            else
              Row(
                children: [
                  CircularProgressRing(
                    percent: widget.plot.growthPercent,
                    size: 138,
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _infoLine(Icons.grass_rounded, 'Current Stage',
                            widget.plot.growthStage),
                        const SizedBox(height: 12),
                        _infoLine(Icons.calendar_month_outlined, 'Next Task',
                            'Fertilization'),
                        const SizedBox(height: 12),
                        _infoLine(Icons.schedule_rounded, 'Due', 'In 10 Days'),
                      ],
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Growth Timeline',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _stageNode('Planting', 'Mar 15', done: true),
                _stageNode('Germination', 'Mar 25', done: true),
                _stageNode('Vegetative', 'Apr 20', current: true),
                _stageNode('Flowering', 'May 10'),
              ],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.primaryTint,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.lightbulb_outline_rounded,
                      color: AppColors.primary, size: 22),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Expert Tip',
                            style: TextStyle(fontWeight: FontWeight.w700)),
                        SizedBox(height: 2),
                        Text(
                          'Ensure regular irrigation during the vegetative stage.',
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Field Observations',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            ...store.observations.map(
              (note) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Text(note, style: const TextStyle(fontSize: 13)),
              ),
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              label: 'Add Observation',
              onPressed: () => _showAddObservation(context, store),
            ),
            const SizedBox(height: 22),
          ],
        ),
      ),
    );
  }

  Widget _weatherCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.infoSoft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: const [
          Icon(Icons.wb_sunny_rounded, size: 46, color: AppColors.warning),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('28°C • Sunny & Clear',
                    style:
                        TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                SizedBox(height: 4),
                Text('Humidity 54% • Wind 12 km/h • Rain 10%',
                    style: TextStyle(
                        fontSize: 13, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoLine(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(
                    fontSize: 11.5, color: AppColors.textSecondary)),
            Text(value,
                style: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.w700)),
          ],
        ),
      ],
    );
  }

  Widget _stageNode(String label, String date,
      {bool done = false, bool current = false}) {
    return Column(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done
                ? AppColors.primary
                : (current ? AppColors.primarySoft : AppColors.divider),
          ),
          child: Icon(
            done
                ? Icons.check_rounded
                : (current ? Icons.eco_rounded : Icons.circle),
            size: done || current ? 17 : 8,
            color: done
                ? Colors.white
                : (current ? AppColors.primary : AppColors.textMuted),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: current ? FontWeight.w700 : FontWeight.w500,
            color: current ? AppColors.primary : AppColors.textPrimary,
          ),
        ),
        Text(
          date,
          style: const TextStyle(fontSize: 10.5, color: AppColors.textMuted),
        ),
      ],
    );
  }
}
