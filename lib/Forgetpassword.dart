import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_project/common.dart';
import 'package:new_project/recoverypass.dart';
import 'package:shared_preferences/shared_preferences.dart';


class forgetpass extends StatefulWidget {
  const forgetpass({super.key});

  @override
  State<forgetpass> createState() => _forgetpassState();
}

class _forgetpassState extends State<forgetpass> {

  TextEditingController emailsController = TextEditingController();



  var formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.white,
          leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Colors.black,
            ),
          ),
      ),
      body: SafeArea(
        child: Form(
          key: formkey,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(
                  Icons.security_outlined,
                  size: 90,
                  color: Colors.blue,
                ),
                SizedBox(
                  height: 26,
                ),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.grey.withOpacity(0.3),spreadRadius: 2,blurRadius: 2)
                      ]
                  ),
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          "Confirm Your Email",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(
                          height: 26,
                        ),
                        TextFormField(
                          controller: emailsController,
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
                          height: 30,
                        ),
                        appButton(
                          buttonName: "Next",
                          onPressed: () async {
                            if(formkey.currentState!.validate()== true){
                              showProgressDialog(context);

                              var userData = await FirebaseFirestore.instance
                                  .collection('Users')
                                  .where(
                                    'email',
                                  isEqualTo: emailsController.text.toString(),
                              )
                                  .get();
                              hideProgress(context);
                              if(userData.docs.length > 0){
                                var userInfo = userData.docs[0];
                                var mapData = userInfo.data();

                                SharedPreferences prefs = await SharedPreferences.getInstance();
                                await prefs.setString('email', mapData['email']);

                                Navigator.of(context).push(MaterialPageRoute(builder: (context) => recoverypass(email: emailsController.text.toString())));
                              }
                              else{
                                showErrorMess("User Not Found");
                              }
                            }
                          },
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}
