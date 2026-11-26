
import 'package:flutter/material.dart';
import 'package:flutter_project1/screens/home_page.dart';
import 'package:flutter_project1/screens/portfolio_page.dart';

class RootPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  List<Widget> pages=[HomePage(),Center(child: Text('Market'),),PortfolioPage(),Center(child: Text('Market'),)];
int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar:
      
       BottomNavigationBar(
        
        type: BottomNavigationBarType.fixed,
        
        backgroundColor: Colors.black,
        currentIndex: selectedIndex,
        onTap: (index){
          setState(() {
            selectedIndex=index;
          });
        },

        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        items: [
          
        BottomNavigationBarItem(icon: Icon(Icons.show_chart),label: 'Trading'),
        BottomNavigationBarItem(icon: Icon(Icons.candlestick_chart),label: 'Market'),
        BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline),label: 'Portfolio'),
        BottomNavigationBarItem(icon: Icon(Icons.settings_accessibility_outlined),label: 'Settings'),
      ]),
    );
  }
}