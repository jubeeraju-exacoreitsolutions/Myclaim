import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:travel_claim/views/style/colors.dart';
import 'package:travel_claim/views/components/customButton.dart';

class UpdateController extends GetxController {
  RxBool isDialogShowing = false.obs;
  @override
  void onInit() {
    super.onInit();
    checkVersion();
  }

  Future<void> checkVersion() async {
    final info = await PackageInfo.fromPlatform();
    String currentVersion = info.version;
    String latestVersion = "1.0.12";

    if (_isUpdateAvailable(currentVersion, latestVersion)) {
      if (!isDialogShowing.value) {
        isDialogShowing.value = true;
        await _showUpdateDialog(latestVersion);
        isDialogShowing.value = false;
      }
    }
  }

  /// ✅ Version comparison
  bool _isUpdateAvailable(String current, String latest) {
    final currentParts = current.split('.').map(int.parse).toList();
    final latestParts = latest.split('.').map(int.parse).toList();

    int maxLength = currentParts.length > latestParts.length
        ? currentParts.length
        : latestParts.length;

    for (int i = 0; i < maxLength; i++) {
      int currentPart = i < currentParts.length ? currentParts[i] : 0;
      int latestPart = i < latestParts.length ? latestParts[i] : 0;
      if (latestPart > currentPart) return true;
      if (latestPart < currentPart) return false;
    }

    return false;
  }

  /// 🔔 Update Dialog
  Future<void> _showUpdateDialog(String latestVersion) async {
    await Get.dialog(
      AlertDialog(
        title: Text("Update Available - v$latestVersion"),
        content: const Text(
          "A new version is available. Please update the app to continue.",
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: Custombutton(
                  onTap: () {
                    Get.back();
                  },
                  buttonName: "Later",
                  buttonColor: Colors.white,
                  buttonBorderColor: Colors.grey,
                  buttonTextColor: primaryColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Custombutton(
                  onTap: () async {
                    const url =
                        "https://play.google.com/store/apps/details?id=com.myg.travel_claim";
                    final uri = Uri.parse(url);
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                    } else {
                      Get.snackbar("Error", "Could not open Play Store");
                    }
                  },
                  buttonName: "Update",
                  buttonColor: primaryColor,
                  buttonTextColor: Colors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:travel_claim/views/style/colors.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:travel_claim/views/components/customButton.dart';

// class UpdateController extends GetxController {
//   Future<void> checkVersion() async {
//     final newVersion = NewVersionPlus(
//       androidId: 'com.myg.travel_claim',
//       iOSId: '1562152755', // <-- your real iOS App Store ID
//     );

//     final status = await newVersion.getVersionStatus();
//     //_showUpdateDialog(status);
//     if (status != null && status.canUpdate) {
//       _showUpdateDialog(status);
//     }
//   }
//   Future<bool> _showUpdateDialog(VersionStatus? status) async {
//     bool? result = await Get.dialog<bool>(
//       AlertDialog(
//         title: Text("Update Available - v${status?.storeVersion}"),
//         content: Text(status?.releaseNotes ?? 'No release notes available.'),
//         actions: [
//           Row(
//             children: [
//               Expanded(
//                 child: Custombutton(
//                     onTap: () => Get.back(result: true),
//                     buttonName: "Later",
//                     buttonColor: Colors.white,
//                     buttonBorderColor: Colors.grey.shade400,
//                     buttonTextColor: primaryColor),
//                 // TextButton(
//                 //   onPressed: () => Get.back(result: true),
//                 //   child: const Text("Discard"),
//                 // ),
//               ),
//               const SizedBox(
//                 width: 10,
//               ),
//               Expanded(
//                 child: Custombutton(
//                     onTap: () async {
//                       final url = status?.appStoreLink;
//                       if (await canLaunchUrl(Uri.parse(url ?? ""))) {
//                         await launchUrl(Uri.parse(url ?? ""),
//                             mode: LaunchMode.externalApplication);
//                       } else {
//                         Get.snackbar('Error', 'Could not launch update URL');
//                       }
//                     },
//                     buttonName: "Update",
//                     buttonColor: primaryColor,
//                     buttonTextColor: Colors.white),
//               )
//             ],
//           ),
//           // AppButton(
//           //   onPressed:,
//           //   child: const Text("Save"),
//           // ),
//         ],
//       ),
//       barrierDismissible: false,
//     );
//     return result ?? false;
//   }
// }
//   // void _showUpdateDialog(VersionStatus? status) {
//   //   Get.defaultDialog(
//   //     title: "Update Available - v${status?.storeVersion}",
//   //     content: Column(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         Text("What's New:"),
//   //         SizedBox(height: 8),
//   //         Text(status?.releaseNotes ?? 'No release notes available.'),
//   //       ],
//   //     ),
//   //     barrierDismissible: false,
//   //     textConfirm: "Update",
//   //     confirmTextColor: Get.theme.colorScheme.onPrimary,
//   //     onConfirm: () async{
//   //         final url = status?.appStoreLink;
//   //       if (await canLaunchUrl(Uri.parse(url??""))) {
//   //         await launchUrl(Uri.parse(url??""), mode: LaunchMode.externalApplication);
//   //       } else {
//   //         Get.snackbar('Error', 'Could not launch update URL');
//   //       }
//   //     },
//   //     textCancel: "Later",
//   //   );
//   // }
