import 'package:material_ui/material_ui.dart';

/// The device screen in the units the renderer needs: [physicalSize] is the
/// full screen in physical pixels (what a wallpaper must match), and
/// [pixelRatio] scales text so it looks the same on every density.
class ScreenMetrics {
  const new(this.physicalSize, this.pixelRatio);

  /// Reads the current view's metrics from a [BuildContext].
  factory of(BuildContext context) {
    final view = View.of(context);
    return ScreenMetrics(view.physicalSize, view.devicePixelRatio);
  }

  final Size physicalSize;
  final double pixelRatio;
}
