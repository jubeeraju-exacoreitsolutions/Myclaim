import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter/material.dart';
import 'package:travel_claim/models/branch.dart';
import 'package:travel_claim/models/category.dart';
import 'package:travel_claim/models/trip_type.dart';
import 'package:travel_claim/views/style/colors.dart';
import 'package:travel_claim/global/globalValues.dart';
import 'package:travel_claim/models/claim_form.dart';
import 'package:travel_claim/models/claim_history.dart';
import 'package:travel_claim/models/draft_list_model.dart';
import 'package:travel_claim/modules/landing/landing_page.dart';
import 'package:travel_claim/resources/myg_repository.dart';
import 'package:travel_claim/views/components/app_dialog.dart';
import 'package:travel_claim/views/components/customButton.dart';
import 'package:travel_claim/utils/local_storage_data_provider.dart';
import 'package:travel_claim/modules/claim/claim_confirmation_page.dart';

class ClaimController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final Uuid uuid = const Uuid();
  String? requestId;

  bool isSubmittingClaim = false;
  bool isConfirmationDialogOpen = false;
  int maxTotalItems = 25;
  var totalItems = 0.obs;
  var openedSections = [0].obs;

  var isBusy = false.obs;
  var isDraftBusy = false.obs;
  var isFormAddBusy = false.obs;
  var isFormUpdateBusy = false.obs;
  var isCategoryBusy = false.obs;

  var selectedBranch = <Branch>[].obs;
  var selectedTripType = Rxn<TripType>();
  var selectedCategories = <Category>[].obs;
  var claimFrom = Rxn<ClaimForm>();
  var claimFromDraft = Rxn<DraftListModel>();
  var categories = <Category>[].obs;
  final formKey = GlobalKey<FormState>();
  var claim = Rxn<ClaimHistory>();
  final _repository = MygRepository();
  final _localRepository = LocalStorageDataProvider();
  TextEditingController textEditingControllerPurpose = TextEditingController();

  @override
  void onInit() {
    claimFromDraft(Get.arguments);
    if (claimFromDraft.value != null) {
      initializeForEdit();
    }
    getCategories();
    super.onInit();
  }

  Future<void> initializeForEdit() async {
    await getDetails();
    if (claim.value == null) {
      Get.snackbar(
        "Error",
        "Unable to load draft details.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    selectedTripType(claim.value!.tripTypeDetails);
    selectedBranch(claim.value!.visitBranchDetail);
    textEditingControllerPurpose.text = claim.value!.tripPurpose;
    if (claim.value!.categories != null) {
      for (var category in claim.value!.categories!) {
        if (category.items != null) {
          category.items = category.items!.map((item) {
            return item.copyWith(
              files: normalizeFiles(item.files),
            );
          }).toList();
        }
      }
    }
    selectedCategories(claim.value!.categories);
    getTotalFormItems();
    if (claim.value!.tripClaimId.isNotEmpty) {
      openedSections([]);
    }
  }

  getTotalFormItems() {
    int total = 0;
    for (var category in selectedCategories) {
      total += category.items?.length ?? 0;
    }
    totalItems.value = total;
  }

  Future<bool> getDetails({bool isSilent = false}) async {
    try {
      if (!isSilent) {
        isBusy(true);
      }
      final response = await _repository.getDraftDetail(
        claimFromDraft.value?.tripClaimId ?? "",
      );
      claim(response.claim);
      return true;
    } catch (e) {
      debugPrint('detail claims get error: ${e.toString()}');
      return false;
    } finally {
      if (!isSilent) {
        isBusy(false);
      }
    }
  }

  getCategories({bool isSilent = false}) async {
    try {
      if (!isSilent) {
        isCategoryBusy(true);
      }
      var response = await _repository.getCategories();
      if (response.success) {
        categories(response.categories);
      }
    } catch (_) {
      debugPrint('category error: ${_.toString()}');
    } finally {
      if (!isSilent) {
        isCategoryBusy(false);
      }
    }
  }

  bool isCategorySelected(Category category) {
    return selectedCategories.contains(category);
  }

  void addOrRemoveCategory(Category category) {
    int index = selectedCategories.indexOf(category);
    if (selectedCategories.contains(category)) {
      totalItems.value -= category.items?.length ?? 0;
      debugPrint("totalItemsx${totalItems.value}");
      List<int> newItems = [];
      for (var element in openedSections) {
        if (element == index) {
        } else if (element > index) {
          newItems.add(element - 1);
        } else {
          newItems.add(element);
        }
      }
      openedSections(newItems);
      selectedCategories.remove(category);
    } else {
      debugPrint("else case adding${totalItems.value}");
      if (totalItems.value >= maxTotalItems) {
        // show warning popup
        Get.snackbar(
          "Limit reached",
          "You cannot add more categories. Maximum $maxTotalItems items allowed in total.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          duration: const Duration(seconds: 2),
        );
        return; // block adding
      }
      if (category.items?.isEmpty == true) {
        category.items?.add(ClaimFormData());
      }
      debugPrint("category$category");
      selectedCategories.add(category);
      totalItems.value += 1;
      debugPrint("after case adding${totalItems.value}");
      if (selectedCategories.length == 1) {
        openedSections([0]);
      }
    }
  }

  void addNewFormItem(Category category) {
    if (totalItems.value >= maxTotalItems) {
      AppDialog.showToast(
        "You can only add maximum $maxTotalItems items in total",
        isError: true,
      );
      return;
    }
    isFormAddBusy(true);
    final claim = ClaimFormData();
    if (category.classes != null && category.classes!.isNotEmpty) {
      // pick the first class with a non-null gradeAmount
      final validClass = category.classes!.firstWhere(
        (cls) => (cls.policy?.gradeAmount ?? 0) > 0,
        orElse: () => category.classes!.first,
      );
      debugPrint('grade Amount: ${validClass.policy?.gradeAmount}');
      claim.selectedClass = validClass;
      claim.classId = validClass.id;
      claim.policyId = validClass.policy?.id;
      claim.eligibleAmount = validClass.policy?.gradeAmount ?? 0;
      //claim.documentDate = validClass.documentDate;
    } else {}
    category.items?.add(claim);
    totalItems.value += 1;
    selectedCategories.refresh();
    isFormAddBusy(false);
    Future.delayed(const Duration(milliseconds: 500)).then((_) {
      scrollToWidget(claim);
    });
  }

  void emitFormUpdate() {
    isFormUpdateBusy(true);
    isFormUpdateBusy(false);
  }

  void emitFormChange() {
    isFormAddBusy(true);
    isFormAddBusy(false);
  }

  Future<void> saveToDrafts() async {
    if (isDraftBusy.value) return;
    try {
      isDraftBusy(true);
      if (_validateBaseForm()) {
        debugPrint("is valid${claim.value}");
        if (claim.value == null) {
          claimFrom(ClaimForm(
              tripType: selectedTripType.value ?? TripType(),
              branch: selectedBranch.value,
              createdAt: DateTime.now(),
              purpose: textEditingControllerPurpose.text,
              categories: selectedCategories));
        } else {
          if (claimFrom.value == null) {
            claimFrom(ClaimForm()); // <- default empty form to avoid null
          }
          final form = claimFrom.value!;
          form.tripType = selectedTripType.value ?? TripType();
          form.branch = selectedBranch.value ?? [];
          form.purpose = textEditingControllerPurpose.text;
          form.categories = selectedCategories.value;
          claimFrom(form);
          debugPrint("value claim  ${claim.value}");
        }
        debugPrint("is ${claim.value?.tripClaimId}");
        if (claimFrom.value == null) {
          throw Exception("Claim form data is missing. Cannot save draft.");
        }
        var response = claim.value?.tripClaimId != null
            ? await _repository.updateDraft(
                body: claimFrom.value!.toApiJson(),
                id: claim.value?.tripClaimId ?? "")
            : await _repository.saveDraft(body: claimFrom.value!.toApiJson());
        debugPrint("Response$response");
        if (response.success) {
          Get.until((route) => Get.currentRoute == LandingPage.routeName);
          AppDialog.showToast("Saved to drafts");
        } else {
          AppDialog.showToast("Opps! failed to save to drafts", isError: true);
        }
      }
    } catch (e) {
      debugPrint("Draft error: $e");
      AppDialog.showToast(e.toString(), isError: true);
    } finally {
      isDraftBusy(false);
    }
  }

  bool _validateBaseForm() {
    if (selectedTripType.value == null) {
      AppDialog.showToast("Please select a Trip type", isError: true);
      return false;
    }
    if (selectedTripType.value?.name.toLowerCase() != "others" &&
        selectedBranch.value == null) {
      AppDialog.showToast("Please select a branch", isError: true);
      return false;
    }
    if (selectedCategories.isEmpty) {
      AppDialog.showToast("Please select at least one category", isError: true);
      return false;
    }
    return true;
  }

  bool _validateForm() {
    bool isFormValid = formKey.currentState!.validate();
    bool areFilesValid = _validateFiles();
    bool isDateEmpty = _validateDates();
    if (isFormValid && areFilesValid) {
      if (selectedCategories.isEmpty) {
        AppDialog.showToast("Please select at least one category",
            isError: true);
        return false;
      } else if (totalItems.value > maxTotalItems) {
        AppDialog.showToast(
            "You can only add maximum $maxTotalItems items in total",
            isError: true);
        return false;
      } else if (isDateEmpty) {
        AppDialog.showToast("Please fill all the mandatory fields",
            isError: true);
        return false;
      }
      return true;
    } else {
      AppDialog.showToast("Please fill all the mandatory fields",
          isError: true);
      return false;
    }
  }

  bool _validateFiles() {
    bool valid = true;
    selectedCategories.forEach(
      (element) {
        element.items?.forEach(
          (form) {
            if (form.files?.isEmpty == true &&
                element.name?.toLowerCase() != 'food' &&
                element.name?.toLowerCase() != 'cab' &&
                element.name?.toLowerCase() != 'two-wheeler' &&
                element.name?.toLowerCase() != 'four-wheeler') {
              form.fileError = "This is a mandatory field";
              debugPrint('here');
              emitFormUpdate();
              emitFormChange();
              valid = false;
            }
          },
        );
      },
    );
    return valid;
  }

  bool _validateDates() {
    bool valid = true;
    selectedCategories.forEach(
      (element) {
        debugPrint(' 1');
        element.items?.forEach(
          (form) {
            debugPrint(' 2');
            if (element?.hasFromDate == true) {
              if (form.fromDate == null) {
                form.isFrmdateEmpty = true;
                emitFormUpdate();
                emitFormChange();
                valid = true;
              } else {
                form.isFrmdateEmpty = false;
                emitFormUpdate();
                emitFormChange();
                valid = false;
              }
              if (form.toDate == null) {
                form.isToDateIsEmpty = true;
                emitFormUpdate();
                emitFormChange();
                valid = true;
              } else {
                form.isToDateIsEmpty = false;
                emitFormUpdate();
                emitFormChange();
                valid = false;
              }
            } else {
              if (form.fromDate == null) {
                form.isFrmdateEmpty = true;
                emitFormUpdate();
                emitFormChange();
                valid = true;
              } else {
                form.isFrmdateEmpty = false;
                emitFormUpdate();
                emitFormChange();
                valid = false;
              }
            }
          },
        );
      },
    );
    return valid;
  }

  Future<void> save() async {
    // Block repeated submission
    if (isSubmittingClaim) {
      debugPrint("Duplicate submission blocked");
      return;
    }
    isSubmittingClaim = true;
    isBusy(true);
    try {
      // Validate before sending API request
      if (!_validateForm()) {
        return;
      }
      // Prepare claim data
      if (claimFrom.value == null) {
        claimFrom(
          ClaimForm(
            tripType: selectedTripType.value!,
            branch: selectedBranch.value,
            createdAt: DateTime.now(),
            purpose: textEditingControllerPurpose.text,
            categories: selectedCategories,
          ),
        );
      } else {
        final form = claimFrom.value!;

        form.tripType = selectedTripType.value!;
        form.branch = selectedBranch.value;
        form.purpose = textEditingControllerPurpose.text;
        form.categories = selectedCategories;

        claimFrom.refresh();
      }

// Generate UUID only once for this claim
      requestId ??= uuid.v4();

      // Prepare API payload
      final body = claimFrom.value!.toApiJson();

      // Add UUID to payload
      body['submition_id'] = requestId;

      // Send only one request
      debugPrint("Submitting claim API request");

      // Submit claim

      final response = await _repository.saveClaim(
        body: body,
      );

      if (response.success) {
        // Delete draft only after successful submission
        if (claim.value?.tripClaimId != null) {
          await _repository.deleteDraft(
            body: {
              "trip_claim_id": claim.value!.tripClaimId,
            },
          );
        }
        AppDialog.showToast("Claim submitted successfully.");
        // Clear UUID after successful submission
        requestId = null;

        Get.until(
          (route) => Get.currentRoute == LandingPage.routeName,
        );
      } else {
        AppDialog.showToast(
          response.message.isNotEmpty
              ? response.message
              : "Failed to submit claim",
          isError: true,
        );
      }
    } catch (e, stackTrace) {
      debugPrint("Claim submission error: $e");
      debugPrint("$stackTrace");
      AppDialog.showToast(
        "Unable to submit claim. Please try again.",
        isError: true,
      );
    } finally {
      isBusy(false);
      isSubmittingClaim = false;
    }
  }
  // void save() async {
  //   if (isBusy.value) {
  //     return;
  //   }
  //   try {
  //     isBusy(true);
  //     if (_validateForm()) {
  //       if (claimFrom.value == null) {
  //         claimFrom(ClaimForm(
  //             tripType: selectedTripType.value!,
  //             branch: selectedBranch.value,
  //             createdAt: DateTime.now(),
  //             purpose: textEditingControllerPurpose.text,
  //             categories: selectedCategories));
  //       } else {
  //         claimFrom.value!.tripType = selectedTripType.value!;
  //         claimFrom.value!.branch = selectedBranch.value;
  //         claimFrom.value!.purpose = textEditingControllerPurpose.text;
  //         claimFrom.value!.categories = selectedCategories;
  //         claimFrom(claimFrom.value);
  //       }
  //       // Save claim and handle response
  //       var response =
  //           await _repository.saveClaim(body: claimFrom.value!.toApiJson());
  //       if (response.success) {
  //         if (claim.value?.tripClaimId != null) {
  //           await _repository
  //               .deleteDraft(body: {"trip_claim_id": claim.value?.tripClaimId});
  //         }
  //         // Navigate to Landing Page after successful submission
  //         Get.until((route) => Get.currentRoute == LandingPage.routeName);
  //         AppDialog.showToast("Claim submitted successfully.");
  //       } else {
  //         AppDialog.showToast(
  //             response.message.isNotEmpty
  //                 ? response.message
  //                 : "Oops! failed to submit claim",
  //             isError: true);
  //       }
  //     }
  //   } catch (_) {
  //     debugPrint('saving error: ${_.toString()}');
  //     AppDialog.showToast(_.toString());
  //   } finally {
  //     // Set isBusy to false when done
  //     isBusy(false);
  //   }
  // }

  Future<void> continueToPreview() async {
    if (isBusy.value) return;
    try {
      isBusy(true);
      if (_validateForm()) {
        Get.toNamed(ClaimConfirmationPage.routeName);
      }
    } catch (e, stackTrace) {
      debugPrint('Preview error: $e');
      debugPrint('$stackTrace');
    } finally {
      isBusy(false);
    }
  }

//   void continueToPreview() async {
//   try {
//     isBusy(true);
//     if (_validateForm()) {
//       debugPrint("========== BEFORE PREVIEW ==========");
//       debugPrint("Trip Type: ${selectedTripType.value?.name}");
//       debugPrint(
//           "Branches: ${selectedBranch.map((e) => e.name).join(', ')}");
//       debugPrint(
//           "Purpose: ${textEditingControllerPurpose.text}");
//       for (int categoryIndex = 0;
//           categoryIndex < selectedCategories.length;
//           categoryIndex++) {
//         final category = selectedCategories[categoryIndex];
//         debugPrint("----------------------------------");
//         debugPrint(
//             "CATEGORY [$categoryIndex]: ${category.name}");
//         debugPrint(
//             "Category ID: ${category.id}");
//         debugPrint(
//             "hasToDate: ${category.hasToDate}");
//         debugPrint(
//             "hasFromDate: ${category.hasFromDate}");
//         final items = category.items ?? [];
//         debugPrint("ITEM COUNT: ${items.length}");
//         for (int itemIndex = 0;
//             itemIndex < items.length;
//             itemIndex++) {
//           final item = items[itemIndex];
//           debugPrint("  ITEM [$itemIndex]");
//           debugPrint("  id: ${item.id}");
//           debugPrint("  categoryId: ${item.categorId}");
//           debugPrint("  fromDate: ${item.fromDate}");
//           debugPrint("  toDate: ${item.toDate}");
//           debugPrint("  documentDate: ${item.documentDate}");
//           debugPrint("  tripFrom: ${item.tripFrom}");
//           debugPrint("  tripTo: ${item.tripTo}");
//           debugPrint("  amount: ${item.amount}");
//           debugPrint("  files: ${item.files}");
//         }
//       }
//       debugPrint("========== END BEFORE PREVIEW ==========");
//       Get.toNamed(ClaimConfirmationPage.routeName);
//     }
//   } catch (e, stackTrace) {
//     debugPrint('saving error: $e');
//     debugPrint('$stackTrace');
//   } finally {
//     isBusy(false);
//   }
// }
  void scrollToWidget(ClaimFormData claim) {
    final context = claim.formKey
        .currentContext; //selectedCategories.first.items.first.formKey.currentContext;
    debugPrint('scrolling check');
    if (context != null) {
      debugPrint('scrolling');
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        alignment: 0.0,
      );
    }
  }

  Future<bool> showGetXBackConfirmation() async {
    bool? result = await Get.dialog<bool>(
      AlertDialog(
        title: const Text("Confirm Exit"),
        content: const Text(
            "Are you sure you want to leave this page? Unsaved changes may be lost."),
        actions: [
          Row(
            children: [
              Expanded(
                child: Custombutton(
                    onTap: () {
                      if (isDraftBusy.value) return;
                      Get.back(result: true);
                    },
                    // onTap: () => Get.back(result: true),
                    buttonName: "Discard",
                    buttonColor: Colors.white,
                    buttonBorderColor: Colors.grey.shade400,
                    buttonTextColor: primaryColor),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Custombutton(
                    onTap: () {
                      if (isDraftBusy.value) return;
                      Get.back();
                      saveToDrafts();
                    },
                    // onTap: () {
                    //   saveToDrafts();
                    // },
                    buttonName: "Save",
                    buttonColor: primaryColor,
                    buttonTextColor: Colors.white),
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
