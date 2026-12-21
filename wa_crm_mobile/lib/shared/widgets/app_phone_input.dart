import 'package:flutter/material.dart';
import 'package:phone_form_field/phone_form_field.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';

/// Reusable international phone number field with a searchable country-code
/// modal bottom sheet picker.
class AppPhoneInput extends StatelessWidget {
  final PhoneController controller;
  final String? labelText;
  final String? hintText;
  final String? helperText;
  final bool isDense;
  final TextInputAction? textInputAction;
  final dynamic Function(PhoneNumber)? onSubmitted;
  final String? Function(PhoneNumber?)? validator;

  const AppPhoneInput({
    super.key,
    required this.controller,
    this.labelText,
    this.hintText,
    this.helperText,
    this.isDense = false,
    this.textInputAction,
    this.onSubmitted,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppRadius.md);
    return PhoneFormField(
      controller: controller,
      countrySelectorNavigator:
          const CountrySelectorNavigator.modalBottomSheet(),
      isCountrySelectionEnabled: true,
      isCountryButtonPersistent: true,
      countryButtonStyle: const CountryButtonStyle(
        showFlag: true,
        showDialCode: true,
        showIsoCode: false,
      ),
      textInputAction: textInputAction,
      onSubmitted: onSubmitted,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        helperText: helperText,
        isDense: isDense,
        filled: true,
        fillColor: AppColors.surface(context),
        border: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: AppColors.border(context)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: AppColors.border(context)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: AppColors.accent(context),
            width: 1.5,
          ),
        ),
      ),
    );
  }
}
