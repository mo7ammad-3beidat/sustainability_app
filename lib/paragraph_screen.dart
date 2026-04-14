import 'package:flutter/material.dart';
import 'package:flutter_app_myinfo/video_screen.dart';

void main() {
  runApp(ParagraphApp());
}

class ParagraphApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp
    (
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          toolbarHeight: 70,
          backgroundColor: Color.fromARGB(255, 15, 31, 7),
          centerTitle: true,
          title: Text(
            "🌞 الطاقة الشمسية: طاقة المستقبل 🌞",
            style: TextStyle(
              fontFamily: 'Times New Roman',
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 255, 255, 255),
            ),
          ),
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
          ),
        ),
        body: Container(
          color: Colors.white,
          padding: EdgeInsets.all(10),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 6.0,
                          offset: Offset(5.0, 5.0),
                          color: Color.fromARGB(255, 15, 31, 7),
                          spreadRadius: 2.0,
                        ),
                      ],
                      color: Color.fromARGB(255, 15, 31, 7),
                    ),
                    padding: EdgeInsets.all(15),
                    alignment: Alignment.center,
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: MediaQuery.of(context).size.height * 0.5,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '🌿 الطاقة الشمسية؟',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '1. صديقة للبيئة: لا تلوث الهواء أو الماء، وتساعد في تقليل التغير المناخي.\n'
                            '2. متجددة: الشمس ستظل موجودة دائمًا، على عكس الوقود الأحفوري الذي سينفد يومًا ما.\n'
                            '3. توفير المال: بعد تركيب الألواح الشمسية، ستوفر فواتير الكهرباء بشكل كبير.\n'
                            '4. استقلالية: يمكنك الاعتماد على نفسك في توليد الطاقة، خاصة في الأماكن البعيدة عن الشبكة الكهربائية.',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 255, 255)),
                          ),
                          SizedBox(height: 20),
                          Text(
                            '💡 كيف نستخدم الطاقة الشمسية بذكاء؟',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '1. الألواح الشمسية: يمكن تركيبها على أسطح المنازل لتوليد الكهرباء.\n'
                            '2. السخانات الشمسية: بدلًا من استخدام الكهرباء أو الغاز، يمكن تسخين المياه بالطاقة الشمسية.\n'
                            '3. تخزين الطاقة: باستخدام بطاريات خاصة، يمكن تخزين الطاقة الزائدة لاستخدامها ليلًا أو في الأيام الغائمة.\n'
                            '4. أجهزة موفرة للطاقة: استخدم مصابيح LED وأجهزة كهربائية ذات كفاءة عالية لتقليل استهلاك الطاقة.\n'
                            '5. التوعية: شارك مع أسرتك وأصدقائك فوائد الطاقة الشمسية وشجعهم على استخدامها.',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 255, 255)),
                          ),
                          SizedBox(height: 20),
                          Text(
                            '🏛️ دور الحكومات والمجتمعات:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '- دعم مالي: تقديم قروض أو تخفيضات ضريبية لتشجيع تركيب أنظمة الطاقة الشمسية.\n'
                            '- تشريعات: سن قوانين تسهل استخدام الطاقة الشمسية.\n'
                            '- بحث وتطوير: تحسين تكنولوجيا الطاقة الشمسية لجعلها أكثر كفاءة.',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 255, 255)),
                          ),
                          SizedBox(height: 20),
                          Text(
                            '🌎 ختامًا:',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            'الطاقة الشمسية هي مفتاح لمستقبل أفضل. باستخدامها، نحافظ على البيئة ونوفر طاقة نظيفة للأجيال القادمة. فلنبدأ اليوم في تبني الطاقة الشمسية ونكون جزءًا من التغيير الإيجابي!',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 255, 255, 255)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => VideoApp()),
            );
          },
          backgroundColor: Color.fromARGB(255, 15, 31, 7),
          child: 
          Text(
            "NEXT",
            style: TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
