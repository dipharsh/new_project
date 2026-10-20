import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_project/Forgetpassword.dart';
import 'package:new_project/common.dart';
import 'package:new_project/dashboard.dart';
import 'package:new_project/registration.dart';
import 'package:shared_preferences/shared_preferences.dart';

class mainlogin extends StatefulWidget {
  const mainlogin({super.key});

  @override
  State<mainlogin> createState() => _mainloginState();
}

class _mainloginState extends State<mainlogin> {

  bool isPassword = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String radioButtonValue = "";
  bool checkboxValue = false;
  bool isPassVisible = false;

  checkIsLogin() async {
    Future.delayed(Duration(seconds: 2), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var email = prefs.getString('email');
      if (email != null) {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => dashboard()));
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkIsLogin();
  }

  var formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formkey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/images/login.png",
                        height: 100,
                        width: 100,
                        color: Colors.blue,
                      ),
                    ),
                    Text(
                      "Log In",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 40,
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    TextFormField(
                      controller: emailController,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Invalid Email";
                        } else if (RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value!) == false) {
                          return "Invalid Email format";
                        }
      
                        return null;
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 25,
                    ),
                    TextFormField(
                      controller: passwordController,
                      obscureText: isPassVisible,
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Invalid Password";
                        } else if (RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$').hasMatch(value!) == false) {
                          return "Enter valid password";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: "Password",
                        suffixIcon: GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isPassVisible == true) {
                                isPassVisible = false;
                              } else {
                                isPassVisible = true;
                              }
                            });
                          },
                          child: Icon(isPassVisible
                              ? Icons.panorama_fish_eye
                              : Icons.remove_red_eye
                          )),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => forgetpass()));
                      },
                      child: Text.rich(
                        style: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "Forget Password ?",
                              style: TextStyle(color: Colors.red),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    appButton(
                        onPressed: () async {

                          if(formkey.currentState!.validate()== true){
                            showProgressDialog(context);

                            var userData = await FirebaseFirestore.instance
                                .collection('Users')
                                .where(
                                  'email',
                                isEqualTo: emailController.text.toString(),
                                )
                                .where(
                                  'pass',
                                isEqualTo: passwordController.text.toString(),
                                )
                                .get();
                            hideProgress(context);
                            if(userData.docs.length > 0){
                              var userInfo = userData.docs[0];
                              var mapData = userInfo.data();

                              SharedPreferences prefs = await SharedPreferences.getInstance();
                              await prefs.setString('emailController', mapData['email']);
                              await prefs.setString('passwordController', mapData['pass']);

                              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => dashboard()),
                                      (Route<dynamic> route) => false);
                            }
                            else{
                              showErrorMess("User Not Found");
                            }
                          }

                          // var isAllValidated = formkey.currentState!.validate();
                          // if (isAllValidated == true) {
                          //   showErrorMess("Sign In Successful");
                          //   SharedPreferences pref = await SharedPreferences.getInstance();
                          //   await pref.setString('email', emailController.text.toString());
                          //   Navigator.of(context).push(MaterialPageRoute(builder: (context) => dashboard()));
                          // }
                        },
                        buttonName: 'Log In'
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Text(
                      "OR",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    appButton(
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => registration()));
                        },
                        buttonName: 'Register'
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
