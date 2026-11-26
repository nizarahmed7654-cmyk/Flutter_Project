import 'package:flutter/material.dart';
import 'package:flutter_project1/custom_widgets/custom_auth_widgets.dart';
import 'package:flutter_project1/screens/home_page.dart';
import 'package:flutter_project1/screens/login_page.dart';
import 'package:flutter_project1/screens/root_page.dart';


class SignupPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
var signupkey=GlobalKey<FormState>();
var emailController=TextEditingController();
var passwordController=TextEditingController();
var confirmPasswordController=TextEditingController();

  bool isObscure=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(child: Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 10,vertical: 15),
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Center(
          child: Form(
            key: signupkey,
            child: Column(
              spacing: 6,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Create account',style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold,color: Colors.white),),
                Text('You will get 7 days free trial on creating new account.\n          Make sure you use correct informations',
                style: TextStyle(fontSize: 16,fontWeight: FontWeight.w400,color: Colors.grey),),
                SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white
                            ),
                            onPressed: (){},
                           child: Text('Sign up',style: TextStyle(
                            
                            fontSize: 12,
                            fontWeight:FontWeight.w600
                            ),)),
                        ),
                        Container(
                          height: 2,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.orange
                          ),
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          height: 40,
                          width: 100,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            
                          ),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              foregroundColor: Colors.white
                            ),
                            onPressed: (){
                              setState(() {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => LoginPage(),));
                              });
                            },
                           child: Text('Login',style: TextStyle(
                            
                            fontSize: 12,
                            fontWeight:FontWeight.w600
                            ),)),
                        ),
                        // Container(
                        //   height: 2,
                        //   width: 100,
                        //   decoration: BoxDecoration(
                        //     color: Colors.orange
                        //   ),
                        // )
                      ],
                    )
                  ],
                ),
                SizedBox(height: 8,),
              //  CustomSocialLoginButtons(color: Colors.black, image: 'assets/icon_images/google (1).png' , buttonText: 'Signup with google'),
              CustomSocialLoginButtons(isgoogle: true),
                SizedBox(height: 8,),
                CustomSocialLoginButtons(isgoogle: false),
                SizedBox(height: 8,),
               Row(
                spacing: 5,
                children: [
                  Expanded(child: Divider()),
                  Text('or better yet',style: TextStyle(color: Colors.grey),),
                  Expanded(child: Divider()),
                ],
               ),
               SizedBox(height: 8,),
               TextFormField(
                controller: emailController,
                validator: (value) {
                  if(value!.isEmpty){
                            return "Enter Email to continue";
                          }
                          else if(!value.contains('@')){
                            return "Email must contain @";
                          }
                          else if(!value.contains('.com')){
                            return "Email must contain .com";
                          }
                },
                style: TextStyle(
                  color: Colors.white
                ),
                decoration:InputDecoration(
                
                 hintStyle: TextStyle(color: Colors.grey),
                  
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    ),
                    
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.red,
                      width: 2.0,
                    ),
                  ),
                   prefixIcon: Icon(Icons.email_outlined),
                 hintText: 'Email',
            ),
            
            
               ),
               SizedBox(height: 8,),
               TextFormField(
                controller: passwordController,
                validator: (value) {
                   if(value!.isEmpty){
                          return "Enter password to continue";
                        }
                        else if(value.length<8){
                          return "Password must be atleast 8 characters long";
                        }
                        else if(!RegExp(r'[0-9]').hasMatch(value)){
                          return "Password must contain atleast one number";
                        }
                },
                style: TextStyle(
                  color: Colors.white
                ),
                obscureText: isObscure,
                decoration:InputDecoration(
                
                 hintStyle: TextStyle(color: Colors.grey),
                  
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    ),
                    
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.red,
                      width: 2.0,
                    ),
                  ),
                  
                   prefixIcon: Icon(Icons.lock_outline),
                   suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isObscure=!isObscure;
                    });
                   }, icon: Icon(isObscure == true
                   ? Icons.visibility_off_outlined
                   :Icons.visibility)
                   ),
                 hintText: 'Password',
            ),
            
            
               ),
               SizedBox(height: 8,),
               TextFormField(
                controller: confirmPasswordController,
                validator: (value) {
                  if(passwordController.text!=confirmPasswordController.text){
                    return 'Passwords do not math';
                  }
                  else if(value!.isEmpty){
                          return "Enter password to continue";
                        }
                        else if(value.length<8){
                          return "Password must be atleast 8 characters long";
                        }
                        else if(!RegExp(r'[0-9]').hasMatch(value)){
                          return "Password must contain atleast one number";
                        }
                },
                style: TextStyle(
                  color: Colors.white
                ),
                obscureText: isObscure,
                decoration:InputDecoration(
                
                 hintStyle: TextStyle(color: Colors.grey),
                  
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    ),
                    
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    borderSide: BorderSide(
                      color: Colors.red,
                      width: 2.0,
                    ),
                  ),
                  
                   prefixIcon: Icon(Icons.lock_outline),
                   suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isObscure=!isObscure;
                    });
                   }, icon: Icon(isObscure == true
                   ? Icons.visibility_off_outlined
                   :Icons.visibility)
                   ),
                 hintText: 'Confirm Password',
            ),
            
            
               ),
               SizedBox(height: 8,),
               Container(
                height: 70,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(20)
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    foregroundColor: Colors.white
                  ),
                  onPressed: (){
                    if(signupkey.currentState!.validate()){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => RootPage(),));
                    }
                  }, child: Text('Sign in',style: TextStyle(fontSize: 26),)),
               )
                
              ],
            ),
          ),
        ),
      ),
      ),
      )
      
       
    );
  }
}