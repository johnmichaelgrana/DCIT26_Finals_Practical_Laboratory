import 'package:flutter_test/flutter_test.dart';

import 'package:campus_companion_finals/data/campus_resources.dart';
import 'package:campus_companion_finals/models/campus_resource.dart';

void main() {
  test('CampusResource contains all four required fields', () {
    const resource = CampusResource(
      id: 'SAMPLE',
      title: 'Sample facility',
      description: 'Sample description',
      rating: 4.5,
    );
    expect(resource.id, 'SAMPLE');
    expect(resource.title, 'Sample facility');
    expect(resource.description, 'Sample description');
    expect(resource.rating, 4.5);
  });

  test('Resource collection contains three approved unique IDs and titles', () {
    expect(campusResources.length, 3);
    expect(campusResources.map((r) => r.id), ['RES-001', 'RES-002', 'RES-003']);
    expect(campusResources.map((r) => r.id).toSet().length, 3);
    expect(campusResources.map((r) => r.title), [
      'University Library',
      'Computer Laboratory',
      'Student Services',
    ]);
  });

  test('Resource descriptions and ratings are valid and distinct', () {
    expect(campusResources.map((r) => r.rating), [4.8, 4.6, 4.7]);
    expect(campusResources.map((r) => r.description).toSet().length, 3);
    for (final resource in campusResources) {
      expect(resource.id.trim(), isNotEmpty);
      expect(resource.title.trim(), isNotEmpty);
      expect(resource.description.trim(), isNotEmpty);
      expect(resource.rating, inInclusiveRange(0.0, 5.0));
    }
  });
}
