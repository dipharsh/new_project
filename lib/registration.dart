import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'common.dart';

class registration extends StatefulWidget {
  const registration({super.key});

  @override
  State<registration> createState() => _registrationState();
}

String selectedGender = "";

TextEditingController fname = TextEditingController();
TextEditingController lname = TextEditingController();
TextEditingController contactNo = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();

var fkey = GlobalKey<FormState>();
bool isPassword = false;
bool isPassVisible = false;

class _registrationState extends State<registration> {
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
        title: Text(
          "Add Product",
          style: TextStyle(
              color: Colors.white
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: fkey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: Image.asset(
                      "assets/images/registration.png",
                      height: 80,
                      width: 80,
                      color: Colors.blue,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Registration",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                  SizedBox(
                    height: 25,
                  ),
                  TextFormField(
                    controller: fname,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Provide First Name";
                      }
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: "First Name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: lname,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Provide Last Name";
                      }
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: "Last Name",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: contactNo,
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Provide Contact No.";
                      } else if (value.length != 10) {
                        return "Contact No. should be exactly 10 digits.";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: "Contact No.",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: email,
                    validator: (value){
                      if(value!.isEmpty){
                        return "Provide Email ID";
                      }
                    },
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: "Email ID",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  TextFormField(
                    controller: password,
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
                            : Icons.remove_red_eye),
                      ),
                      isDense: true,
                      labelText: "Password",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Text(
                    "Gender",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  Row(
                    children: [
                      Expanded(
                          child: Row(
                            children: [
                              Radio(
                                  value: "male",
                                  groupValue: selectedGender,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value!;
                                    });
                                  }),
                              Text("Male")
                            ],
                          )
                      ),
                      Expanded(
                          child: Row(
                            children: [
                              Radio(
                                  value: "female",
                                  groupValue: selectedGender,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedGender = value!;
                                    });
                                  }),
                              Text("Female")
                            ],
                          )
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  appButton(
                      buttonName: "Register",
                      onPressed: () async {
                        if (fkey.currentState!.validate()== true) {
                          showProgressDialog(context);

                          var userData = await FirebaseFirestore.instance
                              .collection('Users')
                              .where(
                                'Email',
                              isEqualTo: email.text.toString(),
                          )
                              .get();
                          if (userData.docs.length > 0) {
                            hideProgress(context);
                            showErrorMess("User is already register");
                          } else {
                            // add data into database
                            CollectionReference users = FirebaseFirestore.instance.collection('Users');
                            await users.add({
                              'fname': fname.text.toString(),
                              'lname': lname.text.toString(),
                              'email': email.text.toString(),
                              'pass': password.text.toString(),
                              'gender': selectedGender,
                            });

                            showErrorMess("Register success");
                            hideProgress(context);
                            Navigator.pop(context);
                          }
                        }
                      }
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
                    buttonName: 'Register',
                  ),
                ],
              ),

            ),

          ),
        ),
      ),
    );
  }
}
