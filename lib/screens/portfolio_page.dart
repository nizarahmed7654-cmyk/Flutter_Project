import 'package:flutter/material.dart';
import 'package:flutter_project1/custom_widgets/custom_auth_widgets.dart';

class PortfolioPage extends StatefulWidget {
  const new({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
   Color lightDark=const Color.fromARGB(255, 36, 36, 36);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: Padding(padding: EdgeInsetsGeometry.all(15),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: lightDark,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        spacing: 10,
                        children: [
                          Icon(Icons.search_outlined,color: Colors.white,size: 30,),
                          Text('Search',style: TextStyle(color: Colors.white,fontSize: 18),)
                        ],
                      ),
                    ),
                  ),
                  TitleSection(title: 'My Portfolio'),
                  Row(
                    spacing: 6,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Container(
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 4,
                            children: [
                              StockIcons(stockIcons: Icons.add_circle_outline),
                              Text('Buy',style: TextStyle(color: Colors.white,),)
                            ],
                          ),
                        ),
                      )),
                      Expanded(child: Container(
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 4,
                            children: [
                              StockIcons(stockIcons: Icons.history_outlined),
                              Text('Orders',style: TextStyle(color: Colors.white,),)
                            ],
                          ),
                        ),
                      )),
                      Expanded(child: Container(
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 4,
                            children: [
                              StockIcons(stockIcons: Icons.pie_chart),
                              Text('Analytics',style: TextStyle(color: Colors.white,),)
                            ],
                          ),
                        ),
                      ))
                    ],
                  ),
                  SubTitleSection(title: 'Stocks', endtitle: '\$ 12,555'),
                  Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 2,
                          children: [
                            StockIcons(stockIcons: Icons.attach_money),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 2,
                              children: [
                                Text('Bitcoin',style: TextStyle(color: Colors.white,),),
                                Text('+1,877',style: TextStyle(color: Colors.green,),),
                              ],
                            ),
                            SizedBox(width: 50,),
                            Icon(Icons.more_vert,color: Colors.white,)
                          ],
                        ),
                      ),
                  Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 2,
                          children: [
                            StockIcons(stockIcons: Icons.bar_chart),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 2,
                              children: [
                                Text('Investment',style: TextStyle(color: Colors.white,),),
                                Text('+1,877',style: TextStyle(color: Colors.green,),),
                              ],
                            ),
                            SizedBox(width: 50,),
                            Icon(Icons.more_vert,color: Colors.white,)
                          ],
                        ),
                      ),
                      SubTitleSection(title: 'Funds', endtitle: '\$1,660'),
                       Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 2,
                          children: [
                            StockIcons(stockIcons: Icons.bar_chart),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 2,
                              children: [
                                Text('Investment',style: TextStyle(color: Colors.white,),),
                                Text('+1,877',style: TextStyle(color: Colors.green,),),
                              ],
                            ),
                            SizedBox(width: 50,),
                            Icon(Icons.more_vert,color: Colors.white,)
                          ],
                        ),
                      ), Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 2,
                          children: [
                            StockIcons(stockIcons: Icons.bar_chart),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 2,
                              children: [
                                Text('Investment',style: TextStyle(color: Colors.white,),),
                                Text('+1,877',style: TextStyle(color: Colors.green,),),
                              ],
                            ),
                            SizedBox(width: 50,),
                            Icon(Icons.more_vert,color: Colors.white,)
                          ],
                        ),
                      ), Container(
                        height: 80,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: lightDark,
                          borderRadius: BorderRadius.circular(10)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          spacing: 2,
                          children: [
                            StockIcons(stockIcons: Icons.bar_chart),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              spacing: 2,
                              children: [
                                Text('Investment',style: TextStyle(color: Colors.white,),),
                                Text('+1,877',style: TextStyle(color: Colors.green,),),
                              ],
                            ),
                            SizedBox(width: 50,),
                            Icon(Icons.more_vert,color: Colors.white,)
                          ],
                        ),
                      ),
                  ],
        ),
      ),
      ),
      
      ),
    );
  }
}