import 'package:flutter/material.dart';
import 'package:instagram_ui/account.dart';
import 'package:instagram_ui/pages/home.dart';
import 'package:instagram_ui/pages/reels.dart';
import 'package:instagram_ui/pages/search.dart';
import 'package:instagram_ui/pages/shop.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // Nevigation around the bottom nav bar
  int _selectedIndex = 0;
  void _navigateBottomNacBar(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  // Different Pages to Nevigate to
  final List<Widget> _children =[
    UserName(),
    UserSearch(),
    UserReel(),
    UserShop(),
    UserAccount(),
    
    
    
    
    

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _children[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateBottomNacBar,
        type: BottomNavigationBarType.fixed,
        items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
         BottomNavigationBarItem(icon: Icon(Icons.search), label: 'search'),
         BottomNavigationBarItem(icon: Icon(Icons.video_call), label: 'reels'),
         BottomNavigationBarItem(icon: Icon(Icons.shop), label: 'shop'),
         BottomNavigationBarItem(icon: Icon(Icons.person), label: 'account'),
        ], 
      
      ),
    );
  }
}