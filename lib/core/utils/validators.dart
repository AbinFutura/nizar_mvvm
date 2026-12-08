class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  static String? pinCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter pincode";
    }
    if (!RegExp(r'^[1-9]\d{5}$').hasMatch(value.trim())) {
      return 'Enter valid PIN code';
    }
    return null;
  }
  static String? email(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter email address';
  }

  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
      .hasMatch(value.trim())) {
    return 'Enter a valid email address';
  }

  if (value.trim().length > 254) {
    return 'Email is too long';
  }

  return null;
}

static String? password(String? value) {
  if (value == null || value.isEmpty) {
    return 'Enter password';
  }

  if (value.length < 12) {
    return 'Password must contain at least 12 characters';
  }

  if (value.length > 128) {
    return 'Password is too long';
  }

  return null;
}

static String? noteTitle(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Enter note title';
  }

  if (value.trim().length > 160) {
    return 'Title cannot exceed 160 characters';
  }

  return null;
}

static String? noteBody(String? value) {
  if (value != null && value.length > 2000) {
    return 'Note cannot exceed 2000 characters';
  }

  return null;
}
}
