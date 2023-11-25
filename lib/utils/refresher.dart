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

}