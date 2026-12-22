import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

/// Custom vector AgriGrow logo matching the mockups (sprout + curved field rows).
class AgriGrowLogo extends StatelessWidget {
  final double size;
  const AgriGrowLogo({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _AgriGrowLogoPainter(),
    );
  }
}

class _AgriGrowLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final darkGreen = Paint()..color = AppColors.primaryDark;
    final midGreen = Paint()..color = AppColors.primary;
    final lightGreen = Paint()..color = const Color(0xFF7CB84E);

    // Center tall leaf
    final centerLeaf = Path()
      ..moveTo(w * 0.50, h * 0.52)
      ..quadraticBezierTo(w * 0.44, h * 0.25, w * 0.72, h * 0.12)
      ..quadraticBezierTo(w * 0.78, h * 0.36, w * 0.50, h * 0.52)
      ..close();
    canvas.drawPath(centerLeaf, darkGreen);

    // Left leaf
    final leftLeaf = Path()
      ..moveTo(w * 0.48, h * 0.52)
      ..quadraticBezierTo(w * 0.24, h * 0.46, w * 0.18, h * 0.28)
      ..quadraticBezierTo(w * 0.40, h * 0.27, w * 0.48, h * 0.52)
      ..close();
    canvas.drawPath(leftLeaf, lightGreen);

    // Tiny center sprout leaf
    final smallLeaf = Path()
      ..moveTo(w * 0.49, h * 0.52)
      ..quadraticBezierTo(w * 0.43, h * 0.38, w * 0.50, h * 0.26)
      ..quadraticBezierTo(w * 0.57, h * 0.38, w * 0.49, h * 0.52)
      ..close();
    canvas.drawPath(smallLeaf, midGreen);

    // Field circle clip for curved rows
    canvas.save();
    final circleRect = Rect.fromLTWH(w * 0.12, h * 0.48, w * 0.76, h * 0.44);
    final fieldClip = Path()
      ..addArc(circleRect, 0, math.pi)
      ..lineTo(w * 0.12, h * 0.70)
      ..close();
    canvas.clipPath(fieldClip);

    // Left hillside stripes
    final leftHill1 = Path()
      ..moveTo(w * 0.10, h * 0.55)
      ..quadraticBezierTo(w * 0.35, h * 0.57, w * 0.52, h * 0.76)
      ..lineTo(w * 0.52, h * 0.96)
      ..lineTo(w * 0.10, h * 0.96)
      ..close();
    canvas.drawPath(leftHill1, lightGreen);

    // Right dark hillside
    final rightHill = Path()
      ..moveTo(w * 0.88, h * 0.53)
      ..quadraticBezierTo(w * 0.58, h * 0.56, w * 0.38, h * 0.95)
      ..lineTo(w * 0.92, h * 0.95)
      ..close();
    canvas.drawPath(rightHill, darkGreen);

    // White furrow curves
    final furrow = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.032
      ..strokeCap = StrokeCap.round;

    final f1 = Path()
      ..moveTo(w * 0.14, h * 0.64)
      ..quadraticBezierTo(w * 0.34, h * 0.66, w * 0.46, h * 0.88);
    canvas.drawPath(f1, furrow);

    final f2 = Path()
      ..moveTo(w * 0.86, h * 0.62)
      ..quadraticBezierTo(w * 0.62, h * 0.65, w * 0.48, h * 0.92);
    canvas.drawPath(f2, furrow);

    final f3 = Path()
      ..moveTo(w * 0.86, h * 0.73)
      ..quadraticBezierTo(w * 0.68, h * 0.76, w * 0.59, h * 0.95);
    canvas.drawPath(f3, furrow);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.neutralSoft,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: icon == null
            ? Text(label)
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 19),
                  const SizedBox(width: 8),
                  Text(label),
                ],
              ),
      ),
    );
  }
}

class OutlineGreenButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  const OutlineGreenButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: icon == null
            ? Text(label)
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 19),
                  const SizedBox(width: 8),
                  Text(label),
                ],
              ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const StatusBadge({
    super.key,
    required this.label,
    this.bg = AppColors.primarySoft,
    this.fg = AppColors.primary,
  });

  factory StatusBadge.fromStatus(String status) {
    switch (status.toLowerCase()) {
      case 'growing':
      case 'completed':
      case 'done':
      case 'healthy':
      case 'upcoming':
        return StatusBadge(
          label: status,
          bg: AppColors.primarySoft,
          fg: AppColors.primary,
        );
      case 'due today':
        return StatusBadge(
          label: status,
          bg: AppColors.warningSoft,
          fg: AppColors.warning,
        );
      case 'planned':
      default:
        return StatusBadge(
          label: status,
          bg: AppColors.neutralSoft,
          fg: AppColors.textSecondary,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: fg,
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class CropThumb extends StatelessWidget {
  final String? imageAsset;
  final double size;
  final double radius;
  final IconData fallbackIcon;
  final Color fallbackBg;
  final Color fallbackColor;

  const CropThumb({
    super.key,
    this.imageAsset,
    this.size = 64,
    this.radius = 12,
    this.fallbackIcon = Icons.spa_rounded,
    this.fallbackBg = AppColors.primarySoft,
    this.fallbackColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    if (imageAsset != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          imageAsset!,
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fallbackBg,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(fallbackIcon, color: fallbackColor, size: size * 0.48),
    );
  }
}

class SegmentedPillToggle extends StatelessWidget {
  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SegmentedPillToggle({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        children: List.generate(options.length, (i) {
          final active = i == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: active ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                ),
                alignment: Alignment.center,
                child: Text(
                  options[i],
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class CircularProgressRing extends StatelessWidget {
  final int percent;
  final double size;
  const CircularProgressRing({
    super.key,
    required this.percent,
    this.size = 130,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size(size, size),
            painter: _RingPainter(percent / 100.0),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.eco_rounded, color: AppColors.primary, size: 22),
              const SizedBox(height: 2),
              Text(
                '$percent%',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const Text(
                'Growth Progress',
                style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 10.0;
    final rect = Offset(stroke / 2, stroke / 2) &
        Size(size.width - stroke, size.height - stroke);

    final track = Paint()
      ..color = AppColors.divider
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, track);

    final active = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * progress.clamp(0.0, 1.0),
      false,
      active,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class IncomeExpenseBarChart extends StatelessWidget {
  final List<String> labels;
  final List<double> incomeValues;
  final List<double> expenseValues;

  const IncomeExpenseBarChart({
    super.key,
    required this.labels,
    required this.incomeValues,
    required this.expenseValues,
  });

  @override
  Widget build(BuildContext context) {
    final maxVal = [
      ...incomeValues,
      ...expenseValues,
      15.0,
    ].reduce(math.max);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _legendDot(AppColors.primary, 'Income'),
            const SizedBox(width: 18),
            _legendDot(const Color(0xFFD5DBD6), 'Expenses'),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 140,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text('15k', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  Text('10k', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  Text('5k', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                  Text('0', style: TextStyle(fontSize: 11, color: AppColors.textMuted)),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(labels.length, (i) {
                    final incH = (incomeValues[i] / maxVal) * 112;
                    final expH = (expenseValues[i] / maxVal) * 112;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Container(
                              width: 14,
                              height: incH,
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            const SizedBox(width: 4),
                            Container(
                              width: 14,
                              height: expH,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDADFD9),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          labels[i],
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _legendDot(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class ProfitLineChart extends StatelessWidget {
  final List<double> points;
  final List<String> labels;

  const ProfitLineChart({
    super.key,
    required this.points,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 110,
          width: double.infinity,
          child: CustomPaint(painter: _LineChartPainter(points)),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: labels
              .map((l) => Text(
                    l,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textSecondary,
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

class _LineChartPainter extends CustomPainter {
  final List<double> points;
  _LineChartPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final minV = points.reduce(math.min) - 10;
    final maxV = points.reduce(math.max) + 10;
    final range = (maxV - minV).clamp(1, double.infinity);

    final coords = <Offset>[];
    for (var i = 0; i < points.length; i++) {
      final x = (size.width / (points.length - 1)) * i;
      final y = size.height - ((points[i] - minV) / range) * (size.height - 16) - 8;
      coords.add(Offset(x, y));
    }

    final linePath = Path()..moveTo(coords.first.dx, coords.first.dy);
    for (var i = 1; i < coords.length; i++) {
      final prev = coords[i - 1];
      final curr = coords[i];
      final midX = (prev.dx + curr.dx) / 2;
      linePath.cubicTo(midX, prev.dy, midX, curr.dy, curr.dx, curr.dy);
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withValues(alpha: 0.22),
          AppColors.primary.withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(linePath, linePaint);

    for (final pt in coords) {
      canvas.drawCircle(pt, 4.5, Paint()..color = AppColors.primary);
      canvas.drawCircle(pt, 2.2, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
      oldDelegate.points != points;
}

class FormCardRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;
  final Widget? trailing;

  const FormCardRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppColors.primaryTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            trailing ??
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textSecondary,
                ),
          ],
        ),
      ),
    );
  }
}
