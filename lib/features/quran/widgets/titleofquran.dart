import 'package:flutter/material.dart';
import 'package:islami/features/quran/quran_details.dart';

// ignore: must_be_immutable
class TitleOfQuran extends StatelessWidget {
  String title;
  int index;
  TitleOfQuran(this.title, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pushNamed(
          QuranDetails.routname,
          arguments: QuranDetailsArgs(index: index, title: title),
        );
      },
      child: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.all(6),
        child: Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}
