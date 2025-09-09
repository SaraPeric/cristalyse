import 'package:flutter/material.dart';
import 'package:cristalyse/cristalyse.dart';

/// Example usage of chart geometry for overlays
class ChartWithGoalLine extends StatefulWidget {
  const ChartWithGoalLine({Key? key}) : super(key: key);

  @override
  State<ChartWithGoalLine> createState() => _ChartWithGoalLineState();
}

class _ChartWithGoalLineState extends State<ChartWithGoalLine> {
  ChartGeometry? _geometry;
  final List<Map<String, dynamic>> data = [
    {'day': 'Mon', 'activity': 120},
    {'day': 'Tue', 'activity': 150},
    {'day': 'Wed', 'activity': 90},
    {'day': 'Thu', 'activity': 180},
    {'day': 'Fri', 'activity': 200},
    {'day': 'Sat', 'activity': 160},
    {'day': 'Sun', 'activity': 140},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Chart with Goal Line')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Activity Chart with Goal Line Overlay',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Stack(
                children: [
                  // Main chart
                  CristalyseChart()
                      .data(data)
                      .mapping(x: 'day', y: 'activity')
                      .geomBar(width: 0.6, alpha: 0.8)
                      .scaleXOrdinal()
                      .scaleYContinuous(min: 0, max: 250)
                      .theme(ChartTheme.defaultTheme())
                      .geometryCallback((geometry) {
                    // Store geometry for overlays
                    setState(() {
                      _geometry = geometry;
                    });
                  }).build(),

                  // Goal line overlay
                  if (_geometry != null)
                    GoalLineOverlay(
                      goalValue: 180, // Goal: 3 hours = 180 minutes
                      color: Colors.red,
                      label: 'Goal: 3hr',
                      geometry: _geometry,
                    ),

                  // Bar annotations
                  if (_geometry != null)
                    ...data.asMap().entries.map((entry) {
                      final index = entry.key;
                      final point = entry.value;
                      final activity = point['activity'] as int;

                      if (activity > 180) {
                        return BarAnnotationOverlay(
                          barIndex: index,
                          annotation: '${(activity / 60).toStringAsFixed(1)}hr',
                          geometry: _geometry,
                          data: data,
                        );
                      }
                      return const SizedBox.shrink();
                    }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Alternative: Using the overlay widget approach
class ChartWithOverlayWidget extends StatelessWidget {
  const ChartWithOverlayWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final data = [
      {'day': 'Mon', 'activity': 120},
      {'day': 'Tue', 'activity': 150},
      {'day': 'Wed', 'activity': 90},
      {'day': 'Thu', 'activity': 180},
      {'day': 'Fri', 'activity': 200},
      {'day': 'Sat', 'activity': 160},
      {'day': 'Sun', 'activity': 140},
    ];

    return CristalyseOverlay(
      chart: CristalyseChart()
          .data(data)
          .mapping(x: 'day', y: 'activity')
          .geomBar(width: 0.6, alpha: 0.8)
          .scaleXOrdinal()
          .scaleYContinuous(min: 0, max: 250)
          .theme(ChartTheme.defaultTheme())
          .build(),
      overlays: [
        // Goal line at 3 hours (180 minutes)
        Positioned(
          left: 42, // Chart padding
          right: 42, // Chart padding
          top: 16 + (250 - 180) / 250 * (400 - 32), // Calculated position
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              color: Colors.red,
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.3),
                  blurRadius: 2,
                ),
              ],
            ),
          ),
        ),
        // Goal label
        const Positioned(
          right: 16,
          top: 8,
          child: Text(
            'Goal: 3hr',
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
