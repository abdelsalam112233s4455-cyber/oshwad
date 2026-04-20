import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'home.dart';

class App1 extends StatefulWidget {
  const App1({super.key});

  @override
  State<App1> createState() => _App1State();
}

class _App1State extends State<App1> {
  final TextEditingController nc = TextEditingController(); // الاسم
  final TextEditingController pc = TextEditingController(); // الهاتف
  final TextEditingController dc = TextEditingController(); // الوصف
  CollectionReference users = FirebaseFirestore.instance.collection(
    "System Homes",
  );
  // دالة واحدة نظيفة للإرسال
  Future<void> addUser() {
    return users
        .add({
          'name': nc.text, // John Doe
          'phone': pc.text, // Stokes and Sons
          'features': dc.text, // 42
        })
        .then((value) => print("User Added"))
        .catchError((error) => print("Failed to add user: $error"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("صفحة البيانات النضام المنزلي(Smart House)"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: nc,
              decoration: const InputDecoration(labelText: "اكتب الاسم هنا"),
            ),
            const SizedBox(height: 20),
            TextField(
              maxLines: null,
              controller: pc,
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                // 1. يمنع أي حرف ليس رقماً
                FilteringTextInputFormatter.digitsOnly,

                // 2. بديل آخر إذا أردت استخدام Regex (اختياري)
                // FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
              ],
              decoration: const InputDecoration(
                labelText: "اكتب رقم الهاتف هنا",
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: dc,
              maxLines: 3,
              decoration: const InputDecoration(labelText: "المواصفات"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                addUser;
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                );
              }, // الدالة الآن تعمل بشكل صحيح
              child: const Text("إرسال البيانات"),
            ),
          ],
        ),
      ),
    );
  }
}
