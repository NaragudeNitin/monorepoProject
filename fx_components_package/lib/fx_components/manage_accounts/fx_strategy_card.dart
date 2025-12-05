import 'package:flutter/material.dart';

/// Simple point used by painter
class ChartSpot {
  final double x;
  final double y;
  const ChartSpot(this.x, this.y);
}

/// Simple custom painter that draws a line chart and a subtle area fill.
/// It's intentionally simple (no external dependency) and robust for demo/UI work.
class LineChartPainter extends CustomPainter {
  final List<ChartSpot> spots;
  final Color lineColor;
  final double strokeWidth;
  final bool drawFill;
  final double minY;
  final double maxY;

  LineChartPainter({
    required this.spots,
    required this.lineColor,
    this.strokeWidth = 2.4,
    this.drawFill = true,
    this.minY = 0.0,
    this.maxY = 1.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (spots.length < 2) return;

    final width = size.width;
    final height = size.height;
    final rangeY = (maxY - minY).abs();

    // Add padding so the stroke caps and area fill don't clip at edges
    final padding = strokeWidth * 2;

    // Calculate scale factors
    final dx = spots.length > 1
        ? (width - 2 * padding) / (spots.length - 1)
        : 0;
    final dy = rangeY > 0 ? (height - 2 * padding) / rangeY : 1.0;

    // Map to points with padding
    final points = <Offset>[];
    for (var i = 0; i < spots.length; i++) {
      final x = padding + i * dx;
      // Invert Y and scale to fit within the padded area
      final y = height - padding - ((spots[i].y - minY) * dy);
      points.add(
        Offset(
          x.clamp(padding, width - padding),
          y.clamp(padding, height - padding),
        ),
      );
    }

    // Build a smooth-ish path by interpolating midpoints
    // Rationale: visually softer than straight lines and cheap to compute
    final path = Path();
    path.moveTo(points[0].dx, points[0].dy);
    for (var i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final curr = points[i];
      final mid = Offset((prev.dx + curr.dx) / 2, (prev.dy + curr.dy) / 2);
      path.quadraticBezierTo(prev.dx, prev.dy, mid.dx, mid.dy);
    }
    // finalize last segment
    final last = points.last;
    path.lineTo(last.dx, last.dy);

    // Subtle shadow to lift the line from the fill/background
    canvas.drawShadow(path, lineColor.withOpacity(0.15), 6.0, false);

    // Area fill under the curve for quick trend readability; uses a vertical
    // gradient so the fill fades towards the baseline
    if (drawFill) {
      final fillPath = Path.from(path);
      // line down to bottom-right, bottom-left and close
      fillPath.lineTo(width, height);
      fillPath.lineTo(0, height);
      fillPath.close();
      final fillPaint = Paint()
        ..style = PaintingStyle.fill
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [lineColor.withOpacity(0.12), lineColor.withOpacity(0.02)],
        ).createShader(Rect.fromLTWH(0, 0, width, height));
      canvas.drawPath(fillPath, fillPaint);
    }

    // Foreground line over the fill; rounded caps look cleaner at small sizes
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant LineChartPainter oldDelegate) {
    // Repaint only on data length or color change; keeps it cheap for UI
    return oldDelegate.spots.length != spots.length ||
        oldDelegate.lineColor != lineColor;
  }
}

/// Small tag chip used on the card
class TagChip extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color bg;
  final Color fg;

  const TagChip({
    super.key,
    required this.icon,
    required this.text,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 6),
          Text(
            text,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Metric item (label above, value below)
class MetricItem extends StatelessWidget {
  final String label;
  final String value;
  const MetricItem({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

/// Small wrapper widget that transforms a List<double> into ChartSpots and paints.
class StrategyGraph extends StatelessWidget {
  final List<double> values;
  final double height;
  final bool
  forcePositiveColor; // optional override; if true always positive color
  final Color? positiveColor;
  final Color? negativeColor;

  const StrategyGraph({
    super.key,
    required this.values,
    this.height = 90,
    this.forcePositiveColor = false,
    this.positiveColor,
    this.negativeColor,
  });

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) {
      return Center(
        child: Text("No data", style: TextStyle(color: Colors.grey.shade600)),
      );
    }
    if (values.length == 1) {
      return Center(
        child: Text(
          "Insufficient data",
          style: TextStyle(color: Colors.grey.shade600),
        ),
      );
    }

    final isPositive = forcePositiveColor
        ? true
        : (values.last >= values.first);
    final color = isPositive
        ? (positiveColor ?? Colors.green.shade600)
        : (negativeColor ?? Colors.red.shade600);

    // Find min and max values for proper scaling
    final minY = values.reduce((a, b) => a < b ? a : b);
    final maxY = values.reduce((a, b) => a > b ? a : b);
    final rangeY = maxY - minY;

    // Normalize values to 0-1 range for consistent rendering
    final normalizedValues = values
        .map((v) => rangeY > 0 ? (v - minY) / rangeY : 0.5)
        .toList();

    final spots = List<ChartSpot>.generate(
      normalizedValues.length,
      (i) => ChartSpot(i.toDouble(), normalizedValues[i]),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        return SizedBox(
          width: constraints.maxWidth,
          height: height,
          child: CustomPaint(
            size: Size(constraints.maxWidth, height),
            painter: LineChartPainter(
              spots: spots,
              lineColor: color,
              minY: 0,
              maxY: 1,
            ),
          ),
        );
      },
    );
  }
}

/// Reusable Strategy card composed of small widgets above.
/// Provide all data from your backend when available.
class StrategyCard extends StatelessWidget {
  final String title;
  final String followers;
  final String visibility;
  final String risk;
  final double roi;
  final double aum;
  final double winRate;
  final List<double> graphValues;
  final String userName;
  final String? userImageUrl;
  final VoidCallback? onMore;
  final VoidCallback? onTap;

  const StrategyCard({
    super.key,
    required this.title,
    required this.followers,
    required this.visibility,
    required this.risk,
    required this.roi,
    required this.aum,
    required this.winRate,
    required this.graphValues,
    required this.userName,
    this.userImageUrl,
    this.onMore,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.dividerColor.withOpacity(0.5)),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min, // Prevents forcing max height
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: const Icon(
                      Icons.more_vert,
                      size: 20,
                      color: Colors.grey,
                    ),
                    onPressed: onMore,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Tags row
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  TagChip(
                    icon: Icons.people_outline,
                    text: followers,
                    bg: Colors.blue.shade50,
                    fg: Colors.blue.shade700,
                  ),
                  TagChip(
                    icon: Icons.lock_outline,
                    text: visibility,
                    bg: Colors.purple.shade50,
                    fg: Colors.purple.shade700,
                  ),
                  TagChip(
                    icon: Icons.warning_amber_rounded,
                    text: risk,
                    bg: Colors.orange.shade50,
                    fg: Colors.orange.shade800,
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Metrics + Graph Container (fixed intrinsic height to avoid
              // Expanded inside unbounded scrollable columns)
              SizedBox(
                height: 180,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Metrics row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MetricItem(
                            label: "ROI %",
                            value: roi.toStringAsFixed(1),
                          ),
                          Container(
                            width: 1,
                            height: 36,
                            color: Colors.grey.shade200,
                          ),
                          MetricItem(
                            label: "AUM",
                            value: "\$${aum.toStringAsFixed(0)}",
                          ),
                          Container(
                            width: 1,
                            height: 36,
                            color: Colors.grey.shade200,
                          ),
                          MetricItem(
                            label: "Win %",
                            value: winRate.toStringAsFixed(0),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Graph section
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              return StrategyGraph(
                                values: graphValues,
                                height: constraints.maxHeight,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // User row
              Row(
                children: [
                  if (userImageUrl != null)
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(userImageUrl!),
                      onBackgroundImageError: (_, __) {},
                    )
                  else
                    CircleAvatar(
                      radius: 16,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  const SizedBox(width: 10),
                  Text(
                    userName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
