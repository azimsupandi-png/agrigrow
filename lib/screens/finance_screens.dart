import 'package:material_ui/material_ui.dart';
import '../models/models.dart';
import '../state/app_store.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

/// 19. Finance Screen
class FinanceScreen extends StatefulWidget {
  const FinanceScreen({super.key});

  @override
  State<FinanceScreen> createState() => _FinanceScreenState();
}

class _FinanceScreenState extends State<FinanceScreen> {
  int _tab = 0; // 0 = Overview, 1 = Transactions

  void _openAddTransaction(BuildContext context) {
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
              const Text('Add Transaction',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: AppColors.primarySoft,
                  child: Icon(Icons.trending_up_rounded,
                      color: AppColors.primary),
                ),
                title: const Text('Add Income',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Crop sales & harvest revenue'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const AddIncomeScreen()),
                  );
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: AppColors.dangerSoft,
                  child: Icon(Icons.local_gas_station_outlined,
                      color: AppColors.danger),
                ),
                title: const Text('Add Expense',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Fuel, seeds, fertilizer, labor'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (_) => const AddExpenseScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _fmt(double v) {
    final s = v.toInt().toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      final pos = s.length - i;
      buf.write(s[i]);
      if (pos > 1 && pos % 3 == 1) buf.write(',');
    }
    return buf.toString();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    final txs = store.transactions;

    return Scaffold(
      appBar: AppBar(
        title: Text(store.tr('Finance', 'Kewangan')),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined, size: 21),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SegmentedPillToggle(
              options: const ['Overview', 'Transactions'],
              selectedIndex: _tab,
              onChanged: (i) => setState(() => _tab = i),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _kpiCard(
                          Icons.account_balance_wallet_outlined,
                          'Total Expenses',
                          _fmt(store.totalExpenses),
                          AppColors.surface,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _kpiCard(
                          Icons.trending_up_rounded,
                          'Total Income',
                          _fmt(store.totalIncome),
                          AppColors.surface,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _kpiCard(
                          Icons.bar_chart_rounded,
                          'Net Profit',
                          _fmt(store.netProfit),
                          AppColors.primarySoft,
                        ),
                      ),
                    ],
                  ),
                  if (_tab == 0) ...[
                    const SizedBox(height: 20),
                    const Text(
                      'Financial Overview',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 12),
                    const IncomeExpenseBarChart(
                      labels: ['Jan', 'Feb', 'Mar', 'Apr'],
                      incomeValues: [10.5, 11.2, 14.5, 12.2],
                      expenseValues: [8.0, 7.8, 11.2, 9.2],
                    ),
                    const SizedBox(height: 20),
                  ] else
                    const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _tab == 0 ? 'Recent Transactions' : 'All Transactions',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      if (_tab == 0)
                        GestureDetector(
                          onTap: () => setState(() => _tab = 1),
                          child: const Text(
                            'See All',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ...(_tab == 0 ? txs.take(3) : txs).map(_txTile),
                ],
              ),
            ),
            const SizedBox(height: 10),
            PrimaryButton(
              label: 'Add Transaction',
              icon: Icons.add_rounded,
              onPressed: () => _openAddTransaction(context),
            ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }

  Widget _kpiCard(IconData icon, String label, String amount, Color bg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10.5,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 3),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: '$amount ',
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
                const TextSpan(
                  text: 'EGP',
                  style: TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _txTile(FinanceTransaction tx) {
    final icon = tx.isIncome
        ? Icons.eco_rounded
        : (tx.category == 'Fuel'
            ? Icons.local_gas_station_outlined
            : Icons.inventory_2_outlined);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: tx.isIncome ? AppColors.primarySoft : AppColors.neutralSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 20,
              color: tx.isIncome ? AppColors.primary : AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  tx.dateLabel,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${tx.isIncome ? '+' : '-'}${_fmt(tx.amount)} EGP',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: tx.isIncome ? AppColors.primary : AppColors.danger,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded,
              size: 18, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}

/// 20. Add Expense Screen
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  String _category = 'Fuel';
  String _plot = 'Plot A - Wheat';
  final TextEditingController _amountCtrl = TextEditingController(text: '800');
  final TextEditingController _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _amountCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Add Expense')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.local_gas_station_outlined, size: 26),
                  SizedBox(width: 10),
                  Text('Expense',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const Text('Category',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _category,
              items: const ['Fuel', 'Seeds', 'Fertilizer', 'Labor', 'Equipment']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: 16),
            const Text('Amount (EGP)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(suffixText: 'EGP'),
            ),
            const SizedBox(height: 16),
            const Text('Farm / Plot',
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
              label: 'Date',
              value: 'Mar 25, 2025',
            ),
            const SizedBox(height: 16),
            const Text('Description (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _noteCtrl,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Add notes...'),
            ),
            const SizedBox(height: 26),
            PrimaryButton(
              label: 'Save Expense',
              icon: Icons.save_outlined,
              onPressed: () {
                final amount = double.tryParse(_amountCtrl.text.trim()) ?? 800;
                store.addTransaction(
                  FinanceTransaction(
                    id: 't${DateTime.now().millisecondsSinceEpoch}',
                    isIncome: false,
                    title: 'Expense - $_category',
                    category: _category,
                    plotLabel: _plot,
                    dateLabel: 'Mar 25, 2025',
                    amount: amount,
                    note: _noteCtrl.text.trim(),
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Expense saved!'),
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

/// 21. Add Income Screen
class AddIncomeScreen extends StatefulWidget {
  const AddIncomeScreen({super.key});

  @override
  State<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends State<AddIncomeScreen> {
  String _source = 'Crop Sale';
  String _crop = 'Wheat';
  String _plot = 'Plot A - Wheat';
  final TextEditingController _qtyCtrl = TextEditingController(text: '2 Ton');
  final TextEditingController _priceCtrl = TextEditingController(text: '5000');
  final TextEditingController _noteCtrl = TextEditingController();

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _priceCtrl.dispose();
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final store = AppStoreScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Add Income')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.primaryTint,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.eco_rounded, color: AppColors.primary, size: 26),
                  SizedBox(width: 10),
                  Text('Income',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Text('Income Source',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _source,
              items: const ['Crop Sale', 'Subsidy', 'Equipment Rental']
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _source = v);
              },
            ),
            const SizedBox(height: 14),
            const Text('Crop', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _crop,
              items: const ['Wheat', 'Tomato', 'Corn', 'Onion']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) setState(() => _crop = v);
              },
            ),
            const SizedBox(height: 14),
            const Text('Quantity Sold',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(controller: _qtyCtrl),
            const SizedBox(height: 14),
            const Text('Selling Price (EGP)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(suffixText: 'EGP'),
            ),
            const SizedBox(height: 14),
            const Text('Farm / Plot',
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
            const SizedBox(height: 14),
            const Text('Notes (Optional)',
                style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(
              controller: _noteCtrl,
              decoration: const InputDecoration(hintText: 'Add notes...'),
            ),
            const SizedBox(height: 22),
            PrimaryButton(
              label: 'Save Income',
              icon: Icons.save_outlined,
              onPressed: () {
                final amount = double.tryParse(_priceCtrl.text.trim()) ?? 5000;
                store.addTransaction(
                  FinanceTransaction(
                    id: 't${DateTime.now().millisecondsSinceEpoch}',
                    isIncome: true,
                    title: 'Income - $_crop Sale',
                    category: _source,
                    plotLabel: _plot,
                    dateLabel: 'Mar 25, 2025',
                    amount: amount,
                    note: _noteCtrl.text.trim(),
                  ),
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Income saved!'),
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
