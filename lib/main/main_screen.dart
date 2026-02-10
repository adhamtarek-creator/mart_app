import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mart_app/core/constants/Appassets.dart';
import 'package:mart_app/core/methods/nevigations.dart';
import 'package:mart_app/core/styles/AppColors.dart';
import 'package:mart_app/core/styles/textstyles.dart';
import 'package:mart_app/featues/pages/home.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;

  List<Widget> screens = [
Home(),
    Center(child: Text("Cart")),
    Center(child: Text("Fav")),
    Center(child: Text("Search")),
    Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     

      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Appcolors.primarycolor,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: Textstyles.subtitle,
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: (Image.asset(Appassets.home)),
            activeIcon: (Image.asset(
              Appassets.home,
              color: Appcolors.primarycolor,
            )),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: (Image.asset(Appassets.cart, color: Colors.black)),
            activeIcon: (Image.asset(
              Appassets.cart,
              color: Appcolors.primarycolor,
            )),
            label: "cart",
          ),

          BottomNavigationBarItem(
            icon: (Image.asset(Appassets.favourites)),
            activeIcon: (Image.asset(
              Appassets.favourites,
              color: Appcolors.primarycolor,
            )),
            label: "favourite",
          ),

          BottomNavigationBarItem(
            icon: (SvgPicture.asset(Appassets.search)),
            activeIcon: (SvgPicture.asset(
              Appassets.search,
              color: Appcolors.primarycolor,
            )),
            label: "search",
          ),

          BottomNavigationBarItem(
            icon: (Image.asset(Appassets.profile)),
            activeIcon: (Image.asset(
              Appassets.profile,
              color: Appcolors.primarycolor,
            )),
            label: "profile",
          ),
        ],
      ),
    );
  }
}
