import 'package:flutter/material.dart';

class LoginSignUpToggle extends StatelessWidget {
  final bool isLogin;
  final VoidCallback onToggle;

  const LoginSignUpToggle({
    super.key,
    required this.isLogin,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(isLogin ? 'ليس لديك حساب؟ ' : 'لديك حساب بالفعل؟ '),
        GestureDetector(
          onTap: onToggle,
          child: Text(
            isLogin ? 'سجل الآن' : 'سجل الدخول',
            style: const TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}