import 'package:flutter/material.dart';

/// Provides access to chart geometry information for overlays
class ChartGeometry {
  final Size chartSize;
  final Rect plotArea;
  final double xScale;
  final double yScale;
  final double yMin;
  final double yMax;

  ChartGeometry({
    required this.chartSize,
    required this.plotArea,
    required this.xScale,
    required this.yScale,
    required this.yMin,
    required this.yMax,
  });

  /// Convert a Y value to screen Y coordinate
  double yValueToScreenY(double yValue) {
    final normalizedY = (yValue - yMin) / (yMax - yMin);
    final screenY = plotArea.bottom - (normalizedY * plotArea.height);

    print('🔍 yValueToScreenY Debug:');
    print('  Input yValue: $yValue');
    print('  yMin: $yMin, yMax: $yMax');
    print('  normalizedY: $normalizedY');
    print('  plotArea.bottom: ${plotArea.bottom}');
    print('  plotArea.height: ${plotArea.height}');
    print('  Calculated screenY: $screenY');

    return screenY;
  }

  /// Convert an X value to screen X coordinate
  double xValueToScreenX(double xValue) {
    return plotArea.left + (xValue * xScale);
  }

  /// Get the position for a goal line
  double getGoalLinePosition(double goalValue) {
    return yValueToScreenY(goalValue);
  }

  /// Get bar positions for a given data point
  List<Rect> getBarPositions(List<Map<String, dynamic>> data) {
    final barWidth = xScale * 0.6; // Match the bar width from geomBar
    final positions = <Rect>[];

    for (int i = 0; i < data.length; i++) {
      final x = xValueToScreenX(i.toDouble());
      final y = yValueToScreenY(data[i]['y'] ?? 0.0);
      positions.add(Rect.fromLTWH(x, y, barWidth, plotArea.bottom - y));
    }

    return positions;
  }
}
