import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      this.hintText,
      this.maxLines,
      this.style,
      this.controller,
      this.obscureText = false,
      this.suffixIcon,
      this.prefixIcon,
      this.keyboardType,
      this.inputFormatters,
      this.onChanged,
      this.autofocus = false,
      this.focusNode,
      this.textInputAction,
      this.validator,
      this.initValue});

  final String? hintText;
  final int? maxLines;
  final TextStyle? style;
  final TextEditingController? controller;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Function(String)? onChanged;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool autofocus;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final String? Function(String? value)? validator;
  final String? initValue;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.6),
          borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: TextFormField(
          initialValue: initValue,
          focusNode: focusNode,
          autofocus: autofocus,
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          textInputAction: textInputAction,
          maxLines: maxLines,
          cursorColor: context.color.onBackground,
          decoration: InputDecoration(
            border: InputBorder.none,
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            hintText: hintText,
            hintStyle: TextStyle(
              color: context.color.onBackground.withOpacity(0.5),
            ),
          ),
          inputFormatters: inputFormatters,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: style,
        ),
      ),
    );
  }
}
