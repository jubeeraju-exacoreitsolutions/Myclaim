import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:travel_claim/views/components/common.dart';

<<<<<<< HEAD
class RequestAdvancecontroller extends GetxController{
  Rx<DateTime> reqDate = DateTime.now().obs;
  RxString lstrTypeofTrip = 'Inauguration'.obs;
  RxString lstrBranchName= 'Thrissure'.obs;
=======
class RequestAdvancecontroller extends GetxController {
  Rx<DateTime> reqDate = DateTime.now().obs;
  RxString lstrTypeofTrip = 'Inauguration'.obs;
  RxString lstrBranchName = 'Thrissure'.obs;
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  late FocusNode focusNode;
  TextEditingController txtpurposeTrip = TextEditingController();
  TextEditingController txtRemark = TextEditingController();
  final NumberFormat _numberFormat = NumberFormat("#,##0.00");

  final Rx<TextEditingController> txtAmount = TextEditingController().obs;
  var typeOfTripList = [
    'Inauguration',
    'Branch Visit',
    'Others',
<<<<<<< HEAD

=======
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  ];
  var branchList = [
    'Thrissure',
    'Thiruvananthapuram',
    'Thamarassery',
<<<<<<< HEAD

=======
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
  ];

  Future<void> wSelectFromDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context,
        firstDate: DateTime(2023, 1),
        lastDate: DateTime(2050, 8),
        initialDate: DateTime.now());
    if (pickedDate != null && pickedDate != reqDate.value) {
      reqDate.value = pickedDate;
<<<<<<< HEAD


    }
  }
  fnOnChnageTripBranch(val,mode) {
    if(mode=="Trip"){
      lstrTypeofTrip.value = val;
    }else if(mode=="Branch"){
      lstrBranchName.value = val;
    }


  }
  void formatNumber() {
    if (txtAmount.value.text.isNotEmpty) {

      txtAmount.value.text = _numberFormat.format(double.tryParse(txtAmount.value.text));
      dprint("ADSADADAS  >>>  >>> ${txtAmount.value.text}");
    }
  }
}
=======
    }
  }

  fnOnChnageTripBranch(val, mode) {
    if (mode == "Trip") {
      lstrTypeofTrip.value = val;
    } else if (mode == "Branch") {
      lstrBranchName.value = val;
    }
  }

  void formatNumber() {
    if (txtAmount.value.text.isNotEmpty) {
      txtAmount.value.text =
          _numberFormat.format(double.tryParse(txtAmount.value.text));
      dprint("ADSADADAS  >>>  >>> ${txtAmount.value.text}");
    }
  }
}
>>>>>>> 3b369355c22ef10e1bca2822034495af001a6c97
