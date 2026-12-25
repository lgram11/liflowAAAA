import 'package:flutter_test/flutter_test.dart' hide completion;
import 'package:liflow/core/progress.dart';

void main() {
  test('completion', () {
    expect(completion([]), 0);
    expect(completion([true, false]), 0.5);
    expect(completion([true, true]), 1);
  });
}
