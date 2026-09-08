import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travel_claim/models/category.dart';
import 'package:travel_claim/models/claim_form.dart';
import 'package:travel_claim/models/claim_history.dart';
import 'package:travel_claim/models/employee.dart';
import 'package:travel_claim/modules/claim/claim_page.dart';
import 'package:travel_claim/resources/myg_repository.dart';
import 'package:travel_claim/utils/local_storage_data_provider.dart';
import 'package:travel_claim/views/components/app_dialog.dart';
import 'package:travel_claim/modules/claim_approval/controllers/claim_approval_list_controller.dart';

class ClaimDetailApprovalController extends GetxController
    with GetSingleTickerProviderStateMixin {
  /// LOADING
  final isBusy = false.obs;
  final isUpdateBusy = false.obs;

  /// CLAIM DATA
  final claim = Rxn<ClaimHistory>();

  /// REPOSITORY
  final MygRepository _repository = MygRepository();

  /// REMARKS
  final TextEditingController textEditingControllerConfirmRemarks =
      TextEditingController();

  /// APPROVER
  final selectedApprover = Rxn<Employee>();
  final approverList = <Employee>[].obs;

  void onSelectApprover(Employee? value) {
    selectedApprover.value = value;
  }

  @override
  void onInit() async {
    isBusy(true);
    claim(Get.arguments);
    if (claim.value!.categories == null || claim.value!.categories!.isEmpty) {
      await Future.delayed(const Duration(seconds: 2));
      getDetails();
    } else {
      await Future.delayed(const Duration(seconds: 2));
      getDetails(isSilent: true);
    }
    getApprovers();
    super.onInit();
  }

  Future<void> getDetails({bool isSilent = false}) async {
    try {
      if (!isSilent) {
        isBusy(true);
      }
      final tripClaimId = claim.value!.tripClaimId;

      if (tripClaimId == null) {
        debugPrint("tripClaimId is null");
        return;
      }

      final response = await _repository.getClaimDetail(tripClaimId);

      debugPrint("RESPONSE => ${response.claim}");
      if (response.claim != null) {
        claim.value = response.claim;
        claim.refresh();
      }
    } catch (_) {
      debugPrint('detail claims get error: ${_.toString()}');
    } finally {
      if (!isSilent) {
        isBusy(false);
      }
    }
  }

  Future<void> getApprovers({bool isSilent = false}) async {
    try {
      var response = await _repository.getApprovers();
      approverList(response.employee);
    } catch (_) {
      debugPrint('approvers get error: ${_.toString()}');
    } finally {}
  }

  void reloadClaim() {
    getDetails();
    if (Get.isRegistered<ClaimApprovalListController>()) {
      Get.find<ClaimApprovalListController>().getApprovalList();
    }
  }

  void onChangeCheckBox(int catIndex, int itemIndex, bool val) {
    final currentClaim = claim.value;
    final categories = currentClaim?.categories ?? [];

    if (currentClaim != null) {
      // 1. Copy the target item with updated value
      final updatedItem = currentClaim.categories![catIndex].items?[itemIndex]
          .copyWith(isEnableSendApproval: val);

      // 2. Copy the items list and replace the updated item
      final updatedItems = [
        ...currentClaim.categories![catIndex].items ?? <ClaimFormData>[]
      ];

      if (updatedItem != null) {
        updatedItems[itemIndex] = updatedItem;
      }

      // 3. Copy the category with updated items
      final updatedCategory =
          currentClaim.categories![catIndex].copyWith(items: updatedItems);

      // 4. Copy the categories list and replace the updated category
      final updatedCategories = [...currentClaim.categories!];
      updatedCategories[catIndex] = updatedCategory;

      // 5. Copy the full claim object with updated categories
      final updatedClaim = currentClaim.copyWith(categories: updatedCategories);

      // 6. Reassign to trigger GetX UI update
      claim.value = updatedClaim;
    }
  }

  rejectSingle(ClaimFormData claim, {bool isSilent = false}) async {
    try {
      if (!isSilent) {
        isUpdateBusy(true);
      }
      var body = {
        "trip_claim_details_id": claim.id,
        "remarks": textEditingControllerConfirmRemarks.text
      };
      var response = await _repository.rejectSingleClaimItem(body: body);
      if (response.success) {
        Get.back();
        AppDialog.showToast(response.message.isNotEmpty
            ? response.message
            : "Rejected the item");
        reloadClaim();
        _clearForm();
      } else {
        AppDialog.showToast(
            response.message.isNotEmpty
                ? response.message
                : "Something went wrong",
            isError: true);
      }
    } catch (_) {
      debugPrint('reject single error: ${_.toString()}');
      AppDialog.showToast("Something went wrong, Try again.", isError: true);
    } finally {
      if (!isSilent) {
        isUpdateBusy(false);
      }
    }
  }

  sentForApproval(ClaimFormData claim, {bool isSilent = false}) async {
    try {
      if (selectedApprover.value == null) {
        AppDialog.showToast("Please select an approver", isError: true);
        return;
      }

      if (!isSilent) {
        isUpdateBusy(true);
      }
      var body = {
        "trip_claim_details_id": claim.id,
        "approver_id": selectedApprover.value?.employeeId,
        "remarks": textEditingControllerConfirmRemarks.text,
      };
      var response = await _repository.sentForSpecialApproval(body: body);
      if (response.success) {
        Get.back();
        AppDialog.showToast(response.message.isNotEmpty
            ? response.message
            : "Removed the item");
        reloadClaim();
        _clearForm();
      } else {
        AppDialog.showToast(
            response.message.isNotEmpty
                ? response.message
                : "Something went wrong",
            isError: true);
      }
    } catch (_) {
      debugPrint('sentForApproval error: ${_.toString()}');
      AppDialog.showToast("Something went wrong, Try again.", isError: true);
    } finally {
      if (!isSilent) {
        isUpdateBusy(false);
      }
    }
  }

  approveOrRejectAll({bool isSilent = false, bool isReject = false}) async {
    try {
      if (!isSilent) {
        isUpdateBusy(true);
      }

      final tripClaimId = claim.value!.tripClaimId;

      if (tripClaimId == null) {
        return;
      }

      final body = {
        "trip_claim_id": tripClaimId,
        "status": isReject ? "Rejected" : "Approved",
        "remarks": textEditingControllerConfirmRemarks.text,
      };
      var response = await _repository.approveOrRejectAll(body: body);
      if (response.success) {
        Get.back();
        AppDialog.showToast(response.message.isNotEmpty
            ? response.message
            : "${isReject ? "Rejected" : "Approved"} the claim");
        reloadClaim();
        _clearForm();
      } else {
        AppDialog.showToast(
            response.message.isNotEmpty
                ? response.message
                : "Something went wrong",
            isError: true);
      }
    } catch (_) {
      debugPrint('approveOrRejectAll error: ${_.toString()}');
      AppDialog.showToast("Something went wrong, Try again.", isError: true);
    } finally {
      if (!isSilent) {
        isUpdateBusy(false);
      }
    }
  }

  /// CLEAR FORM
  void _clearForm() {
    selectedApprover.value = null;
    textEditingControllerConfirmRemarks.clear();
  }

  @override
  void onClose() {
    textEditingControllerConfirmRemarks.dispose();
    super.onClose();
  }
}
