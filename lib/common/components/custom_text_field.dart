import 'package:aira/common/common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    required this.textEditingController,
    required this.keyBoard,
    required this.validator,
    super.key,
    this.label,
    this.obscure = false,
    this.focusNode,
    this.textCapitalization,
    this.onSaved,
    this.suffixIcon,
    this.textInputAction,
    this.readOnly = false,
    this.autofocus = false,
    this.onTap,
    this.onChanged,
    this.prefixIcon,
    this.hintText,
    this.inputFormatters,
    this.labelStyle,
    this.autovalidateMode,
    this.isEnabled,
    this.initialValue,
  });
  final String? label;
  final bool obscure;
  final TextInputType keyBoard;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final FocusNode? focusNode;
  final TextEditingController textEditingController;
  final TextCapitalization? textCapitalization;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final TextInputAction? textInputAction;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? labelStyle;
  final bool autofocus;
  final AutovalidateMode? autovalidateMode;
  final bool? isEnabled;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: TextStyle(
        height: 1,
        color: context.isDarkMode ? AppColors.white : Colors.black,
        fontWeight: FontWeight.w400,
        fontSize: 15,
      ),
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      readOnly: readOnly,
      enabled: isEnabled,
      onTap: onTap,
      autofocus: autofocus,
      focusNode: focusNode,
      inputFormatters: inputFormatters,
      controller: textEditingController,
      obscureText: obscure,
      textInputAction: textInputAction,
      keyboardType: keyBoard,
      cursorColor: Colors.grey,
      initialValue: initialValue,
      autovalidateMode: autovalidateMode,
      decoration: InputDecoration(
        filled: true,
        fillColor: context.isDarkMode ? Colors.black : Colors.white,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        labelText: label,
        suffixIcon: suffixIcon,
        prefixIcon: prefixIcon,
        prefixStyle: const TextStyle(
          height: 1,
          color: Colors.black,
          fontWeight: FontWeight.w400,
          fontSize: 15,
        ),
        prefixIconColor: AppColors.customGrey,
        suffixIconColor: AppColors.customGrey,
        hintText: hintText,
        labelStyle: TextStyle(
          fontSize: 16,
          color: context.isDarkMode ? AppColors.white : Colors.black,
        ),
        hintStyle: AppStyles.kTextFieldLabelStyle.copyWith(
          fontWeight: FontWeight.w400,
          color: AppColors.customGrey,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.grey.shade300,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: AppColors.customIndigo,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      validator: validator,
      onSaved: onSaved,
      onChanged: onChanged,
    );
  }
}
