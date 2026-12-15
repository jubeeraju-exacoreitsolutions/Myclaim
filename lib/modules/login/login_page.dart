import 'package:get/get.dart';
import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'controllers/login_controller.dart';
import 'package:travel_claim/views/style/colors.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:travel_claim/views/components/bg.dart';
import 'package:travel_claim/views/components/common.dart';
import 'package:travel_claim/views/components/textInputField.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  static const routeName = '/login';
  final loginController = Get.find<LoginController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: primaryColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          FractionallySizedBox(
            alignment: Alignment.topCenter,
            heightFactor: 0.7,
            child: backgroundImg(context, -0.27, 0.51),
          ),
          FractionallySizedBox(
            alignment: Alignment.bottomCenter,
            heightFactor: 0.48,
            child: Container(
              decoration: boxBaseDecorationC(Colors.white, 30, 30, 0, 0),
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Obx(() => Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      gapHC(20),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Form(
                            key: loginController.formKey,
                            child: Column(
                              // / mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                gapHC(10),
                                const Text(
                                  "Lets sign you in",
                                  style: TextStyle(
                                      fontFamily: 'Roboto',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 22,
                                      color: textColor),
                                ),
                                gapHC(13),
                                ts("Employee ID", Colors.black),
                                gapHC(3),
                                TextinputfieldContainer(
                                    showIcon: false,
                                    isEnable: true,
                                    isObscure: false,
                                    textCapitalization:
                                        TextCapitalization.characters,
                                    hintText: "Enter your employee ID",
                                    controller:
                                        loginController.textControllerUsername,
                                    validate: (value) {
                                      dprint("VVVV  >>>  > >$value");
                                      if (value.isEmpty || value == null) {
                                        return "Please Enter a Value";
                                      } else {
                                        return null;
                                      }
                                    },
                                    keybordType: TextInputType.text),
                                gapHC(15),
                                ts("Password", Colors.black),
                                gapHC(5),
                                TextinputfieldContainer(
                                    showIcon: true,
                                    maxline: 1,
                                    textCapitalization: TextCapitalization.none,
                                    suffixIcon:
                                        loginController.showPassword.isTrue
                                            ? Icons.visibility_off_outlined
                                            : Icons.visibility_outlined,
                                    suffixIconOnclick: () {
                                      loginController.showPassword.toggle();
                                    },
                                    validate: (value) {
                                      dprint("Value > $value");
                                      if (value.isEmpty || value == null) {
                                        return "Please Enter a Value";
                                      } else {
                                        return null;
                                      }
                                    },
                                    isObscure:
                                        !loginController.showPassword.value,
                                    isEnable: true,
                                    hintText: "Enter your password",
                                    controller:
                                        loginController.textControllerPassword,
                                    keybordType: TextInputType.text),
                                gapHC(30),
                                loginController.busy.isFalse
                                    ? Bounce(
                                        duration: const Duration(seconds: 110),
                                        onTap: () {
                                          FocusScope.of(context).unfocus();
                                          loginController.login();
                                        },
                                        child: Container(
                                          height: 46,
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 12),
                                          decoration: boxBaseDecoration(
                                              primaryColor, 10),
                                          child: Center(
                                              child: tc(
                                                  "LOGIN", Colors.white, 16)),
                                        ),
                                      )
                                    : const SpinKitThreeBounce(
                                        color: primaryColor,
                                        size: 20,
                                      ),
                              ],
                            ),
                          ),
                        ),
                      ),
//createstate()
//initstate()
//didchangedependencies()
//build()
//setstate()
//build()
//didupdatewidget()
//deactivated
//dispose()
                      if (MediaQuery.of(context).viewInsets.bottom == 0)
                        gapHC(10),
                      if (MediaQuery.of(context).viewInsets.bottom == 0)
                        tss("copyright@2024myClaim", Colors.black, 13.0),
                      if (MediaQuery.of(context).viewInsets.bottom == 0)
                        gapHC(10),
                    ],
                  )),
            ),
          ),
        ],
      ),
    );
  }
// CreateState()
// initstate()
// didchangedependencies()
// build()
// setstate()
// build()
// didupdatewidget()  
// deactivate()
// dispose()

  Widget loginTextfield(
      controller,
      isObscure,
      textInputAction,
      focusNode,
      showIcon,
      suffixIconOnclick,
      suffixIcon,
      hintText,
      keybordType,
      inputFormattor) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      textInputAction: textInputAction,
      focusNode: focusNode,
      style: const TextStyle(color: Colors.black),
      maxLines: 1,
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 0.0),
        suffixIcon: showIcon
            ? Bounce(
                onTap: suffixIconOnclick,
                child: Icon(
                  suffixIcon,
                  color: Colors.grey.shade600,
                ),
              )
            : const SizedBox(),
        hintText: hintText,
        hintStyle: hintTextStyle(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.0),
          borderSide: BorderSide(color: Colors.grey.shade500),
        ),
      ),
      keyboardType: keybordType,
      inputFormatters: inputFormattor,
      //   onSubmitted: (v){
      //     onSubmitted;
      //
      // },
    );
  }
}



// For Android:
// 1. Update version and build number.
// 2. Configure release signing.
// 3. Generate an Android App Bundle.
// 4. Test the release build.
// 5. Upload it to Google Play Console.
// 6. Complete testing and release procedures.

// For iOS:
// 1. Configure the Apple Developer account.
// 2. Configure certificates and provisioning profiles.
// 3. Build the iOS application.
// 4. Archive and upload through Xcode.
// 5. Test through TestFlight.
// 6. Submit for App Store review.

// Good morning!
// First of all, thank you for giving me this opportunity to introduce myself.
// I am a Flutter Mobile Application Developer with experience in developing cross-platform mobile applications for Android and iOS.
// I have hands-on experience with Flutter and Dart,
// state management using GetX, REST API integration, Firebase services, local database management using Hive, and push notifications.
// In my projects, I have worked on developing reusable widgets, creating responsive user interfaces, integrating backend APIs, implementing business logic, fixing bugs, and improving application performance.
// I also have experience with Android application builds, version management, and publishing application updates through the Google Play Console.
// I am familiar with Git for version control and enjoy learning new technologies and improving my development skills.
// My goal is to develop high-quality, scalable, and user-friendly mobile applications.
// Thank you.
