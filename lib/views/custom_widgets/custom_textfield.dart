import 'package:flutter/material.dart';
import '../../utils/app_colors.dart';
import '../../utils/app_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextFormField extends StatefulWidget {
  final String hint;
  final Widget? prefixIcon;
  final Color? primaryColor;
  final Widget? suffixIcon;
  final EdgeInsets? contentPadding;
  final TextInputType textInputType;
  final TextEditingController? textEditingController;
  final FormFieldValidator<String?> validator;
  final void Function() onPressSuffix;
  final void Function() onClick;
  final void Function(String) onChange;
  final bool isPassword;
  final int? maxLines;
  final bool readOnly;
  final bool isPasswordVisible;

  const CustomTextFormField({
    required this.hint,
    required this.validator,
    required this.textInputType,
    this.onPressSuffix = _defaultOnPressSuffix,
    this.onClick = _defaultOnPressSuffix,
    this.onChange = _defaultOnChangeSuffix,
    this.primaryColor,
    this.maxLines,
    this.isPassword = false,
    this.textEditingController,
    this.readOnly = false,
    this.isPasswordVisible = true,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    super.key,
  });

  static void _defaultOnPressSuffix() {}
  static void _defaultOnChangeSuffix(String text) {}

  @override
  _CustomTextFormFieldState createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: _focusNode,
      controller: widget.textEditingController ?? TextEditingController(),
      cursorColor: widget.primaryColor ?? kSecondaryColor,
      textAlign: TextAlign.start,
      maxLines: widget.maxLines ?? 1,
      readOnly: widget.readOnly,
      keyboardType: widget.textInputType,
      obscureText: widget.isPassword && widget.isPasswordVisible,
      validator: widget.validator,
      onChanged: widget.onChange,
      style: AppStyles.reviewModalButtonTextStyle()
          .copyWith(color: kDarkGreyQuoteColor, fontSize: 17.sp),
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: AppStyles.hintTextStyle()
            .copyWith(color: kHintColor, fontWeight: FontWeight.w500),
        isCollapsed: true,
        isDense: true,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: widget.onPressSuffix,
               child: Icon(
                  widget.isPasswordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: _focusNode.hasFocus ? kBlackColor : kHintColor,
                  size: 18.sp,
                ),
              )
            : widget.suffixIcon,
        constraints: const BoxConstraints(),
        contentPadding: widget.contentPadding ??
            EdgeInsets.symmetric(
              vertical: 10.h,
              horizontal: 15.w,
            ),
        prefixIconColor: _focusNode.hasFocus ? kSecondaryColor : kHintColor,
        suffixIconColor: _focusNode.hasFocus ? kSecondaryColor : kHintColor,
        prefixIconConstraints: const BoxConstraints(),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: kBlackColor.withOpacity(0.25)),
          borderRadius: BorderRadius.circular(8),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: kBlackColor.withOpacity(0.25)),
          borderRadius: BorderRadius.circular(8),
        ),
        errorStyle: AppStyles.textfieldsErrorTextStyle()
            .copyWith(fontSize: 13.sp, height: 1),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kBlackColor, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kRedColor),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: kRedColor, width: 1.5),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      onTap: widget.onClick,
      textAlignVertical: TextAlignVertical.center,
    );
  }
}
