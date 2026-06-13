import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

final player = AudioPlayer();
void playMusic(String name) {
  player.play(AssetSource(name));
}

void stopMusic() {
  player.pause();
}

void resumeMusic() {
  player.resume();
}

ElevatedButton newButton(String musicname, String songer, String path) {
  return ElevatedButton(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(Colors.indigo[400]),
      elevation: WidgetStatePropertyAll(15),
      shadowColor: WidgetStatePropertyAll(Colors.black),
    ),
    onPressed: () {
      playMusic(path);
    },
    child: ListTile(
      title: Text(
        musicname,
        style: TextStyle(
          color: Colors.black,
          shadows: [
            Shadow(color: Colors.black12, offset: Offset(0, 0), blurRadius: 10),
          ],
        ),
      ),
      subtitle: Text(
        songer,
        style: TextStyle(
          color: Colors.black,
          shadows: [
            Shadow(color: Colors.black12, offset: Offset(0, 0), blurRadius: 10),
          ],
        ),
      ),
      leading: Icon(Icons.multitrack_audio_sharp, color: Colors.black),
      trailing: TextButton.icon(
        label: Icon(Icons.more_horiz_outlined, color: Colors.black),
        onPressed: () {},
      ),
    ),
  );
}
