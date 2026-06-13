import 'package:flutter/material.dart';
import 'button.dart';

void main() {
  runApp(MyApp());
}

// assets/songs/Myriam_Fares_Hatha_el_Helo.m4a
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // const MyApp({super.key});

  bool isPlaying = false;

  ElevatedButton myButton({String name = '', String label = ''}) {
    return ElevatedButton(
      onPressed: () {
        playMusic(name);
      },
      child: Text(label),
    );
  }


  @override
  void initState() {
    super.initState();

    player.onPlayerComplete.listen((event) {
      setState(() {
        isPlaying = false;
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {setState(() {
            
            if (isPlaying) {
              stopMusic();
            } else {
              resumeMusic();
            }
            isPlaying = !isPlaying;
          });
          },
          child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'اغاني على مودك',
            style: TextStyle(
              color: Colors.white,
              shadows: [
                Shadow(
                  color: Colors.indigo,
                  offset: Offset(0, 0),
                  blurRadius: 10,
                ),
              ],
            ),
          ),
          leading: Icon(Icons.music_note, color: Colors.white),
          elevation: 7,
          shadowColor: Colors.indigo,
          backgroundColor: Colors.indigo[300],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),

            child: Column(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                newButton(
                  'هذا الحلو',
                  '03:45',
                  'songs/Myriam_Fares_Hatha_el_Helo.m4a',
                ),

                newButton('دس باسيتو', '03:45', 'songs/Daddy Yankee.m4a'),

                newButton('نينانو', '02:52', 'songs/NINAO.m4a'),

                newButton(
                  'بشارة خير',
                  '03:47',
                  'songs/Hussain_Al_Jassmi_Boshre.m4a',
                ),
                newButton(
                  'كاست لافي',
                  '03:59',
                  'songs/Khaled - C est La Vie.m4a',
                ),

                newButton('وكا وكا', '03:30', 'songs/Shakira_Waka_Waka.m4a'),

                newButton('ريد ون', '03:45', 'songs/RedOne.m4a'),

                newButton('الكسندر', '03:13', 'songs/Alexander.m4a'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
