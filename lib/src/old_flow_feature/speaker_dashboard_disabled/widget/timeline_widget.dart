import 'package:components/common_widget/app_container.dart';
import 'package:components/common_widget/app_text.dart';
import 'package:components/constant/app_sizes.dart';
import 'package:eventum_app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

class Stage {
  final String date, title, description;
  const Stage({required this.date, required this.title, required this.description});
}

class SpeakerTimeline extends StatelessWidget {
  const SpeakerTimeline({super.key, required this.stages});

  final List<Stage> stages ;

  /// Zero-based index of the “current” (latest completed) stage.
  final int currentStage = 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF9FAFB),
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(stages.length, (i) {
            final stage = stages[i];
            return ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600,maxHeight: 135),
              child: TimelineTile(
                axis: TimelineAxis.horizontal,
                alignment: TimelineAlign.start,
                isFirst: false,
                isLast: false,
                beforeLineStyle: LineStyle(
                  color: i <= currentStage
                      ? const Color(0xFF1964FF)  // completed or current
                      : const Color(0xFFAFECEE3D).withValues(alpha: 0.24), // upcoming
                  thickness: 2,
                ),
                afterLineStyle: LineStyle(
                  color: i < currentStage
                      ? const Color(0xFF1964FF)  // completed
                      : const Color(0xFFAFECEE3D).withValues(alpha: 0.24), // current or upcoming
                  thickness: 2,
                ),
                indicatorStyle: IndicatorStyle(
                  width: 120,
                  height: 36,
                  drawGap: false, // draw line *behind* indicator
                  indicator: Center(
                    child: _DateChip(
                      date: stage.date,
                      isActive: i <= currentStage,
                    ),
                  ),
                ),
                endChild: SizedBox(
                  width: 180,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        stage.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        stage.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  final String date;
  final bool isActive;
  const _DateChip({required this.date, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final bg = isActive ? Colors.blue.shade600 : const Color(0xFFEAF3FF);
    final fg = isActive ? Colors.white : Colors.blue.shade700;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(date, style: TextStyle(color: fg, fontWeight: FontWeight.w600)),
          const SizedBox(width: 4),
          Icon(Icons.check, size: 16, color: fg),
        ],
      ),
    );
  }
}