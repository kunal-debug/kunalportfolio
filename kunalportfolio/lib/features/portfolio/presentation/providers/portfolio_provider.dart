import 'package:flutter/material.dart';

import '../../data/portfolio_data.dart';
import '../../domain/models/portfolio_models.dart';

class PortfolioProvider extends ChangeNotifier {
  PortfolioData get data => PortfolioContent.kunal;

  PortfolioSection _activeSection = PortfolioSection.hero;
  PortfolioSection get activeSection => _activeSection;

  void setActiveSection(PortfolioSection section) {
    if (section == _activeSection) return;
    _activeSection = section;
    notifyListeners();
  }
}
