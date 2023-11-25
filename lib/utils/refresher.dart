import 'package:flutter/foundation.dart';

class Refresher with ChangeNotifier {
  bool _shouldRefreshAddress = false;

  bool get shouldRefreshAddress => _shouldRefreshAddress;

  void triggerAddressRefresh() {
    _shouldRefreshAddress = true;
    notifyListeners();
  }

  void resetAddressRefresh() {
    _shouldRefreshAddress = false;
    notifyListeners();
  }

  bool _shouldRefreshUser = false;

  bool get shouldRefreshUser => _shouldRefreshUser;

  void triggerUserRefresh() {
    _shouldRefreshUser = true;
    notifyListeners();
  }

  void resetUserRefresh() {
    _shouldRefreshUser = false;
    notifyListeners();
  }

  bool _shouldRefreshItem = false;

  bool get shouldRefreshItem => _shouldRefreshItem;

  void triggerItemRefresh() {
    _shouldRefreshItem = true;
    notifyListeners();
  }

  void resetItemRefresh() {
    _shouldRefreshItem = false;
    notifyListeners();
  }

}