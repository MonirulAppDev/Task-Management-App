import '../../extensions/validator_extension.dart';

enum ValidatorType { email, name, empty, password }

///  __Validator__
///
/// * Empty validation
/// * Email validation
/// * Pin validation
/// * Name validation
/// * Phone number validation
class Validator {
  static final urlPattern = RegExp(
    r'((https?:\/\/)?([a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}(:\d+)?(\/\S*)?)',
    caseSensitive: false,
  );

  static String? empty(
    dynamic p0, {
    String? message,
    bool showMinLength = false,
  }) => switch (p0) {
    _ when p0 == null => message ?? 'Field is required',
    _ when p0 is String && p0 == '' => message ?? 'Field is required',
    _ when p0 is String && showMinLength && p0.length < 10 =>
      message ?? 'Minimum 10 characters required',
    _ when p0 is String && urlPattern.hasMatch(p0) =>
      "Don't include any url in text message",
    _ => null,
  };

  /// __Name Validation__
  ///
  /// * empty validation
  static String? name(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'Name is required',
    // _ when !p0.isValidName => 'Name is not valid',
    _ => null,
  };

  /// __PIN Validation__
  ///
  /// * empty validation
  /// * 4 digit validation
  static String? pin(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'Pin is required',
    _ when (p0.length < 4) => 'Enter 4 digit pin number',
    _ => null,
  };

  /// __Email Validation__
  ///
  /// * empty email validation
  /// * email format validation
  static String? email(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'Email is required',
    _ when !p0.isValidEmail => 'Invalid email address',
    // _ when p0.length > 30 => "Email can't be greater than 30 letter",
    _ => null,
  };

  /// __Password validation__
  ///
  /// * empty validation
  static String? password(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'password is required',
    _ when !p0.isValidPassword => 'password is not valid',
    _ => null,
  };

  /// __Phone validation__
  ///
  /// * empty validation
  /// * 11 digit validation
  /// * number validation
  static String? phone(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'Phone number is required',
    _ when !p0.isValidPhone => 'Invalid phone number',
    _ => null,
  };

  /// __gender validation__
  static String? gender(String? p0) => switch (p0) {
    _ when p0 == null || p0 == '' => 'Gender is required',
    _ => null,
  };

  static String? custom(String? p0, {required List<ValidatorType> types}) =>
      switch (p0) {
        _ when p0 == null || p0 == '' => 'Field is required',
        _ when !p0.isValidEmail && types.hasEmail => 'Email is not valid',
        _ when !p0.isValidName && types.hasName => 'Name is not valid',
        _ when !p0.isValidPassword && types.hasPass => 'Password is not valid',
        _ => null,
      };
}

extension ValidatorTypeX on List<ValidatorType> {
  bool get hasEmail => contains(ValidatorType.email);

  bool get isEmpty => contains(ValidatorType.empty);

  bool get hasName => contains(ValidatorType.name);

  bool get hasPass => contains(ValidatorType.password);
}
