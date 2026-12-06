import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'theme.dart';

class RulerSegment {
  const RulerSegment(this.bytes, this.color);

  final int bytes;
  final Color color;
}

/// C01. A bar only illustrates; [label] reads every figure out.
class StorageRuler extends StatelessWidget {
  const StorageRuler({super.key, required this.segments, required this.label});

  static const _height = 16.0;
  static const _gap = 2.0;
  static const _minSegment = 4.0;

  final List<RulerSegment> segments;
  final String label;

  @override
  Widget build(BuildContext context) {
    final shown = [
      for (final s in segments)
        if (s.bytes > 0) s,
    ];
    return Semantics(
      container: true,
      label: label,
      image: true,
      excludeSemantics: true,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.full),
        child: SizedBox(
          height: _height,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final widths = _widths(shown, constraints.maxWidth);
              return Row(
                spacing: _gap,
                children: [
                  for (var i = 0; i < shown.length; i++)
                    SizedBox(
                      width: widths[i],
                      height: _height,
                      child: ColoredBox(color: shown[i].color),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  /// Proportional widths; a segment under 4dp is lifted to 4dp and the others
  /// give up the difference.
  static List<double> _widths(List<RulerSegment> shown, double maxWidth) {
    final room = max(0.0, maxWidth - _gap * (shown.length - 1));
    final total = shown.fold(0, (sum, s) => sum + s.bytes);
    bool small(RulerSegment s) => s.bytes / total * room < _minSegment;
    final smallCount = shown.where(small).length;
    final largeTotal = shown
        .where((s) => !small(s))
        .fold(0, (sum, s) => sum + s.bytes);
    final largeRoom = room - smallCount * _minSegment;
    return [
      for (final s in shown)
        small(s) ? _minSegment : s.bytes / largeTotal * largeRoom,
    ];
  }
}
