import 'package:flutter/material.dart';
import 'package:islami/features/hadeth/hadeth.dart';
import 'package:islami/features/quran/quran.dart';
import 'package:islami/features/radio/radio.dart';
import 'package:islami/features/sebha/sebha.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  static const String routename = 'Home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedtap = 0;

  List<Widget> taps = [Quran(), Hadeth(), TasbehTab(), RadioTap()];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/homePage.png'),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('إسلامي')),
        body: taps[selectedtap],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedtap,
          onTap: (index) {
            setState(() {
              selectedtap = index;
            });
          },
          items: [
            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).primaryColor,
              icon: ImageIcon(AssetImage('assets/images/icon_quran.png')),
              label: 'القرآن',
            ),

            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).primaryColor,
              icon: ImageIcon(AssetImage('assets/images/icon_hadeth.png')),
              label: 'الأحاديث',
            ),
            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).primaryColor,
              icon: ImageIcon(AssetImage('assets/images/icon_sebha.png')),
              label: 'التسبيح',
            ),
            BottomNavigationBarItem(
              backgroundColor: Theme.of(context).primaryColor,
              icon: ImageIcon(AssetImage('assets/images/icon_radio.png')),
              label: 'الراديو',
            ),
          ],
        ),
      ),
    );
  }
}
