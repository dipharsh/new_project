import 'package:batch_two_new/Screens/RegistrationScreen.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Widget appButton({required String buttonText, Function()? onPressed, Color bgColor = Colors.blue, double radius = 12}) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(radius),
        ),
        margin: EdgeInsets.symmetric(
          vertical: 20,
        ),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
        child: Center(
          child: Text(
            "${buttonText}",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
      ),
    );
  }

  showErrorMsg(String error) {
    Fluttertoast.showToast(
        msg: "${error}",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  TextEditingController emailCotroller = new TextEditingController();
  TextEditingController passwordCotroller = TextEditingController();

  bool isPassVisible = false;

  String selectedRadioValue = "male";

  bool checkboxValue = false;

  var formKey = GlobalKey<FormState>();

  checkIsLogin() async {
    Future.delayed(Duration(seconds: 2), () async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var email = prefs.getString('email');
      if (email != null) {
        Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegistrationScreen()));
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    checkIsLogin();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/login_one.png",
                      height: 100,
                      width: 100,
                    ),
                  ),
                  Text(
                    "Welcome Back",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 40),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  TextFormField(
                    controller: emailCotroller,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Invalid Email fghjgfhfgjhjhghjgjhgjhh";
                      } else if (RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(value!) == false) {
                        return "Invalid Email format";
                      }

                      return null;
                    },
                    decoration: InputDecoration(hintText: "Enter Email"),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: passwordCotroller,
                    keyboardType: TextInputType.number,
                    obscureText: isPassVisible,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Invalid Password";
                      }

                      return null;
                    },
                    decoration: InputDecoration(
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
                            child: Icon(isPassVisible == true ? Icons.panorama_fish_eye : Icons.remove_red_eye)),
                        hintText: "Enter Password"),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Row(
                    children: [
                      Expanded(
                          child: appButton(
                              onPressed: () async {
                                var isAllValiedated = formKey.currentState!.validate();
                                if (isAllValiedated == true) {
                                  SharedPreferences prefs = await SharedPreferences.getInstance();
                                  await prefs.setString('email', emailCotroller.text.toString());

                                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegistrationScreen()));

                                  showErrorMsg("Login");
                                }
                              },
                              buttonText: "validate")),
                      SizedBox(
                        width: 16,
                      ),
                      Expanded(
                          child: appButton(
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => RegistrationScreen()));
                              },
                              buttonText: "Registration")),
                    ],
                  ),
                  Row(
                    children: [
                      Radio(
                          value: "male",
                          groupValue: selectedRadioValue,
                          onChanged: (value) {
                            setState(() {
                              if (value != null) {
                                selectedRadioValue = value;
                              }
                            });
                          }),
                      Text("Male")
                    ],
                  ),
                  Row(
                    children: [
                      Radio(
                          value: "female",
                          groupValue: selectedRadioValue,
                          onChanged: (value) {
                            setState(() {
                              selectedRadioValue = value!;
                            });
                          }),
                      Text("FeMale")
                    ],
                  ),
                  Checkbox(
                      value: checkboxValue,
                      onChanged: (value) {
                        setState(() {
                          checkboxValue = value!;
                        });
                      })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
