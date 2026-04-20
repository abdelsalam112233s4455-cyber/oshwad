import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login.dart';
import 'home.dart';

class Auth extends StatelessWidget {
  const Auth({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(), // يراقب حالة الدخول
      builder: (context, snapshot) {
        // 1. إذا كان لا يزال يحمل البيانات (Loading)
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        // 2. إذا وجد مستخدم مسجل دخول (نجاح)
        if (snapshot.hasData) {
          return const Home(); // اذهب لصفحة الهوم الحقيقية
        }
        // 3. إذا لم يجد مستخدم (فشل أو خروج)
        return const Login();
      },
    );
  }
}
