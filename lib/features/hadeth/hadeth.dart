import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/features/hadeth/hadeathModel.dart';

class Hadeth extends StatefulWidget {
  const Hadeth({super.key});

  @override
  State<Hadeth> createState() => _HadethState();
}

class _HadethState extends State<Hadeth> {
  List<Hadeathmodel> allHadeath = [];

  @override
  void initState() {
    super.initState();
    loadHadeathFile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: Image.asset('assets/images/hadeth_logo.png'),
          ),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.symmetric(
                horizontal: BorderSide(
                  color: Theme.of(context).primaryColor,
                  width: 2,
                ),
              ),
            ),
            child: const Text(
              'الأحاديث',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            flex: 3,
            child: allHadeath.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 20,
                          ),
                          allHadeath[index].titleOfHadeath,
                          textAlign: TextAlign.center,
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Divider(),
                    itemCount: allHadeath.length,
                  ),
          ),
        ],
      ),
    );
  }

  void loadHadeathFile() async {
    String fileContent = await rootBundle.loadString(
      'assets/files/ahadeth.txt',
    );

    List<String> hadeathContent = fileContent.trim().split('#');

    for (int i = 0; i < hadeathContent.length; i++) {
      String singleHadeath = hadeathContent[i].trim();

      List<String> hadeathLines = singleHadeath.split('\n');

      String titleOfHadeath = hadeathLines[0];
      hadeathLines.removeAt(0);

      String contentOfHadeath = hadeathLines.join('\n');

      allHadeath.add(Hadeathmodel(titleOfHadeath, contentOfHadeath));
    }

    setState(() {});
  }
}
