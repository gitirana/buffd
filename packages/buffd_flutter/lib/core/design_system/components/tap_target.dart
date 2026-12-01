import 'dart:math' as math;

import 'package:buffd_flutter/core/design_system/tokens/app_sizes.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

class TapTarget extends SingleChildRenderObjectWidget {
  const TapTarget({required Widget super.child, super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderTapTarget();
}

class _RenderTapTarget extends RenderShiftedBox {
  _RenderTapTarget() : super(null);

  static const double _minimum = AppSizes.minTouchTarget;

  @override
  void performLayout() {
    final child = this.child!
      ..layout(
        BoxConstraints(
          minWidth: constraints.minWidth,
          maxWidth: constraints.maxWidth,
          maxHeight: constraints.maxHeight,
        ),
        parentUsesSize: true,
      );
    size = constraints.constrain(
      Size(
        math.max(child.size.width, _minimum),
        math.max(child.size.height, _minimum),
      ),
    );
    (child.parentData! as BoxParentData).offset = Alignment.center.alongOffset(
      (size - child.size) as Offset,
    );
  }

  @override
  double computeMinIntrinsicWidth(double height) =>
      math.max(super.computeMinIntrinsicWidth(height), _minimum);

  @override
  double computeMaxIntrinsicWidth(double height) =>
      math.max(super.computeMaxIntrinsicWidth(height), _minimum);

  @override
  double computeMinIntrinsicHeight(double width) =>
      math.max(super.computeMinIntrinsicHeight(width), _minimum);

  @override
  double computeMaxIntrinsicHeight(double width) =>
      math.max(super.computeMaxIntrinsicHeight(width), _minimum);

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final childSize = child!.getDryLayout(
      BoxConstraints(
        minWidth: constraints.minWidth,
        maxWidth: constraints.maxWidth,
        maxHeight: constraints.maxHeight,
      ),
    );
    return constraints.constrain(
      Size(
        math.max(childSize.width, _minimum),
        math.max(childSize.height, _minimum),
      ),
    );
  }
}
