import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class QuranDetails extends StatefulWidget {
  static const String routname = 'QuranDetails';
  const QuranDetails({super.key});

  @override
  State<QuranDetails> createState() => _QuranDetailsState();
}

class _QuranDetailsState extends State<QuranDetails> {
  @override
  Widget build(BuildContext context) {
    QuranDetailsArgs args =
        ModalRoute.of(context)?.settings.arguments as QuranDetailsArgs;

    if (verses.isEmpty) {
      getFileData(args.index);
    }

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/homePage.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: Text('إسلامي')),
        body: Card(
          margin: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              Text(
                'سورة ${args.title}',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 25),
              ),
              Divider(),
              verses.isEmpty
                  ? Center(child: CircularProgressIndicator())
                  : Expanded(
                      child: ListView.builder(
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              verses[0],
                              textDirection: TextDirection.rtl,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          );
                        },
                        itemCount: verses.length,
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  List<String> verses = [];

  void getFileData(int index) async {
    String quranData = await rootBundle.loadString(
      'assets/files/${index + 1}.txt',
    );

    List<String> lines = quranData.split('\n');

    String fullSura = '';
    for (int i = 0; i < lines.length; i++) {
      fullSura += '${lines[i]}﴿${i + 1}﴾ ';
    }

    verses = [fullSura];
    setState(() {});
  }
}

class QuranDetailsArgs {
  String title;
  int index;
  QuranDetailsArgs({required this.index, required this.title});
}
