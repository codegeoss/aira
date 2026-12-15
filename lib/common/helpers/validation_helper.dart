class ValidationHelper {
  static bool validateEmail(String? email) {
    if (email == null) return false;
    final emailRegex = RegExp(
      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
    );
    return emailRegex.hasMatch(email);
  }

  static bool validatePassword(String? password) {
    if (password == null) return false;
    final passwordRegex = RegExp(
      r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$',
    );
    return passwordRegex.hasMatch(password);
  }

  static bool validatePhoneNumber(String? phoneNumber) {
    if (phoneNumber == null) return false;
    return RegExp(r'[0-9]{10}$').hasMatch(phoneNumber);
  }

  static bool validateTextInput(String? text) {
    if (text == null) return false;
    return text.trim().isNotEmpty;
  }

  static String? validateName(String? value) {
    const pattern = r"(^[a-zA-Z\s-']*$)";

    if (value == null) {
      return 'Add a Name';
    }

    final regExp = RegExp(pattern);
    if (value.isEmpty) {
      return 'Name is Required';
    } else if (!regExp.hasMatch(value)) {
      return 'Name must be a-z and A-Z';
    }
    return null;
  }
}
