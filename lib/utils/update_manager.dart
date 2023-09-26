
import 'package:e_commerce/components/update_alert_card.dart';
import 'package:e_commerce/utils/app_colors.dart';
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
        'latest_version': "1.0.1",
        'minimum_version': "1.0.0",
      };

      String installedVersion = packageInfo.version;
      String latestVersion = updateInfoJson['latest_version'].toString();
      String minimumVersion = updateInfoJson['minimum_version'].toString();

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
            backgroundColor: AppColors.card,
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
