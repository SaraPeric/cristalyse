// Add to animated_chart_widget.dart
class AnimatedCristalyseChartWidget extends StatefulWidget {
  // ... existing parameters ...
  final Function(ChartGeometry)? onGeometryCalculated;

  const AnimatedCristalyseChartWidget({
    Key? key,
    required this.data,
    this.xColumn,
    this.yColumn,
    this.y2Column,
    this.colorColumn,
    this.sizeColumn,
    this.pieValueColumn,
    this.pieCategoryColumn,
    this.heatMapXColumn,
    this.heatMapYColumn,
    this.heatMapValueColumn,
    required this.geometries,
    this.xScale,
    this.yScale,
    this.y2Scale,
    this.colorScale,
    this.sizeScale,
    required this.theme,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
    this.coordFlipped = false,
    this.interaction = ChartInteraction.none,
    this.onGeometryCalculated, // NEW
  }) : super(key: key);

  @override
  State<AnimatedCristalyseChartWidget> createState() =>
      _AnimatedCristalyseChartWidgetState();
}

class _AnimatedCristalyseChartWidgetState
    extends State<AnimatedCristalyseChartWidget> with TickerProviderStateMixin {
  // ... existing code ...

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: widget.theme.backgroundColor,
        border: Border.all(color: widget.theme.borderColor),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedBuilder(
            animation: _animationController,
            builder: (context, child) {
              // Calculate geometry and notify callback
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (widget.onGeometryCalculated != null) {
                  final geometry = _calculateGeometry(constraints.biggest);
                  widget.onGeometryCalculated!(geometry);
                }
              });

              return CustomPaint(
                painter: AnimatedChartPainter(
                    // ... existing parameters ...
                    ),
                child: Container(),
              );
            },
          );
        },
      ),
    );
  }

  ChartGeometry _calculateGeometry(Size size) {
    // Calculate plot area (same logic as in painter)
    final hasSecondaryY = _hasSecondaryYAxis();
    final rightPadding = hasSecondaryY ? 80.0 : widget.theme.padding.right;

    final plotArea = Rect.fromLTWH(
      widget.theme.padding.left,
      widget.theme.padding.top,
      size.width - widget.theme.padding.left - rightPadding,
      size.height - widget.theme.padding.vertical,
    );

    // Setup scales (same logic as in painter)
    final xScale = _setupXScale(plotArea.width);
    final yScale = _setupYScale(plotArea.height);

    return ChartGeometry(
      plotArea: plotArea,
      xScale: xScale,
      yScale: yScale,
      theme: widget.theme,
      chartSize: size,
    );
  }

  // Helper methods (same as in painter)
  bool _hasSecondaryYAxis() {
    return widget.y2Column != null &&
        widget.geometries.any((g) => g.yAxis == YAxis.secondary);
  }

  Scale _setupXScale(double width) {
    // Implementation same as in painter
    // ...
  }

  Scale _setupYScale(double height) {
    // Implementation same as in painter
    // ...
  }
}
