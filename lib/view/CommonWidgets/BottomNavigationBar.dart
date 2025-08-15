import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get_grocery/view/Cart/CartScreen.dart';
import 'package:get_grocery/view/CategoryScreen/CategoryScreen.dart';
import 'package:get_grocery/view/FavouriteScreen/FavouriteScreen.dart';
import 'package:get_grocery/view/SearchScreen/SearchScreen.dart';
import 'package:get_grocery/view/SettingScreen/SettingScreen.dart';
class MyNavigationBar extends StatefulWidget {

  const MyNavigationBar({super.key});

  @override
  State<MyNavigationBar> createState() => _MyNavigationBarState();
}

class _MyNavigationBarState extends State<MyNavigationBar> {

  int index = 0;
  final List Screens = [
    CategoryScreen(),
    CartScreen(),
    FavouriteScreen(),
    SettingScreen(),
  ];
  final items = <Widget>[
    Icon(Icons.home_filled, size: 30,),
    Icon(Icons.search, size: 30,),
    Icon(Icons.favorite, size: 30,),
    Icon(Icons.settings, size: 30,),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Screens[index] ,
      bottomNavigationBar:Theme(data: Theme.of(context).copyWith(
        iconTheme:IconThemeData(color: Colors.white),
      ),
        child: CurvedNavigationBar(items: items,
          color: Color(0xFF5EC401),
          backgroundColor: Colors.transparent,
          buttonBackgroundColor: Color(0xFF5EC401),
          height: 60,
          animationCurve: Curves.easeInOut,
          animationDuration: Duration(milliseconds: 300),
          onTap: (selectedIndex)=> setState(()=> index = selectedIndex),
        ),
      ),
    );

  }
}
