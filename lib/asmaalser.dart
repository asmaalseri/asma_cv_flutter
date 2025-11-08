import 'package:flutter/material.dart';

// ألوان وردي وبيبي بنك
const Color kBg = Color(0xFFFFF0F5);
const Color kPink = Color(0xFFFFC0CB);
const Color kBabyPink = Color(0xFFFFB6C1);
const Color kDeepRose = Color(0xFF880E4F);
const Color kRose = Color(0xFFAD1457);

// عنصر التعداد (نقطة قبل النص)
Widget bullet(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("• ", style: TextStyle(color: kRose, fontSize: 16)),
      const SizedBox(width: 4),
      Expanded(
        child: Text(text, style: const TextStyle(color: kRose, height: 1.4)),
      ),
    ],
  );
}

void main() {
  runApp(const MyCVApp());
}

class MyCVApp extends StatelessWidget {
  const MyCVApp({super.key});

  @override
  Widget build(BuildContext context) {
    // اتجاه النص من اليمين لليسار
    return Directionality(
      textDirection: TextDirection.rtl,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: kBg,
          appBar: AppBar(
            backgroundColor: kBabyPink,
            title: const Text(
              "السيرة الذاتية",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kPink,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // الرأس (الصورة + الاسم + المسمى)
                    Column(
                      children: const [
                        CircleAvatar(
                          radius: 55,
                          backgroundImage: NetworkImage(
                            // 🌸 صورة بنت مناسبة (ما تحتاجي ترفعي شي)
                            "https://cdn-icons-png.flaticon.com/512/706/706830.png",
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "أسماء السري",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: kDeepRose,
                          ),
                        ),
                        Text(
                          "طالبة تقنية معلومات",
                          style: TextStyle(fontSize: 16, color: kRose),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                    const Divider(thickness: 2, color: Colors.white70),

                    // معلومات التواصل
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "معلومات التواصل",
                            style: TextStyle(
                              color: kDeepRose,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.phone, color: kRose, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "3445768",
                                  style: TextStyle(color: kRose),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.email, color: kRose, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "asma.alseri@example.com",
                                  style: TextStyle(color: kRose),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 6),
                          Row(
                            children: [
                              Icon(Icons.location_on, color: kRose, size: 20),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "صنعاء، اليمن",
                                  style: TextStyle(color: kRose),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // نبذة مختصرة
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "نبذة مختصرة",
                            style: TextStyle(
                              color: kDeepRose,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "طالبة تقنية معلومات شغوفة بمجال البرمجة والتصميم، أسعى لتطوير مهاراتي في إنشاء التطبيقات وتحليل الأنظمة والعمل على مشاريع تقنية تساهم في تطوير المجتمع.",
                            style: TextStyle(color: kRose, height: 1.4),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // المهارات الأكاديمية / العلمية
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "المهارات الأكاديمية / العلمية",
                            style: TextStyle(
                              color: kDeepRose,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          bullet(
                            "تصميم قواعد البيانات باستخدام ERD ومفاهيم التطبيع.",
                          ),
                          bullet("تحليل المتطلبات ورسم مخططات UML."),
                          bullet("فهم أساسيات الشبكات وتقنيات الاتصال."),
                          bullet(
                            "كتابة تقارير أكاديمية وعروض تقديمية بطريقة احترافية.",
                          ),
                          bullet(
                            "معرفة عامة بمبادئ الذكاء الاصطناعي وهياكل البيانات.",
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // المهارات العملية / التقنية
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "المهارات العملية / التقنية",
                            style: TextStyle(
                              color: kDeepRose,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          bullet("تطوير تطبيقات Flutter وDart بواجهات عصرية."),
                          bullet("تصميم صفحات ويب متجاوبة باستخدام HTML وCSS."),
                          bullet("إدارة البيانات عبر MySQL وphpMyAdmin."),
                          bullet("استخدام Git وGitHub لإدارة المشاريع."),
                          bullet("حل المشكلات البرمجية وتنقيح الأخطاء."),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // المشاريع
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE4E1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "المشاريع",
                            style: TextStyle(
                              color: kDeepRose,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          bullet("نظام إدارة طلاب بسيط (Flutter + MySQL)."),
                          bullet("موقع ويب تعليمي باستخدام HTML وCSS."),
                          bullet("تطبيق سيرة ذاتية بتصميم وردي (هذا التطبيق)."),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
