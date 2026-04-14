import 'package:flutter/material.dart';
import 'package:flutter_app_myinfo/paragraph_screen.dart';
import 'package:flutter_app_myinfo/questions_screen.dart';
import 'package:flutter_app_myinfo/video_Screen.dart';
import 'package:just_audio/just_audio.dart';

class ResultPage extends StatefulWidget
{
  final int totalMarks;

  ResultPage({required this.totalMarks});

  @override
  _ResultPageState createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _playResultSound();
  }

  Future<void> _playResultSound() async {
    String soundPath =
        widget.totalMarks >= 5 ? 'Audios/MarksP.mp3' : 'Audios/MarksF.mp3';

    try {
      await _audioPlayer.setAsset(soundPath);
      await _audioPlayer.play();
    } catch (e) {
      print("خطأ في تشغيل الصوت: $e");
    }
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        backgroundColor: Color.fromARGB(255, 15, 31, 7),
        centerTitle: true,
        title: Text(
          "Result Screen",
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(15)),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration:
                  BoxDecoration(color: Color.fromARGB(255, 255, 255, 255)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("images/Logo.png", width: 80, height: 80),
                  SizedBox(height: 10),
                  Text(
                    "القائمة الرئيسية",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.text_snippet_outlined),
              title: Text("Paragraph Screen"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ParagraphApp()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.video_call),
              title: Text("Video Screen"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => VideoApp()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.exit_to_app),
              title: Text("Questions Screen"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => QuestiPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/Logo.png", width: 130, height: 130),
            SizedBox(height: 30),
            Image.asset(
              widget.totalMarks >= 5 ? 'images/Pass.png' : 'images/Fail.png',
              width: 150,
              height: 150,
            ),
            SizedBox(height: 20),
            Text(
              widget.totalMarks >= 5 ? "ناجح 🎉" : "راسب 😢",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: widget.totalMarks >= 5 ? Colors.green : Colors.red,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "العلامة الكلية: ${widget.totalMarks} / 10",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => QuestiPage()),
                );
              },
              backgroundColor: Color.fromARGB(255, 15, 31, 7),
              child: Text(
                "Back",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
