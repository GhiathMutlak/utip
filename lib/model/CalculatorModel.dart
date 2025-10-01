import 'package:flutter/cupertino.dart';

class CalculatorModel with ChangeNotifier {
  double _billAmount = 0.0;
  int _personCount = 1;
  double _tipPercentage = 0.0;

  double get billAmount => _billAmount;
  int get personCount => _personCount;
  double get tipPercentage => _tipPercentage;

  void setBillAmount(double amount) {
    _billAmount = amount;
    notifyListeners();
  }

  void incrementPerson() {
    _personCount++;
    notifyListeners();
  }

  void decrementPerson() {
    if (_personCount > 1) {
      _personCount--;
      notifyListeners();
    }
  }

  void setTipPercentage(double percentage) {
    _tipPercentage = percentage;
    notifyListeners();
  }

  double calculateTotalPerPerson() {
    double totalTip = _billAmount * _tipPercentage;
    double totalBill = _billAmount + totalTip;
    return (totalBill / _personCount);
  }

  double calculateTotalTip() {
    return _billAmount * _tipPercentage;
  }
}