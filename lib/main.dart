import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:new_project/common.dart';
import 'package:new_project/firebase_options.dart';
import 'SplashScreen.dart';

Future<void> main() async {
  //
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SplashScreen(),
    );
  }
}
class FirstScreen extends StatefulWidget{
  @override
  State<FirstScreen> createState() => _MyFirstScreenState();
}
class _MyFirstScreenState extends State<FirstScreen>{
  String name = "Harsh";


  Widget columntext(String value){
    return Container(
      color: Colors.black,
      margin: EdgeInsets.all(25),
      child: Text(
        value,
        style: TextStyle(color: Colors.lightGreenAccent),
      ),
    );
  }

  Widget appButton(String buttonName,Color bgColor,double radius){
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12,horizontal: 30),
      decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(radius)),
      child: Center(
        child: Text(
          buttonName,
          style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),
        ),
      ),
    );

  }

  @override
  Scaffold build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightGreen,
        title: Text("My Appear"),
      ),
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              Text("My Name Is : ${name}"),
              Row(
                children: [
                  Expanded(child: GestureDetector(
                    onTap: (){
                      showErrorMess("Sorry! Please Check Another Time");
                      setState(() {
                        name = "Harsh Pansuriya";
                      });
                      print("Value of name variable is : ${name}");
                    },
                    child: appButton("Submit", Colors.blue, 12),
                  ),),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

