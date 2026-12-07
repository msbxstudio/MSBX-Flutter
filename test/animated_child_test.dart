import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:msbx/widgets.dart';

Widget _animation({
  double begin = 0.2,
  double end = 1.0,
  Curve curve = Curves.linear,
  Duration duration = const Duration(seconds: 1),
  MotionController? controller,
}) {
  return AnimatedChild.scale(
    key: const ValueKey('animation'),
    begin: begin,
    end: end,
    curve: curve,
    duration: duration,
    controller: controller,
    child: const SizedBox.square(dimension: 32),
  );
}

double _renderedScale(WidgetTester tester) {
  return tester.widget<Transform>(find.byType(Transform)).transform.entry(0, 0);
}

void main() {
  for (final update in [
    (
      name: 'begin',
      begin: 0.4,
      end: 1.0,
      curve: Curves.linear,
      scale: 0.55,
      nextScale: 0.7,
    ),
    (
      name: 'end',
      begin: 0.2,
      end: 0.6,
      curve: Curves.linear,
      scale: 0.3,
      nextScale: 0.4,
    ),
    (
      name: 'curve',
      begin: 0.2,
      end: 1.0,
      curve: Curves.decelerate,
      scale: 0.55,
      nextScale: 0.8,
    ),
  ]) {
    testWidgets('updates ${update.name} without restarting playback', (
      tester,
    ) async {
      await tester.pumpWidget(_animation());
      await tester.pump(const Duration(milliseconds: 250));
      expect(_renderedScale(tester), closeTo(0.4, 0.000001));

      await tester.pumpWidget(
        _animation(begin: update.begin, end: update.end, curve: update.curve),
      );

      expect(tester.takeException(), isNull);
      expect(_renderedScale(tester), closeTo(update.scale, 0.000001));

      await tester.pump(const Duration(milliseconds: 250));
      expect(_renderedScale(tester), closeTo(update.nextScale, 0.000001));
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets(
    'preserves stopped playback and transfers the motion controller',
    (
      tester,
    ) async {
      final first = MotionController();
      final second = MotionController();
      addTearDown(first.dispose);
      addTearDown(second.dispose);

      await tester.pumpWidget(_animation(controller: first));
      await tester.pump(const Duration(milliseconds: 250));
      first.stop();

      await tester.pumpWidget(
        _animation(
          begin: 0.4,
          end: 0.8,
          curve: Curves.decelerate,
          duration: const Duration(seconds: 2),
          controller: second,
        ),
      );

      expect(tester.takeException(), isNull);
      expect(first.isAttached, isFalse);
      expect(second.isAttached, isTrue);
      expect(second.isAnimating, isFalse);
      expect(_renderedScale(tester), closeTo(0.575, 0.000001));

      second.reset();
      await tester.pump();
      expect(_renderedScale(tester), closeTo(0.4, 0.000001));

      second.forward();
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(_renderedScale(tester), closeTo(0.7, 0.000001));

      await tester.pumpWidget(const SizedBox());
      expect(second.isAttached, isFalse);
      expect(second.isAnimating, isFalse);
      second.forward();
      expect(tester.takeException(), isNull);
    },
  );
}
