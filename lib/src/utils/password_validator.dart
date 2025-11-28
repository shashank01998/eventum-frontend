class PasswordValidator {
  static const String _specialCharacters = r'!@#$%^&*()_+{}|:;<>?,./~';

  static final RegExp _uppercase = RegExp(r'[A-Z]');
  static final RegExp _lowercase = RegExp(r'[a-z]');
  static final RegExp _digit = RegExp(r'\d');
  static final RegExp _special = RegExp('[' + _specialCharacters + ']');

  static String? validate(String password, {int minLength = 8, int maxLength = 128}) {
    List<String> errors = [];

    if (password.isEmpty) {
      return 'Password cannot be empty.';
    }
    if (password.length < minLength) {
      errors.add('at least $minLength characters long');
    }
    if (password.length > maxLength) {
      return 'Password must be less than $maxLength characters.';
    }
    if (!_uppercase.hasMatch(password) && !_lowercase.hasMatch(password)) {
      errors.add('include at least one letter');
    }
    if (!_digit.hasMatch(password)) {
      errors.add('include at least one number');
    }
    if (!_special.hasMatch(password)) {
      errors.add('include at least one special character');
    }
    if (password.contains(' ')) {
      return 'Password cannot contain spaces.';
    }

    if (errors.isNotEmpty) {
      return 'Password must be ${errors.join("\n ")}.';
    }

    return null; // ✅ Password is valid
  }
}
