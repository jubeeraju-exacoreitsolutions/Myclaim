import 'package:get/get.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:travel_claim/views/widgets.dart';
import 'package:travel_claim/views/style/colors.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:travel_claim/views/components/bg.dart';
import 'package:travel_claim/views/components/common.dart';
import 'package:travel_claim/views/components/alertDialog.dart';
import 'package:travel_claim/views/components/textInputField.dart';
import 'package:travel_claim/modules/landing/controllers/profile_controller.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({Key? key}) : super(key: key);
  static const routeName = '/profile';
  final profileController = Get.find<ProfileController>();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        appBar: customAppBar("Profile"),
        body: profileController.isBusy.isFalse
            ? SingleChildScrollView(
                child: Container(
                  color: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: Column(
                      //mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        gapHC(25),
                        Obx(
                          () => CircleAvatar(
                            backgroundColor: Colors.grey.withOpacity(0.1),
                            radius: 45.0,
                            //       name.toString().isNotEmpty? thbAppbar(name[0], primaryColor)
                            child: profileController.user.value.name.isNotEmpty
                                ? tcustom(profileController.user.value.name[0],
                                    primaryColor, 30.0, FontWeight.bold)
                                : const SizedBox(),
                          ),
                        ),
                        gapHC(15),
                        Divider(
                          color: Colors.grey.shade300,
                        ),
                        gapHC(10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 20),
                          decoration: boxBaseDecoration(greyLight, 8),
                          child: Obx(() => Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  headTitle("Employee ID",
                                      profileController.user.value.employeeId),
                                  gapHC(20),
                                  headTitle("Employee name",
                                      profileController.user.value.name),
                                  gapHC(20),
                                  headTitle("Department",
                                      profileController.user.value.department),
                                  gapHC(20),
                                  headTitle("Branch",
                                      "${profileController.user.value.branch?.name} (${profileController.user.value.branch?.code})"),
                                  gapHC(20),
                                  headTitle("Base location",
                                      "${profileController.user.value.baseLocation?.name} (${profileController.user.value.baseLocation?.code})"),
                                  gapHC(20),
                                  headTitle("Designation",
                                      profileController.user.value.designation),
                                  gapHC(20),
                                  headTitle("Grade",
                                      'Grade ${profileController.user.value.grade}'),
                                  gapHC(20),
                                  headTitle(
                                      "Reporting Person",
                                      profileController
                                          .user.value.reportingPerson),
                                  gapHC(20),
                                  headTitle("Email",
                                      profileController.user.value.email),
                                  gapHC(20),
                                  headTitle("Mobile Number",
                                      profileController.user.value.phoneNumber),
                                ],
                              )),
                        ),
                        Obx(() {
                          if (profileController.isCategoryBusy.value) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          return Column(
                            children: [
                              gapHC(20),
                              const Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Claim Eligibility ",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              gapHC(20),
                              Card(
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: const BoxDecoration(
                                        color: Colors.deepOrange,
                                        borderRadius: BorderRadius.vertical(
                                          top: Radius.circular(10),
                                        ),
                                      ),
                                      child: const Row(
                                        children: [
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 16),
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  "Category",
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.fromLTRB(
                                                  0, 0, 16, 0),
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  "Sub Category",
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Obx(() {
                                      return ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount:
                                            profileController.categories.length,
                                        itemBuilder: (context, index) {
                                          final category = profileController
                                              .categories[index];
                                          return Container(
                                            color: index.isEven
                                                ? Colors.grey.shade100
                                                : Colors.white,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 12),
                                            child: Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    category.name ?? "",
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Text(
                                                    (category.classes ?? [])
                                                        .map((e) => e.name)
                                                        .join(", "),
                                                    style: const TextStyle(
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          );
                        }),
                        gapHC(20),
                        Bounce(
                            duration: const Duration(milliseconds: 110),
                            onTap: () {
                              endBottomSheetDialog(
                                  "Are you sure you want to Logout?",
                                  "",
                                  "Logout",
                                  "Cancel", () {
                                Get.find<ProfileController>().logout();
                              });
                            },
                            child: Container(
                              height: 46,
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: boxBaseDecoration(primaryColor, 10),
                              child:
                                  Center(child: tc("Logout", Colors.white, 16)),
                            )),
                        gapHC(20),
                      ],
                    ),
                  ),
                ),
              )
            : const Center(
                child: SpinKitThreeBounce(
                  color: primaryColor,
                  size: 20,
                ),
              ),
      ),
    ));
  }
}
