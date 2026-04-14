import 'package:flutter/material.dart';
import 'package:flutter_app_myinfo/result_screen.dart';

void main() 
{
  runApp(QuestiPage());
}

class QuestiPage extends StatefulWidget 
{
  @override
  _QuestiPageState createState() => _QuestiPageState();
}

class _QuestiPageState extends State<QuestiPage> 
{
  int totalMarks = 0;
  String? Q1, Q2, Q3, Q4, Q5, Q6, Q7, Q8, Q9, Q10;

  void checkQuestions() {
    setState(() {
      totalMarks = 0;
      if (Q1 == "2") totalMarks++;
      if (Q2 == "1") totalMarks++;
      if (Q3 == "3") totalMarks++;
      if (Q4 == "2") totalMarks++;
      if (Q5 == "1") totalMarks++;
      if (Q6 == "1") totalMarks++;
      if (Q7 == "3") totalMarks++;
      if (Q8 == "2") totalMarks++;
      if (Q9 == "3") totalMarks++;
      if (Q10 == "1") totalMarks++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
            appBar: AppBar(
              toolbarHeight: 70,
              backgroundColor: Color.fromARGB(255, 15, 31, 7),
              centerTitle: true,
              title: Text(
                "Questions Screen",
                style: TextStyle(
                  fontFamily: 'Times New Roman',
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 255, 255, 255),
                ),
              ),
              elevation: 10,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(15)),
              ),
            ),
            body: Center(
              child: Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // السؤال 1
                        Text(
                          "1- ما هي الطاقة الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q1,
                              onChanged: (value) {
                                setState(() {
                                  Q1 = value;
                                });
                              },
                              child: Text("طاقة من الرياح",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q1,
                              onChanged: (value) {
                                setState(() {
                                  Q1 = value;
                                });
                              },
                              child: Text("طاقة من الشمس",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q1,
                              onChanged: (value) {
                                setState(() {
                                  Q1 = value;
                                });
                              },
                              child: Text("طاقة من الفحم",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 2
                        Text(
                          "2- ما فائدة الطاقة الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q2,
                              onChanged: (value) {
                                setState(() {
                                  Q2 = value;
                                });
                              },
                              child: Text("توفير كهرباء نظيفة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q2,
                              onChanged: (value) {
                                setState(() {
                                  Q2 = value;
                                });
                              },
                              child: Text("تزيد فواتير الكهرباء",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q2,
                              onChanged: (value) {
                                setState(() {
                                  Q2 = value;
                                });
                              },
                              child: Text("تلوث البيئة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 3
                        Text(
                          "3- كيف تحمي الطاقة الشمسية البيئة؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q3,
                              onChanged: (value) {
                                setState(() {
                                  Q3 = value;
                                });
                              },
                              child: Text("تزيد من التلوث",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q3,
                              onChanged: (value) {
                                setState(() {
                                  Q3 = value;
                                });
                              },
                              child: Text("تستخدم الوقود الأحفوري",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q3,
                              onChanged: (value) {
                                setState(() {
                                  Q3 = value;
                                });
                              },
                              child: Text("لا تلوث الهواء",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 4
                        Text(
                          "4- ما هي الألواح الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q4,
                              onChanged: (value) {
                                setState(() {
                                  Q4 = value;
                                });
                              },
                              child: Text("أجهزة تسخين المياه",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q4,
                              onChanged: (value) {
                                setState(() {
                                  Q4 = value;
                                });
                              },
                              child: Text("أجهزة تحول الشمس لكهرباء",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q4,
                              onChanged: (value) {
                                setState(() {
                                  Q4 = value;
                                });
                              },
                              child: Text("أجهزة تعمل بالفحم",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 5
                        Text(
                          "5- ما فائدة السخانات الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(

                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q5,
                              onChanged: (value) {
                                setState(() {
                                  Q5 = value;
                                });
                              },
                              child: Text("تسخين المياه بالشمس",
                                  style: TextStyle(fontSize: 14)),
                            ),

                            RadioMenuButton(
                              value: "2",
                              groupValue: Q5,
                              onChanged: (value) {
                                setState(() {
                                  Q5 = value;
                                });
                              },
                              child: Text("توليد الكهرباء مباشرة",
                                  style: TextStyle(fontSize: 14)),
                            ),

                            RadioMenuButton(
                              value: "3",
                              groupValue: Q5,
                              onChanged: (value) {
                                setState(() {
                                  Q5 = value;
                                });
                              },
                              child: Text("تلويث الهواء",
                                  style: TextStyle(fontSize: 14)),
                            ),

                          ],
                        ),

                        SizedBox(height: 20),

                        // السؤال 6
                        Text(
                          "6- كيف نخزن الطاقة الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q6,
                              onChanged: (value) {
                                setState(() {
                                  Q6 = value;
                                });
                              },
                              child: Text("باستخدام بطاريات خاصة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q6,
                              onChanged: (value) {
                                setState(() {
                                  Q6 = value;
                                });
                              },
                              child: Text("باستخدام الوقود الأحفوري",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q6,
                              onChanged: (value) {
                                setState(() {
                                  Q6 = value;
                                });
                              },
                              child: Text("لا يمكن تخزينها",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 7
                        Text(
                          "7- لماذا نستخدم أجهزة موفرة للطاقة؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q7,
                              onChanged: (value) {
                                setState(() {
                                  Q7 = value;
                                });
                              },
                              child: Text("لزيادة استهلاك الطاقة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q7,
                              onChanged: (value) {
                                setState(() {
                                  Q7 = value;
                                });
                              },
                              child: Text("لأنها غير فعالة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q7,
                              onChanged: (value) {
                                setState(() {
                                  Q7 = value;
                                });
                              },
                              child: Text("لتقليل استهلاك الطاقة",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 8
                        Text(
                          "8- ما دور الحكومات في الطاقة الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q8,
                              onChanged: (value) {
                                setState(() {
                                  Q8 = value;
                                });
                              },
                              child: Text("منع استخدام الطاقة الشمسية",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q8,
                              onChanged: (value) {
                                setState(() {
                                  Q8 = value;
                                });
                              },
                              child: Text("تقديم دعم مالي",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q8,
                              onChanged: (value) {
                                setState(() {
                                  Q8 = value;
                                });
                              },
                              child: Text("زيادة التلوث",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),

                        // السؤال 9
                        Text(
                          "9- كيف يساهم الأفراد في ترشيد الطاقة؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q9,
                              onChanged: (value) {
                                setState(() {
                                  Q9 = value;
                                });
                              },
                              child: Text("باستخدام الوقود التقليدي",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q9,
                              onChanged: (value) {
                                setState(() {
                                  Q9 = value;
                                });
                              },
                              child: Text(
                                "إهدار الكهرباء",
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q9,
                              onChanged: (value) {
                                setState(() {
                                  Q9 = value;
                                });
                              },
                              child: Text("تركيب ألواح شمسية",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        // السؤال 10
                        Text(
                          "10- ما تحديات الطاقة الشمسية؟",
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Column(
                          children: [
                            RadioMenuButton(
                              value: "1",
                              groupValue: Q10,
                              onChanged: (value) {
                                setState(() {
                                  Q10 = value;
                                });
                              },
                              child: Text("تكلفة تركيب عالية",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "2",
                              groupValue: Q10,
                              onChanged: (value) {
                                setState(() {
                                  Q10 = value;
                                });
                              },
                              child: Text("لا تحتاج لأشعة الشمس",
                                  style: TextStyle(fontSize: 14)),
                            ),
                            RadioMenuButton(
                              value: "3",
                              groupValue: Q10,
                              onChanged: (value) {
                                setState(() {
                                  Q10 = value;
                                });
                              },
                              child: Text("سهولة التركيب",
                                  style: TextStyle(fontSize: 14)),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FloatingActionButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              backgroundColor: Color.fromARGB(255, 15, 31, 7),
                              child: Text(
                                "BACK",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            FloatingActionButton(
                              onPressed: () {
                                checkQuestions();
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ResultPage(totalMarks: totalMarks),
                                  ),
                                );
                              },
                              backgroundColor: Color.fromARGB(255, 15, 31, 7),
                              child: Text(
                                "NEXT",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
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
            )));
  }
}
