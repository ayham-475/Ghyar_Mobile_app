import 'package:flutter/material.dart';

class InputFormComponent extends StatelessWidget {
  const InputFormComponent({
    super.key,
    required this.label,
    required this.hintText,
    required this.emptyError,
    this.invalidError,
    this.minLength = 0,
    this.isRequired = true,
    this.prefixIcon,
    this.suffixIcon,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
  });

  final String label;         // الاسم قبل الحقل
  final String hintText;      // الاسم داخل الحقل
  final String emptyError;    // الخطأ الأول: الحقل فارغ
  final String? invalidError; // الخطأ الثاني: النص قصير
  final int minLength;        // أقل عدد أحرف أو أرقام
  final bool isRequired;      // إظهار النجمة الحمراء * وفرض الإدخال
  final IconData? prefixIcon; // أيقونة البداية
  final IconData? suffixIcon; // أيقونة النهاية
  final bool isPassword;      // إخفاء النص لكلمة المرور
  final TextInputType keyboardType;

  // القيم الموحدة للألوان والأحجام مطابقة للصورة لكل الحقول
  static const Color _labelColor = Color(0xFF1E293B);  // لون العنوان الداكن
  static const Color _textColor = Color(0xFF0F172A);   // لون النص المكتوب
  static const Color _hintColor = Color(0xFF94A3B8);   // لون النص داخل الحقل
  static const Color _iconColor = Color(0xFF64748B);   // لون الأيقونات الرمادي
  static const Color _borderColor = Color(0xFFCBD5E1); // لون الإطار العادي
  static const Color _focusColor = Color(0xFF1D4ED8);  // لون الإطار عند الضغط
  static const Color _errorColor = Color(0xFFDC2626);  // لون الخطأ والنجمة *
  static const double _radius = 12;                    // انحناء الزوايا

  OutlineInputBorder _buildBorder(Color color, {double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. الاسم قبل الحقل مع النجمة الحمراء *
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _labelColor,
              ),
            ),
            if (isRequired)
              const Text(
                ' *',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: _errorColor,
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),

        // 2. حقل الإدخال بحجم وألوان موحدة
        TextFormField(
          keyboardType: keyboardType,
          obscureText: isPassword,
          cursorColor: _focusColor,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: _textColor,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              fontSize: 14,
              color: _hintColor,
            ),
            filled: true,
            fillColor: Colors.white,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 15,
            ),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, size: 20, color: _iconColor)
                : null,
            suffixIcon: suffixIcon != null
                ? Icon(suffixIcon, size: 20, color: _iconColor)
                : null,
            prefixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
            suffixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
            border: _buildBorder(_borderColor),
            enabledBorder: _buildBorder(_borderColor),
            focusedBorder: _buildBorder(_focusColor, width: 1.5),
            errorBorder: _buildBorder(_errorColor),
            focusedErrorBorder: _buildBorder(_errorColor, width: 1.5),
            errorMaxLines: 2,
          ),

          // 3. خطآن فقط
          validator: (value) {
            final text = value?.trim() ?? '';
            if (isRequired && text.isEmpty) {
              return emptyError;
            }
            if (text.isNotEmpty && minLength > 0 && text.length < minLength) {
              return invalidError ?? 'القيمة قصيرة جداً';
            }
            return null;
          },
        ),
      ],
    );
  }
}