import 'package:get/get.dart';

class PasswordController extends GetxController {
  var isObscured = true.obs;
  var passwordText = ''.obs;

  void toggleVisibility() {
    isObscured.value = !isObscured.value;
  }

  void updatePassword(String text) {
    passwordText.value = text;
  }
}
