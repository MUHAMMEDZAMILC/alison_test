class Validators {
  static String? requiredField(
    String? value, {
    String fieldName = 'This field',
  }) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    } else if (value.trim().length < 2) {
      return 'Name is too short';
    }
    return null;
  }

  static String? validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) {
      return 'Email is required';
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(v)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validateMobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Mobile number is required';
    } else if (!RegExp(r'^\d{10}$').hasMatch(value.trim())) {
      return 'Enter a valid 10-digit mobile number';
    }
    return null;
  }

  static String? validatePinCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Pincode is required';
    } else if (!RegExp(r'^\d{5,6}$').hasMatch(value.trim())) {
      return 'Enter a valid 6-digit pincode';
    }
    return null;
  }

  static String? validateAddress(String? value) {
    return requiredField(value, fieldName: 'Address');
  }

  static String? validateCity(String? value) {
    return requiredField(value, fieldName: 'City');
  }

  static String? validateState(String? value) {
    return requiredField(value, fieldName: 'State');
  }
}
