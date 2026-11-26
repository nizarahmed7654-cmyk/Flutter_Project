import 'package:flutter/material.dart';
import 'package:flutter_project1/custom_widgets/custom_auth_widgets.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Color lightDark=const Color.fromARGB(255, 36, 36, 36);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 15,vertical: 15),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 15,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 8,
              children: [
                Container(
                  height: 50,
                  width: 50,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    
                    border: Border.all(color: lightDark,width: 1),
                    shape: BoxShape.circle
                    
                  ),
                  child: Image(image: AssetImage('assets/icon_images/profile.png')),
                ),
                Expanded(
                  child: Container(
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
                ),
              Container(
                  height: 50,
                  width: 50,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: lightDark,
                    border: Border.all(color: lightDark,width: 1),
                    shape: BoxShape.circle
                    
                  ),
                  child: Icon(Icons.notifications_active_outlined,color: Colors.white,),
                ),
              ],
            ),
            TitleSection(title: 'Trending Now'),
            
            Container(
              height: 200,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12)
              ),
              child: Image(image: AssetImage('assets/sample_images/Tesla.png'),
              fit: BoxFit.cover,
              ),
            ),
            Container(
              height: 120,
              width: double.infinity,
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [
                 
                  Colors.orange,
                  Colors.red,
                  Colors.brown
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight
                ),
                borderRadius: BorderRadius.circular(12)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text('InvestPro Premium',style: TextStyle(color: Colors.white,fontSize: 22,fontWeight: FontWeight.bold),)),
                      Expanded(child: Text('Unlocking the secret\nto successfull trading',style: TextStyle(color: Colors.white,fontSize: 14,fontWeight: FontWeight.bold),)),
                      
                    ],
                  ),
                  Align(
                        alignment: AlignmentGeometry.bottomRight,
                        
                        child: Container(
                          
                          height: 35,
                          width: 80,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(12)
                          ),
                          child: Center(child: Text('Get Now',style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),)),
                        ),
                      )
                ],
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Text('Latest Transactions',style: TextStyle(color: Colors.white,fontSize: 26,fontWeight: FontWeight.bold),),
            //     Text('View all >',style: TextStyle(color: Colors.grey,fontSize: 16,fontWeight: FontWeight.w400),)
            //   ],
            // ),
            TitleSection(title: 'Latest Transactions'),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: lightDark,
                borderRadius: BorderRadius.circular(12)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StockLogos(logos: 'assets/icon_images/amazon.png'),
                      Column(
                        spacing: 3,
                        children: [
                          Text('Amazon',style: TextStyle(color: Colors.white,fontSize: 16, fontWeight: FontWeight.bold),),
                          Text('Buy',style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400),),
                          ],
                      ),
                      SizedBox(width: 50,),
                      Column(
                        spacing: 3,
                        children: [
                          Text('-160 USD',style: TextStyle(color: Colors.red,fontSize: 18, fontWeight: FontWeight.w400),),
                          Text('17 Dec,9:00AM',style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400),),
                        ],
                      ),
                      
                    ],
                  ),
                  Divider(),
                  Row(
                    spacing: 10,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      StockLogos(logos: 'assets/icon_images/apple (2).png'),
                      Column(
                        spacing: 3,
                        children: [
                          Text('Apple',style: TextStyle(color: Colors.white,fontSize: 16, fontWeight: FontWeight.bold),),
                          Text('Buy',style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400),),
                          ],
                      ),
                      SizedBox(width: 50,),
                      Column(
                        spacing: 3,
                        children: [
                          Text('+205 USD',style: TextStyle(color: Colors.green,fontSize: 18, fontWeight: FontWeight.w400),),
                          Text('20 Dec,6:35PM',style: TextStyle(color: Colors.grey,fontWeight: FontWeight.w400),),
                        ],
                      ),
                      
                    ],
                  ),
                  Divider()
                ],
              ),
            ),
           
          ],
        ),
      ),
      )
      ),
    );
  }
}