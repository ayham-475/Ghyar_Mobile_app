

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: SafeArea(
             child:SingleChildScrollView(
               padding: EdgeInsets.symmetric(vertical: 32,horizontal: 20),
               child:
             Column(
             crossAxisAlignment: CrossAxisAlignment.center,
               mainAxisAlignment: MainAxisAlignment.spaceAround,
               children: [
                  Text("غيار ",
                  style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold, color: Color(0xFFF57C00),),
                  ),
                 Text( "تسجيل الدخول", style: TextStyle(   fontSize: 30,fontWeight: FontWeight.bold, color: Color(0xFFF57C00),),),
                 Text( "ادخل حسابك", style: TextStyle(   fontSize: 20,fontWeight: FontWeight.bold, color: Color(0xFFF57C00),),),
                 const SizedBox(height: 32),
                 Container(
                   margin: EdgeInsets.all(10),
                   color: Colors.white24,
                   padding: EdgeInsets.all(10),
                   child: Form(

                    child:
                        Column(
                          children: [
                            const Text(
                              'رقم الهاتف',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827),
                              ),
                            ),
                            TextFormField(
                              initialValue: "7783029302",
                              keyboardType: TextInputType.phone,
                              textInputAction: TextInputAction.next,
                              textAlign: TextAlign.left,
                              cursorRadius: const Radius.circular(2),
                              onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(9),
                              ],
                              validator: (value) {
                                final phone = value?.trim() ?? '';
                                if (phone.isEmpty) {
                                  return 'يرجى إدخال رقم الهاتف';
                                }
                                if (!phone.startsWith('7') || phone.length != 9) {
                                  return 'أدخل رقم هاتف يمني صحيح (9 أرقام يبدأ بـ 7)';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                hintText: '7xxxxxxxx',
                                hintTextDirection: TextDirection.ltr,
                                errorMaxLines: 2,
                                // أضف هنا بقية خصائص التصميم (borders, fillColor, prefixIcon, suffixIcon)
                              ),
                            ),
                            const Text(
                              'كلمة السر ',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF111827),
                              ),
                            ),
                            TextFormField(
                              textInputAction: TextInputAction.next,
                              textAlign: TextAlign.left,
                              onTapOutside: (_) =>
                                  FocusManager.instance.primaryFocus?.unfocus(),
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(9),
                              ],
                              cursorRadius: Radius.circular(20),

                            )

                          ],
                        )

                   ),
                 )
               ],
             ),
    )
          ),
        ));
  }
}
