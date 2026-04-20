import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'w.dart';
import 'a.dart';
import 'sh.dart';
import 'o.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // دالة فتح الواتساب
  void _openWhatsApp() async {
    String phoneNumber = "201205021784";
    String message = "مرحباً OSHWAD، أريد الاستفسار عن خدماتكم";

    var url = Uri.parse(
      "https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}",
    );

    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        debugPrint("لا يمكن فتح الرابط: $url");
      }
    } catch (e) {
      debugPrint("حدث خطأ: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          title: Row(
            children: [
              ElevatedButton.icon(
                onPressed: _openWhatsApp,
                icon: const Icon(Icons.chat, size: 18, color: Colors.white),
                label: const Text(
                  'تواصل معنا',
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
              ),
              const Spacer(),
              Image.asset(
                'asset/photos/logo.png',
                height: 45,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.business),
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () async => await FirebaseAuth.instance.signOut(),
              icon: const Icon(Icons.logout, color: Colors.red),
              tooltip: 'تسجيل الخروج',
            ),
          ],
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: 'الرئيسية'),
              Tab(text: 'عن الشركة'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildHomeContent(context),
            Center(
              child: Text(
                '''                شركه oshwad هي شركه تم تاسيسها عام 2026 وليها حقوق في النشر والطبع 
               وهي تقدم
               ارخص الاسعار العامه وتبدا وتبدا الاسعار من سعر 300 جنيه الى 24 الف جنيه
               ولا تقلق من التعامل مع فيا شركه معتمده وايضا سرعه الرد عليها سرعه 
               سريعه لكن قد يتاخر تنفيذ الطلب من حيث العمل لكن سيتم تنفيذ طلبك 
               ان كنت تريد الاستفسار اضغط على زر الذي فوق وسيمكنك ان تتكلم معنا
               ولا تقلق من امان الاموا يمكنك تحويل الينا الاموال عبر محفظه اورنج كاش او
               باي بال او  يمكنك ان تحولها لنا كاش تاتي الينا الى الشركه وتحولها لنا
               الشركه 
               تتكون من 25 عامل المدير هو عبد السلام احمد والاعضاء الرئيسيين  عبد الله 
                واحمد
                ومن افضل الشركه هي رخص السعر جوده العمل ومن حيث السعر السعر رخيص جدا 
                وفي  اول شهر لهذا الموقع ولهذه الشركه كان كانت اقل الاسعار بعروض وكل 
                سنه في افتتاح الشركه سيكون هناك عروض هائله قد تصل الى 100 جنيه فقط 
                نحن يمكننا صنع السمارت هاوس او ما يعرف بالانظمه المنزليه وهو يمكنك التحكم في بعض اعمال
                منزلك من قبل الهاتف لكن مع مع ايضا تحذير ان لا يمكنك العبث بالمعدات 
                الموجوده في المنزل وايضا عليك الانتباه انك ستكون رابط هاتفك بالبلوتوث 
                وايضا نحن نعمل في الاوفيس الاوفيس الذي هو يعرف بالاكسال والبوربوينت والورد وهذه الاشياء وايضا الاكسل 
                الذي هو نعمل فيه على جداول البيانات او ما يعرف ايضا بالاس كيو او ال وايضا 
                وايضا التطبيقات وعندما نقول التطبيقات نعني جميع الانظمه جميع الانظمه  يمكن انا صنع التطبيقات لام لنظام لينكس وويندوز ونظام ماك او 
                اس ونظام ابل ونظام اندرويد لكل انواع انظمه التشغيل وايضا عندما تطلب منا تطبيق سنجعله يعمل بنفس اليو 
                اي ونفس الاي بي اي نفس كل شيء على كل الانظمه وبشكل الثالث وبدون اخطاء تقريبا 
                مع امكانيه معرفه الخطا واذا كان هناك خطا يمكنك ارسال التطبيق الى الشركه 
                ونعدل ونعدله لك ونعطيه لك ثانيه بدون اي دفع اي اموال وهذا ما يجعل شركتنا 
                متميزه وايضا وايضا بالنسبه الى التطبيقات يمكننا صنع 
                نفس التطبيق الى يعمل على الويب ويمكننا ربطه بامكانيه
                تسجيل الدخول على جميع انواع التطبيقات وقريبا سيتوفر لدينا امكانيه صنع انظمه التشغيل الكامله
''',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Text(
              "خدماتنا المميزة",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          // قسم الصور الأفقي
          SizedBox(
            height: 300,
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  children: [
                    _buildImageCard('asset/photos/logo.png'),
                    _buildImageCard('asset/photos/dd.png'),
                    _buildImageCard('asset/photos/office1.png'),
                    _buildImageCard('asset/photos/solve.png'),
                    _buildImageCard('asset/photos/sh.png'),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 50),
          // قسم تصنيفات الخدمات
          Center(
            child: Wrap(
              // Wrap أفضل من Row للويب ليتكيف مع حجم الشاشة
              spacing: 40,
              runSpacing: 40,
              alignment: WrapAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => App()),
                    );
                  },
                  child: _buildServiceBox(
                    'asset/photos/web.png',
                    'تطبيقات الويب',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => App3()),
                    );
                  },
                  child: _buildServiceBox(
                    'asset/photos/app.png',
                    'تطبيقات الموبايل',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => App1()),
                    );
                  },
                  child: _buildServiceBox(
                    'asset/photos/system home.png',
                    'Smart Homes',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => App2()),
                    );
                  },
                  child: _buildServiceBox(
                    'asset/photos/offic.png',
                    'الأنظمة المكتبية',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  // دالة بناء كروت الخدمات (تطبيقات الويب، الموبايل، الخ)
  Widget _buildServiceBox(String imagePath, String title) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              imagePath,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 50),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageCard(String path) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(path, height: 250, fit: BoxFit.contain),
      ),
    );
  }
}

//screens
