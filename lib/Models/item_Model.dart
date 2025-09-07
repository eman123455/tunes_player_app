import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class ItemModel {
  String songPath;
  Color color;
  ItemModel({ required this.songPath,required this.color});

  void playSound(){
    final player = AudioPlayer();
          player.play(AssetSource(songPath));
  }
}
