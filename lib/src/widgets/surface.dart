import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A visual effect applied to the content behind its child.
///
/// Combines backdrop blur, saturation, and tint to create
/// customizable translucent surfaces.
abstract class Surface extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    required this.blurSigma,
    required this.saturation,
    this.tint,
  }) : assert(blurSigma >= 0.0),
       assert(saturation >= 0.0);

  /// Creates a translucent Cupertino-inspired surface.
  const factory cupertino({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
  }) = CupertinoSurface;

  /// Creates a translucent Windows Acrylic-inspired surface.
  const factory acrylic({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
    double noiseOpacity,
    ImageProvider? noiseTexture,
  }) = AcrylicSurface;

  /// Creates a translucent frosted glass surface.
  const factory glass({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
  }) = GlassSurface;

  /// The widget displayed above the filtered backdrop.
  final Widget child;

  /// The color painted over the filtered backdrop.
  ///
  /// If null, the tint is resolved by the concrete implementation.
  final Color? tint;

  /// The standard deviation of the Gaussian blur.
  ///
  /// A value of 0.0 disables the blur.
  final double blurSigma;

  /// The saturation multiplier applied to the backdrop.
  ///
  /// A value of 0.0 produces grayscale, 1.0 preserves the
  /// original saturation, and higher values increase it.
  final double saturation;

  /// Resolves the default tint for the current context.
  @protected
  Color resolveTint(BuildContext context);

  /// Builds the content displayed above the filtered backdrop.
  ///
  /// Implementations may override this method to introduce
  /// additional visual layers.
  @protected
  Widget buildContent(BuildContext context) => child;

  /// Creates a color filter using luminance-based saturation.
  ui.ColorFilter get _saturationFilter {
    final inverse = 1.0 - saturation;

    final r = 0.2126 * inverse;
    final g = 0.7152 * inverse;
    final b = 0.0722 * inverse;

    return ui.ColorFilter.matrix([
      r + saturation,
      g,
      b,
      0,
      0,
      r,
      g + saturation,
      b,
      0,
      0,
      r,
      g,
      b + saturation,
      0,
      0,
      0,
      0,
      0,
      1,
      0,
    ]);
  }

  /// Creates the backdrop filter, omitting unnecessary operations.
  ui.ImageFilter get _filter {
    if (blurSigma == 0.0) {
      return _saturationFilter;
    }

    final blur = ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma);

    if (saturation == 1.0) {
      return blur;
    }

    return ui.ImageFilter.compose(outer: blur, inner: _saturationFilter);
  }

  @override
  Widget build(BuildContext context) {
    final content = ColoredBox(
      color: tint ?? resolveTint(context),
      child: buildContent(context),
    );

    if (blurSigma == 0.0 && saturation == 1.0) {
      return content;
    }

    return ClipRect(
      child: BackdropFilter(filter: _filter, child: content),
    );
  }
}

/// A translucent surface inspired by Cupertino materials.
///
/// Combines a blurred backdrop with increased saturation
/// and an adaptive translucent tint.
final class CupertinoSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 20.0,
    super.saturation = 1.8,
  });

  @override
  Color resolveTint(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return isDark ? const Color(0xB31C1C1E) : const Color(0xB3FFFFFF);
  }
}

/// A translucent surface inspired by Windows Acrylic materials.
///
/// Combines backdrop blur, saturation, an adaptive tint,
/// and an optional noise texture.
final class AcrylicSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 30.0,
    super.saturation = 1.5,
    this.noiseOpacity = 0.035,
    this.noiseTexture,
  }) : assert(noiseOpacity >= 0.0 && noiseOpacity <= 1.0);

  /// The opacity of the noise texture.
  ///
  /// A value of 0.0 disables the noise layer.
  final double noiseOpacity;

  /// The optional texture repeated across the surface.
  ///
  /// If null, no noise layer is rendered.
  final ImageProvider? noiseTexture;

  @override
  Color resolveTint(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return isDark ? const Color(0x991C1C1C) : const Color(0x99FFFFFF);
  }

  @override
  Widget buildContent(BuildContext context) {
    final texture = noiseTexture;

    if (texture == null || noiseOpacity == 0.0) {
      return child;
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: texture,
          repeat: ImageRepeat.repeat,
          opacity: noiseOpacity,
        ),
      ),
      child: child,
    );
  }
}

/// A translucent surface that simulates frosted glass.
///
/// Combines a subtle tint with backdrop blur and saturation
/// while preserving the visibility of the underlying content.
final class GlassSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 12.0,
    super.saturation = 1.2,
  });

  @override
  Color resolveTint(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return isDark ? const Color(0x261C1C1E) : const Color(0x33FFFFFF);
  }
}
