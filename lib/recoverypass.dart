import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:new_project/login.dart';
import 'common.dart';

class recoverypass extends StatefulWidget {
  final String email;

  const recoverypass({super.key, required this.email});

  @override
  State<recoverypass> createState() => _recoverypassState();
}

class _recoverypassState extends State<recoverypass> {
  globalvar(){

  }

  var formkey = GlobalKey<FormState>();

  TextEditingController pass1 = TextEditingController();
  TextEditingController pass2 = TextEditingController();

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
              child: SingleChildScrollView(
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
                              "Confirm Your Password",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(
                              height: 40,
                            ),
                            TextFormField(
                              controller: pass1,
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
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 40,
                            ),
                            TextFormField(
                              controller: pass2,
                              validator: (value){
                                if (value == pass1.text){
                                  return null;
                                }else{
                                  return "Password Should Be Same";
                                }
                              },
                              decoration: InputDecoration(
                                isDense: true,
                                labelText: "Re-Password",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 40,
                            ),
                            appButton(
                                onPressed: () async {
                                  if(formkey.currentState!.validate()== true){
                                    showProgressDialog(context);
                                    var userData = await FirebaseFirestore.instance
                                        .collection('Users')
                                        .where(
                                        'email',
                                      isEqualTo: widget.email,
                                    )
                                        .get();
                                    hideProgress(context);
                                    if(userData.docs.length > 0){
                                      var userInfo = userData.docs[0];
                                      await FirebaseFirestore.instance
                                          .collection('Users')
                                          .doc(userInfo.id)
                                          .update({'pass': pass1.text.toString()});
                                      Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => mainlogin()),
                                              (Route<dynamic> route) => false);
                                    }
                                    else{
                                      showErrorMess("User Not Found");
                                    }
                                  }
                                },
                              buttonName: "Submit"
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
    );
  }
}
