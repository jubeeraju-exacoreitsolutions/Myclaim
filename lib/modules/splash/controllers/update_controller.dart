import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:travel_claim/views/style/colors.dart';
import 'package:travel_claim/views/components/customButton.dart';

class UpdateController extends GetxController {
  Future<void> checkVersion() async {
    final info = await PackageInfo.fromPlatform();

    String currentVersion = info.version;

    // ❗ You MUST get this from API (no automatic way)
    String latestVersion = await _getLatestVersion();

    if (_isUpdateAvailable(currentVersion, latestVersion)) {
      _showUpdateDialog(latestVersion);
    }
  }

  // 🔥 Simulated API (replace with real API)
  Future<String> _getLatestVersion() async {
    return "1.1.14"; // 👉 from backend
  }

  // ✅ Version compare
  bool _isUpdateAvailable(String current, String latest) {
    List<int> c = current.split('.').map(int.parse).toList();
    List<int> l = latest.split('.').map(int.parse).toList();

    for (int i = 0; i < l.length; i++) {
      if (l[i] > c[i]) return true;
      if (l[i] < c[i]) return false;
    }
    return false;
  }

  Future<bool> _showUpdateDialog(String latestVersion) async {
    bool? result = await Get.dialog<bool>(
      AlertDialog(
        title: Text("Update Available - v$latestVersion"),
        content: const Text("A new version is available. Please update."),
        actions: [
          Row(
            children: [
              Expanded(
                child: Custombutton(
                  onTap: () => Get.back(result: true),
                  buttonName: "Later",
                  buttonColor: Colors.white,
                  buttonBorderColor: Colors.grey.shade400,
                  buttonTextColor: primaryColor,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Custombutton(
                  onTap: () async {
                    final url = Uri.parse(
                        "https://play.google.com/store/apps/details?id=com.myg.travel_claim");

                    if (await canLaunchUrl(url)) {
                      await launchUrl(url,
                          mode: LaunchMode.externalApplication);
                    } else {
                      Get.snackbar('Error', 'Could not launch update URL');
                    }
                  },
                  buttonName: "Update",
                  buttonColor: primaryColor,
                  buttonTextColor: Colors.white,
                ),
              )
            ],
          ),
        ],
      ),
      barrierDismissible: false,
    );

    return result ?? false;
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
