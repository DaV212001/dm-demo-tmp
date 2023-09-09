import 'package:e_commerce/screens/Category.dart';
import 'package:e_commerce/screens/Login%20Pages/initial_login.dart';
import 'package:e_commerce/screens/cart_page.dart';
import 'package:e_commerce/screens/home.dart';
import 'package:flutter/material.dart';
class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}
// Fragment like nav bar
class _NavBarState extends State<NavBar> {
  int _currentIndex=0;
  final tabs=[
    Home(),//Home Page
    Category(),//Category Page
    Cart_Page(),//Cart Page
    Initial_Login()//Login Page
  ];
//
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        home: Scaffold(
          body: tabs[_currentIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            items: [
              BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'home',
                  backgroundColor: Colors.blueGrey
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.category),
                  label: 'category',
                  backgroundColor: Colors.blueGrey
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.shopping_cart),
                  label: 'cart',
                  backgroundColor: Colors.blueGrey
              ),
              BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'profile',
                  backgroundColor: Colors.blueGrey
              )

            ],
            onTap: (index){
              setState((){
                _currentIndex = index;
              });
              switch(index){
                case 0: Navigator.pushNamed(context, "/");break;
              }
            },
          ),
        )

    );
  }
}
