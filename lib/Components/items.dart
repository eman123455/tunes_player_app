import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tunes_player_app/Models/item_Model.dart';

class tuneItem extends StatelessWidget {
  tuneItem({required this.tuneModel});
  ItemModel tuneModel;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          tuneModel.playSound();
        },
        child: Container(
          decoration: BoxDecoration(color: tuneModel.color),
          // height: 110,
        ),
      ),
    );
  }
}
