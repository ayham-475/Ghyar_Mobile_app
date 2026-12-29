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
    this.isPhone = false, // <-- الإضافة الوحيدة لحقل الجوال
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
  final bool isPhone;         // تفعيل شكل حقل الجوال اليمني (+967)
  final IconData? prefixIcon; // أيقونة البداية
  final IconData? suffixIcon; // أيقونة النهاية
  final bool isPassword;      // إخفاء النص لكلمة المرور
  final TextInputType keyboardType;

  // القيم الموحدة للألوان والأحجام لكل الحقول
  static const Color _labelColor = Color(0xFF1E293B);
  static const Color _textColor = Color(0xFF0F172A);
  static const Color _hintColor = Color(0xFF94A3B8);
  static const Color _iconColor = Color(0xFF64748B);
  static const Color _borderColor = Color(0xFFCBD5E1);
  static const Color _focusColor = Color(0xFF1D4ED8);
  static const Color _errorColor = Color(0xFFDC2626);
  static const double _radius = 12;

  OutlineInputBorder _buildBorder(Color color, {double width = 1.2}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(_radius),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  // جزء العلم ومفتاح الدولة (+967) والفاصل
  Widget _buildYemenCode() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.only(left: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: const SizedBox(
                width: 22,
                height: 15,
                child: Column(
                  children: [
                    Expanded(child: ColoredBox(color: Color(0xFFCE1126))),
                    Expanded(child: ColoredBox(color: Colors.white)),
                    Expanded(child: ColoredBox(color: Colors.black)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              '+967',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: _textColor,
              ),
            ),
            const SizedBox(width: 10),
            Container(width: 1, height: 22, color: _borderColor),
          ],
        ),
      ),
    );
  }

  // جزء أيقونة الهاتف وزر المسح الدائري (×)
  Widget _buildPhoneIcons() {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.only(right: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.phone_outlined, size: 20, color: _iconColor),
            const SizedBox(width: 8),
            Container(
              width: 18,
              height: 18,
              decoration: const BoxDecoration(
                color: Color(0xFF94A3B8),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 12, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    // في الشاشة العربية (RTL): prefixIcon يظهر يميناً و suffixIcon يظهر يساراً
    final Widget? startIcon = isPhone
        ? (isRtl ? _buildPhoneIcons() : _buildYemenCode())
        : (prefixIcon != null
        ? Icon(prefixIcon, size: 20, color: _iconColor)
        : null);

    final Widget? endIcon = isPhone
        ? (isRtl ? _buildYemenCode() : _buildPhoneIcons())
        : (suffixIcon != null
        ? Icon(suffixIcon, size: 20, color: _iconColor)
        : null);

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

        // 2. حقل الإدخال الموحد
        TextFormField(
          keyboardType: isPhone ? TextInputType.phone : keyboardType,
          obscureText: isPassword,
          textDirection: isPhone ? TextDirection.ltr : null,
          textAlign: isPhone ? TextAlign.left : TextAlign.start,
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
              horizontal: 12,
              vertical: 15,
            ),
            prefixIcon: startIcon,
            suffixIcon: endIcon,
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