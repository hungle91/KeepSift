import 'package:flutter_test/flutter_test.dart';
import 'package:spacesense/logic/what_if.dart';

void main() {
  test('sums selected sizes', () {
    expect(selectedBytes(const []), 0);
    expect(selectedBytes(const [3000000000, 2000000000]), 5000000000);
  });
}
