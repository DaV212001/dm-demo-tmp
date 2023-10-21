import 'dart:io' show Platform;
import 'package:e_commerce/components/update_alert_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';

class UpdateManager {
  static final int statusNoUpdate = 0;
  static final int statusUpdate = 1;
  static final int statusRequiredUpdate = 2;
  static bool popUpShowed = false;

  Future<int> checkForUpdate() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final updateInfoJson = {
        'latest_version_android': "1.0.1",
        'minimum_version_android': "1.0.0",
        "update_link_android": "",
        'latest_version_ios': "1.0.1",
        'minimum_version_ios': "1.0.0",
        "update_link_ios": ""
      };

      String platform = "";
      if (Platform.isAndroid) {
        platform = "android";
      } else if (Platform.isIOS) {
        platform = "ios";
      }
      String installedVersion = packageInfo.version;
      String latestVersion = updateInfoJson['latest_version_$platform'].toString();
      String minimumVersion = updateInfoJson['minimum_version_$platform'].toString();

      if (installedVersion == latestVersion) {
        return statusNoUpdate;
      } else if (isVersionNewer(installedVersion, minimumVersion)){
        return statusRequiredUpdate;
      } else if (isVersionNewer(installedVersion, latestVersion)) {
        return statusUpdate;
      }
    } catch (e) {
      rethrow;
    }
    return statusNoUpdate;
  }

  void showUpdateDialog(BuildContext context) async {
    if(popUpShowed){
      return;
    }
    int updateStatus = await checkForUpdate();
    if(updateStatus == statusNoUpdate){
      return;
    }
    bool requiredUpdate = updateStatus == statusRequiredUpdate;
    popUpShowed = true;
    showDialog(
      context: context,
      barrierDismissible: !requiredUpdate,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            if(requiredUpdate){
              SystemNavigator.pop();
            }
            return !requiredUpdate;
          },
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            backgroundColor: Theme.of(context).cardColor,
            child: UpdateCard(isRequired: requiredUpdate,),
          ),
        );
      },
    );
  }

  bool isVersionNewer(String currentVersion, String newVersion) {
    final List<int> current = currentVersion.split('.').map(int.parse).toList();
    final List<int> newer = newVersion.split('.').map(int.parse).toList();

    // Compare version components
    for (int i = 0; i < current.length && i < newer.length; i++) {
      if (current[i] < newer[i]) {
        return true; // Second version is newer
      } else if (current[i] > newer[i]) {
        return false; // Second version is not newer
      }
    }
    return current.length < newer.length;
  }
}
