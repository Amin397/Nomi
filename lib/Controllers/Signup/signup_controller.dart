import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final RxBool isPasswordVisible = false.obs;
  final RxBool isConfirmPasswordVisible = false.obs;
  final RxBool isLoading = false.obs;

  // Date of birth
  final RxnInt selectedDay = RxnInt(null);
  final RxnInt selectedMonth = RxnInt(null);
  final RxnInt selectedYear = RxnInt(null);

  List<int> get days => List.generate(31, (index) => index + 1);
  List<String> get months => [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  List<int> get years => List.generate(100, (index) => DateTime.now().toLocal().year - index);

  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }

  void toggleConfirmPasswordVisibility() {
    isConfirmPasswordVisible.value = !isConfirmPasswordVisible.value;
  }

  Future<void> signup() async {
    if (!_validateForm()) return;

    isLoading.value = true;
    
    try {
      // TODO: Implement signup API call
      await Future.delayed(const Duration(seconds: 2));
      
      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF00BFA5),
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to create account. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  bool _validateForm() {
    if (firstNameController.text.isEmpty) {
      _showError('Please enter your first name');
      return false;
    }
    if (lastNameController.text.isEmpty) {
      _showError('Please enter your last name');
      return false;
    }
    if (emailController.text.isEmpty || !GetUtils.isEmail(emailController.text)) {
      _showError('Please enter a valid email address');
      return false;
    }
    if (passwordController.text.isEmpty || passwordController.text.length < 6) {
      _showError('Password must be at least 6 characters');
      return false;
    }
    if (passwordController.text != confirmPasswordController.text) {
      _showError('Passwords do not match');
      return false;
    }
    if (selectedDay.value == null || selectedMonth.value == null || selectedYear.value == null) {
      _showError('Please select your date of birth');
      return false;
    }
    return true;
  }

  void _showError(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade400,
      colorText: Colors.white,
    );
  }

  void goToLogin() {
    // TODO: Navigate to login screen
    Get.back();
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}

