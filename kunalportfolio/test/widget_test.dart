import 'package:flutter_test/flutter_test.dart';
import 'package:kunalportfolio/features/portfolio/data/portfolio_data.dart';

void main() {
  test('Portfolio content has required sections data', () {
    final data = PortfolioContent.kunal;
    expect(data.hero.name, isNotEmpty);
    expect(data.skills, isNotEmpty);
    expect(data.projects.length, 4);
    expect(data.experience.length, 4);
  });
}
