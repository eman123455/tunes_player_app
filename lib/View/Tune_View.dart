import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:tunes_player_app/Components/items.dart';
import 'package:tunes_player_app/Models/item_Model.dart';

class TuneView extends StatelessWidget {
  TuneView({super.key});
  List<ItemModel> Models = [
    ItemModel(songPath: "note1.wav", color: Color(0xffFE4039)),
    ItemModel(songPath: "note2.wav", color: Color(0xffFD982B)),
    ItemModel(songPath: "note3.wav", color: Color(0xffFDEB57)),
    ItemModel(songPath: "note4.wav", color: Color(0xff33AF57)),
    ItemModel(songPath: "note5.wav", color: Color(0xff009587)),
    ItemModel(songPath: "note6.wav", color: Color(0xff0097ED)),
    ItemModel(songPath: "note7.wav", color: Color(0xff672070)),
  ];
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          title: const Center(
              child: Text(
            "Flutter Tune",
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
            ),
          )),
          backgroundColor: Color(0xff243139),
        ),

        //body
        body: Column(
          // children: getitemList(Models),
          children: Models.map((e)=>tuneItem(tuneModel: e)).toList(),
        ),
      ),
    );
  }
}

List<Widget> getitemList(List<ItemModel> Model) {
  List<Widget> ViewList = [];
  for (var item in Model) {
    ViewList.add(tuneItem(tuneModel: item));

  }
    return ViewList;

}
