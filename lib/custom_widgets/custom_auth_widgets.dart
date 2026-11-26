// import 'package:flutter/material.dart';

// class CustomAuthButtons extends StatelessWidget {
//   final bool isgoogle;
//   const CustomAuthButtons({super.key, required this.isgoogle});

//   @override
//   Widget build(BuildContext context) {
//     return 
//     Scaffold(
//       body: Container(
//         padding: EdgeInsets.all(10),
//         height: 50,
//         width: double.infinity,
//         decoration: BoxDecoration(
//           color: isgoogle == true? Colors.black : const Color.fromARGB(255, 50, 50, 50),
//           borderRadius: BorderRadius.circular(20),
//           border: Border.all(width: 1,color: Colors.grey),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           spacing: 20,
          
//           children: [
//             Image(
//               height: 25,
//               image: AssetImage(isgoogle==true
//             ? 'assets/icon_images/google (1).png' 
//             : 'assets/icon_images/apple (1).png',)),
//             Text(isgoogle==true
//             ? 'Sign in with Google' 
//             : 'Sign in with Apple',
//             style: TextStyle(
//               color: Colors.white,
//               // fontSize: 12,
//               // fontWeight: FontWeight.w600 
//             ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class CustomSocialLoginButtons extends StatelessWidget {
  bool isgoogle=true;
   CustomSocialLoginButtons({
    super.key, required this.isgoogle
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,color: Colors.grey
        ),
        borderRadius: BorderRadius.circular(20),
        color: isgoogle==true
        ? Colors.black
        :const Color.fromARGB(255, 35, 35, 35)
      ),
      child: Row(
        spacing: 20,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(image: AssetImage(isgoogle==true
          ? 'assets/icon_images/google (1).png'
          : 'assets/icon_images/apple (2).png'),
          height: 25,),
          
          Text(isgoogle==true
          ?'Sign up with google'
          : 'Sign up with Apple',
          style: TextStyle(color: Colors.white),
          )
        ],
      ),
    );
  }
}
class TitleSection extends StatelessWidget {
  final String title;
 
  const TitleSection({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return 
        Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,style: TextStyle(color: Colors.white,fontSize: 26,fontWeight: FontWeight.bold),),
                Text('View all >',style: TextStyle(color: Colors.grey,fontSize: 16,fontWeight: FontWeight.w400),)
              ],
            );}}
  
// class TitleSection extends StatelessWidget {
//   final String title;
 
//   const TitleSection({super.key, required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body:   Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(title,style: TextStyle(color: Colors.white,fontSize: 26,fontWeight: FontWeight.bold),),
//                 Text('View all >',style: TextStyle(color: Colors.grey,fontSize: 16,fontWeight: FontWeight.w400),)
//               ],
//             ),
//     );
//   }
// }
class SubTitleSection extends StatelessWidget {
  final String title;
  final String endtitle;
 
  const SubTitleSection({super.key, required this.title, required this.endtitle});

  @override
  Widget build(BuildContext context) {
    return 
        Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,style: TextStyle(color: Colors.grey,fontSize: 16,fontWeight: FontWeight.w300),),
                Text(endtitle,style: TextStyle(color: Colors.grey,fontSize: 16,fontWeight: FontWeight.w300),)
              ],
            );
    
  }
}
class StockLogos extends StatelessWidget {
  final String logos;
  const StockLogos({super.key, required this.logos});

  @override
  Widget build(BuildContext context) {
     
    return Container(
      padding: EdgeInsets.all(10),
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 75, 75, 75),
        shape: BoxShape.circle
      ),
      child: Image(image: AssetImage(logos,),
      
      fit: BoxFit.cover,)
      
    );
  }
}
class StockIcons extends StatelessWidget {
  final IconData stockIcons;
  const StockIcons({super.key, required this.stockIcons});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      height: 60,
      width: 60,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 75, 75, 75),
        shape: BoxShape.circle
      ),
      child: Icon(stockIcons,color: Colors.white,)
      
      
      
    );;
  }
}