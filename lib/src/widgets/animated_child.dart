import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

/// Controls playback of one attached [AnimatedChild].
///
/// Commands have no effect while detached. Listeners are notified when a widget
/// attaches or detaches, rather than on every playback or animation change.
/// The owner must dispose this controller after its widget is unmounted.
final class MotionController extends ChangeNotifier {
  _AnimatedChildState? _state;

  /// Whether the controller is attached to a widget.
  bool get isAttached => _state != null;

  /// Whether the attached animation is running, or false while detached.
  bool get isAnimating => _state?._controller.isAnimating ?? false;

  /// Plays toward [AnimatedChild.end] from the current position.
  void forward() {
    _state?._controller.forward();
  }

  /// Plays toward [AnimatedChild.begin] from the current position.
  void reverse() {
    _state?._controller.reverse();
  }

  /// Repeats playback indefinitely using the widget's current duration.
  ///
  /// Alternates direction when [reverse] is true. Otherwise each iteration
  /// plays from the beginning to the end.
  void repeat({bool reverse = true}) {
    _state?._controller.repeat(reverse: reverse);
  }

  /// Stops playback without changing the current position.
  void stop() {
    _state?._controller.stop();
  }

  /// Stops playback and resets the scale to [AnimatedChild.begin].
  void reset() {
    _state?._controller.reset();
  }

  /// Attaches the controller to a widget.
  void _attach(_AnimatedChildState state) {
    assert(
      _state == null || identical(_state, state),
      'MotionController is already attached to another widget.',
    );

    _state = state;
    notifyListeners();
  }

  /// Detaches the controller from a widget.
  void _detach(_AnimatedChildState state) {
    if (identical(_state, state)) {
      _state = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _state = null;
    super.dispose();
  }
}

/// Repeatedly animates a child's scale without changing its layout size.
///
/// Playback starts automatically and alternates between [begin] and [end],
/// including when an external [controller] is supplied. Updating either scale
/// or [curve] preserves the current playback position and running/stopped state.
final class AnimatedChild extends StatefulWidget {
  /// Creates an automatically repeating scale animation.
  ///
  /// Defaults to a two-second transition from scale 1.0 to 0.7 and back,
  /// using [Curves.easeInOut] in both directions.
  const new scale({
    super.key,
    required this.child,
    this.begin = 1.0,
    this.end = 0.7,
    this.controller,
    this.curve = Curves.easeInOut,
    this.duration = const Duration(seconds: 2),
  });

  /// The widget scaled around its center.
  final Widget child;

  /// The scale at the beginning of playback. Defaults to 1.0.
  final double begin;

  /// The scale at the end of forward playback. Defaults to 0.7.
  final double end;

  /// The interpolation curve applied in both directions.
  final Curve curve;

  /// The duration of one direction of playback. Defaults to two seconds.
  ///
  /// Updating this value configures subsequent playback commands. An active
  /// repeat retains its period until restarted with [MotionController.repeat].
  final Duration duration;

  /// An optional external playback controller, attached while mounted.
  ///
  /// Must not be shared by multiple mounted widgets. Replacing it transfers
  /// control without restarting playback. The caller retains ownership and
  /// must dispose it after detachment; this widget owns its animation resources.
  final MotionController? controller;

  @override
  State<StatefulWidget> createState() {
    return _AnimatedChildState();
  }
}

final class _AnimatedChildState extends State<AnimatedChild>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final CurvedAnimation _curvedAnimation;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);

    _curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    _animation = Tween<double>(
      begin: widget.begin,
      end: widget.end,
    ).animate(_curvedAnimation);

    widget.controller?._attach(this);
  }

  @override
  void didUpdateWidget(covariant AnimatedChild oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?._detach(this);
      widget.controller?._attach(this);
    }

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }

    if (oldWidget.begin != widget.begin ||
        oldWidget.end != widget.end ||
        oldWidget.curve != widget.curve) {
      _curvedAnimation.curve = widget.curve;
      _animation = Tween<double>(
        begin: widget.begin,
        end: widget.end,
      ).animate(_curvedAnimation);
    }
  }

  @override
  void dispose() {
    widget.controller?._detach(this);
    _curvedAnimation.dispose();
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext _) {
    return ScaleTransition(scale: _animation, child: widget.child);
  }
}
