import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// A customizable translucent surface that applies visual
/// effects to the content behind it.
abstract class Surface extends StatelessWidget {
  const new({
    super.key,
    required this.child,
    required this.blurSigma,
    required this.saturation,
    this.tint,
  }) : assert(blurSigma >= 0.0),
       assert(saturation >= 0.0);

  /// Creates a Cupertino-inspired translucent material.
  const factory cupertino({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
  }) = CupertinoSurface;

  /// Creates a Windows Acrylic-inspired material.
  const factory acrylic({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
    double noiseOpacity,
  }) = AcrylicSurface;

  /// Creates a translucent frosted glass material.
  const factory glass({
    Key? key,
    required Widget child,
    Color? tint,
    double blurSigma,
    double saturation,
  }) = GlassSurface;

  /// The widget displayed above the surface.
  final Widget child;

  /// Overrides the default surface tint.
  final Color? tint;

  /// The standard deviation of the Gaussian blur.
  final double blurSigma;

  /// The saturation multiplier applied to the backdrop.
  final double saturation;

  /// The opacity applied to the default surface tint.
  @protected
  double get tintOpacity;

  /// Resolves the surface tint from the current color scheme.
  @protected
  Color resolveTint(BuildContext context) {
    return Theme.of(context).colorScheme.surface.withValues(alpha: tintOpacity);
  }

  /// Resolves the brightness offset applied to the backdrop.
  @protected
  double resolveBrightness(BuildContext context) => 0.0;

  /// Resolves an optional decorative gradient.
  @protected
  Gradient? resolveGradient(BuildContext context) => null;

  /// Resolves an optional surface texture.
  @protected
  DecorationImage? resolveTexture(BuildContext context) => null;

  /// Resolves whether the current theme is dark.
  @protected
  bool isDark(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Creates a color filter combining saturation and brightness.
  ui.ColorFilter _colorFilter(double brightness) {
    final inverse = 1.0 - saturation;

    final r = 0.2126 * inverse;
    final g = 0.7152 * inverse;
    final b = 0.0722 * inverse;

    final offset = brightness * 255.0;

    return ui.ColorFilter.matrix([
      r + saturation,
      g,
      b,
      0,
      offset,
      r,
      g + saturation,
      b,
      0,
      offset,
      r,
      g,
      b + saturation,
      0,
      offset,
      0,
      0,
      0,
      1,
      0,
    ]);
  }

  /// Creates the image filter, omitting unnecessary operations.
  ui.ImageFilter? _resolveFilter(BuildContext context) {
    final brightness = resolveBrightness(context);

    final hasBlur = blurSigma > 0.0;
    final hasColorFilter = saturation != 1.0 || brightness != 0.0;

    if (!hasBlur && !hasColorFilter) {
      return null;
    }

    if (!hasBlur) {
      return _colorFilter(brightness);
    }

    final blur = ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma);

    if (!hasColorFilter) {
      return blur;
    }

    return ui.ImageFilter.compose(outer: _colorFilter(brightness), inner: blur);
  }

  @override
  Widget build(BuildContext context) {
    final filter = _resolveFilter(context);

    final content = DecoratedBox(
      decoration: BoxDecoration(
        color: tint ?? resolveTint(context),
        gradient: resolveGradient(context),
        image: resolveTexture(context),
      ),
      child: child,
    );

    return ClipRect(
      child: filter == null
          ? content
          : BackdropFilter(filter: filter, child: content),
    );
  }
}

/// A translucent material inspired by Apple's standard
/// Cupertino materials.
///
/// Combines backdrop blur, increased saturation, adaptive
/// brightness, and a subtle gradient.
final class CupertinoSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 24.0,
    super.saturation = 1.8,
  });

  @override
  double get tintOpacity => 0.40;

  // @override
  // Color resolveTint(BuildContext context) {
  //   return isDark(context) ? const Color(0x661C1C1E) : const Color(0x66F2F2F7);
  // }

  @override
  double resolveBrightness(BuildContext context) {
    return isDark(context) ? -0.035 : 0.05;
  }

  @override
  Gradient resolveGradient(BuildContext context) {
    final dark = isDark(context);

    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: dark
          ? const [Color(0x12FFFFFF), Color(0x00000000), Color(0x10000000)]
          : const [Color(0x40FFFFFF), Color(0x00FFFFFF), Color(0x08000000)],
      stops: const [0.0, 0.5, 1.0],
    );
  }
}

/// A translucent material inspired by Windows Acrylic.
///
/// Combines diffuse backdrop blur, adaptive tint,
/// and a bundled noise texture.
final class AcrylicSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 30.0,
    super.saturation = 1.4,
    this.noiseOpacity = 0.015,
  }) : assert(noiseOpacity >= 0.0 && noiseOpacity <= 1.0);

  /// The bundled noise texture used by the acrylic material.
  static const _noiseTexture = AssetImage(
    'assets/images/noise.png',
    package: 'msbx',
  );

  /// The opacity of the surface noise.
  ///
  /// A value of 0.0 disables the noise layer.
  final double noiseOpacity;

  @override
  double get tintOpacity => 0.50;

  // @override
  // Color resolveTint(BuildContext context) {
  //   return isDark(context) ? const Color(0x801C1C1C) : const Color(0x80F3F3F3);
  // }

  @override
  DecorationImage? resolveTexture(BuildContext context) {
    if (noiseOpacity == 0.0) {
      return null;
    }

    return DecorationImage(
      image: _noiseTexture,
      repeat: ImageRepeat.repeat,
      opacity: noiseOpacity,
      filterQuality: FilterQuality.none,
    );
  }
}

/// A translucent material inspired by frosted glass.
///
/// Preserves backdrop visibility while introducing
/// subtle diffusion and directional reflections.
final class GlassSurface extends Surface {
  const new({
    super.key,
    required super.child,
    super.tint,
    super.blurSigma = 12.0,
    super.saturation = 1.2,
  });

  @override
  double get tintOpacity => 0.12;

  // @override
  // Color resolveTint(BuildContext context) {
  //   return isDark(context) ? const Color(0x181C1C1E) : const Color(0x20FFFFFF);
  // }

  @override
  Gradient resolveGradient(BuildContext context) {
    final dark = isDark(context);

    return LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: dark
          ? const [Color(0x26FFFFFF), Color(0x05FFFFFF), Color(0x12000000)]
          : const [Color(0x50FFFFFF), Color(0x05FFFFFF), Color(0x15FFFFFF)],
      stops: const [0.0, 0.45, 1.0],
    );
  }
}
