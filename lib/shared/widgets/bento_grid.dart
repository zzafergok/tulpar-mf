import 'package:flutter/material.dart';

class BentoGrid extends StatelessWidget {
  const BentoGrid({
    required this.children,
    super.key,
    this.spacing = 16.0,
  });

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(spacing),
      child: Column(
        children: children
            .asMap()
            .entries
            .map((entry) {
              final isLast = entry.key == children.length - 1;
              return Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : spacing),
                child: entry.value,
              );
            })
            .toList(),
      ),
    );
  }

  /// Row with 2/3 and 1/3 split
  static Widget rowTwoThirdsOneThird({
    required Widget left,
    required Widget right,
    double spacing = 16.0,
    double height = 200,
  }) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(flex: 2, child: left),
          SizedBox(width: spacing),
          Expanded(child: right),
        ],
      ),
    );
  }

  /// Row with 1/3 and 2/3 split
  static Widget rowOneThirdTwoThirds({
    required Widget left,
    required Widget right,
    double spacing = 16.0,
    double height = 200,
  }) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(child: left),
          SizedBox(width: spacing),
          Expanded(flex: 2, child: right),
        ],
      ),
    );
  }

  /// Row with 1/2 and 1/2 split
  static Widget rowHalfHalf({
    required Widget left,
    required Widget right,
    double spacing = 16.0,
    double height = 160,
  }) {
    return SizedBox(
      height: height,
      child: Row(
        children: [
          Expanded(child: left),
          SizedBox(width: spacing),
          Expanded(child: right),
        ],
      ),
    );
  }
}
