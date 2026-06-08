import 'package:flutter/material.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;

  double get width => MediaQuery.sizeOf(this).width;
  double get height => MediaQuery.sizeOf(this).height;

  EdgeInsets get padding => MediaQuery.paddingOf(this);
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);

  /// Custom floating responsive snack message using awesome_snackbar_content
  /// positioned at the top of the viewport.
  void showSnackBar(
    String message, {
    String? title,
    ContentType? contentType,
    bool isError = false,
  }) {
    final effectiveContentType =
        contentType ?? (isError ? ContentType.failure : ContentType.success);

    // Calculate top margin to position the snackbar at the top
    // subtracting status bar padding and an estimated snackbar height
    final topMargin = height - (padding.top + 200);

    final snackBar = SnackBar(
      elevation: 0,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      dismissDirection: DismissDirection.up,
      margin: EdgeInsets.only(
        bottom: topMargin > 0 ? topMargin : 0,
        left: 20,
        right: 20,
      ),
      content: AwesomeSnackbarContent(
        title: title ??
            (effectiveContentType == ContentType.failure ? 'Error' : 'Success'),
        message: message,
        contentType: effectiveContentType,
      ),
    );

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  void showInfo(String message, {String? title}) =>
      showSnackBar(message, title: title, contentType: ContentType.help);

  void showSuccess(String message, {String? title}) =>
      showSnackBar(message, title: title, contentType: ContentType.success);

  void showError(String message, {String? title}) =>
      showSnackBar(message, title: title, contentType: ContentType.failure);

  void showWarning(String message, {String? title}) =>
      showSnackBar(message, title: title, contentType: ContentType.warning);

  void showHelp(String message, {String? title}) =>
      showSnackBar(message, title: title, contentType: ContentType.help);
}
