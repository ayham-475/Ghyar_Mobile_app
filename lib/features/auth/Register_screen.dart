import 'package:flutter/material.dart';
import '../catalog/widgets/InputFormComponent.dart';
import 'login_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // الشعار والاسم
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'images/GyarIcon.png',
                        width: 52,
                        height: 52,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'غِيَار',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F2A4D),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'سوق قطع الغيار الأول • GHYAR AUTO PARTS',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 28),
                // العنوان الرئيسي والوصف
                const Text(
                  'إنشاء حساب جديد',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 30),
                Form(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const InputFormComponent(
                        label: 'الاسم الكامل',
                        hintText: 'معاذ محمد محمد اليعري',
                        prefixIcon: Icons.person_outline,
                        emptyError: 'يرجى إدخال الاسم الكامل',
                        minLength: 6,
                      ),

                      const SizedBox(height: 18),

                      // حقل رقم الهاتف
                      const InputFormComponent(
                        label: 'رقم الجوال',
                        hintText: '779549785',
                        isPhone: true,
                        emptyError: 'يرجى إدخال رقم الجوال',
                        invalidError: 'الرقم أقل من 9 أرقام',
                        minLength: 9,
                      ),

                      const SizedBox(height: 18),

                      // حقل كلمة المرور
                      const InputFormComponent(
                        label: 'كلمة المرور',
                        hintText: '••••••••',
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: Icons.visibility_off_outlined,
                        isPassword: true,
                        emptyError: 'يرجى إدخال كلمة المرور',
                        invalidError: 'كلمة المرور قصيرة (6 أحرف على الأقل)',
                        minLength: 6,
                      ),

                      const SizedBox(height: 18),

                      // حقل تأكيد كلمة المرور
                      const InputFormComponent(
                        label: 'تأكيد كلمة المرور',
                        hintText: '••••••••',
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: Icons.visibility_off_outlined,
                        isPassword: true,
                        emptyError: 'يرجى تأكيد كلمة المرور',
                        invalidError: 'كلمة المرور قصيرة (6 أحرف على الأقل)',
                        minLength: 6,
                      ),

                      const SizedBox(height: 22),

                      // زر إنشاء الحساب
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF194B9F),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.person_add_alt_1_outlined, size: 19),
                              SizedBox(width: 8),
                              Text(
                                'إنشاء حساب',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),

                // 7. فاصل "أو"
                const Row(
                  children: [
                    Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'أو',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF64748B),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                  ],
                ),

                const SizedBox(height: 20),

                // 8. زر الدخول السريع عبر واتساب
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      backgroundColor: const Color(0xFFEDF9F2),
                      side: const BorderSide(
                        color: Color(0xFFA7E8C3),
                        width: 1.2,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.login,
                              size: 19,
                              color: Color(0xFF15803D),
                            ),
                            SizedBox(width: 8),
                            Text(
                              'التسجيل السريع عبر واتساب',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF15803D),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),
                const Divider(color: Color(0xFFE2E8F0)),
                const SizedBox(height: 16),

                // 9. رابط إنشاء حساب جديد
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      ' لديي حساب؟ ',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF334155),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context)=>const LoginScreen())
                        );
                      },
                      child: const Text(
                        'تسجيل الدخول',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF194B9F),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}