import 'dart:io';

import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:new_project/AddProduct.dart';
import 'package:new_project/Profile.dart';
import 'package:new_project/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'ProductModel.dart';
import 'common.dart';

class dashboard extends StatefulWidget {
  const dashboard({super.key});

  @override
  State<dashboard> createState() => _dashboardState();
}

class _dashboardState extends State<dashboard> {
  var key = GlobalKey<ScaffoldState>();

  bool isNoData = false;
  bool isLoading = false;

  var sliderImages = [
    'assets/images/add_image.png',
    'assets/images/Untitled design (1).jpg.png',
    'assets/images/Untitled design (2).jpg.png',
  ];

  int currentIndex = 0;

  List<ProductModel> allData = [];

  Future<void> getProducts() async {
    setState(() {
      isLoading = true;
    });
    var productData = await FirebaseFirestore.instance.collection('Products').get();
    isLoading = false;
    if (productData.docs.length > 0) {
      isNoData = false;
      allData.clear();
      productData.docs.forEach((element) {
        var data = element.data();
        ProductModel productModel = ProductModel();
        productModel.id = element.reference.id;
        productModel.image = data["product_image"];
        productModel.name = data["product_desc"];
        productModel.price = data["product_name"];
        productModel.desc = data["product_price"];
        productModel.ratings = data["product_rate"];
        allData.add(productModel);
      });
    } else {
      isNoData = true;
    }
    setState(() {});
  }

  void initState() {
    // TODO: implement initState
    super.initState();
    getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        exit(0);
      },
      child: Scaffold(
        key: key,
        drawer: Drawer(
          child: ListView(
            children: [
              ListTile(
                leading: Icon(Icons.home),
                title: Text("Home"),
              ),
              ListTile(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => addproduct()));
                },
                leading: Icon(Icons.add_box_outlined),
                title: Text("Add Product"),
              ),
              //
              ListTile(
                leading: Icon(Icons.add_shopping_cart),
                title: Text("Fav Product"),
              ),
              ListTile(
                onTap: () {
                  var dialog = AlertDialog(
                    content: Text("Do You Want To Sign Out"),
                    actions: [
                      GestureDetector(
                        child: Text(
                            "Yes"
                        ),
                        onTap: () async {
                          SharedPreferences prefs = await SharedPreferences.getInstance();
                          prefs.clear();
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => mainlogin()));
      
                        },
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.pop(context);
      
                        },
                        child: Text("No"),
                      ),
                    ],
                  );
                  showDialog(
                      context: context,
                      builder: (builder){
                        return dialog;
                      });
                },
                leading: Icon(Icons.logout),
                title: Text("Log Out"),
              ),
            ],
          ),
        ),
        appBar: AppBar(
          actions: [
            IconButton(
              icon: Icon(Icons.account_circle),
              iconSize: 40,
              color: Colors.white,
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => mainProfile()));

              },
            ),
          ],
          leading: GestureDetector(
            onTap: (){
              key.currentState!.openDrawer();
            },
            child: Icon(
            Icons.menu_outlined,
            color: Colors.white,
            ),
          ),
          backgroundColor: Colors.blueAccent,
          title: Text("Home",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
        ),
        body: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 16),
              child: CarouselSlider.builder(
                itemCount: sliderImages.length,
                itemBuilder: (BuildContext context, int itemIndex, int pageViewIndex) => Container(
                  child: Container(
                    // margin: EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        sliderImages[itemIndex],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                ),
                options: CarouselOptions(
                  height: 100,
                  onPageChanged: (index, value) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  disableCenter: true,
                  // aspectRatio: 16 / 9,
                  viewportFraction: 0.8,
                  initialPage: currentIndex,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 3),
                  // autoPlayAnimationDuration: Duration(milliseconds: 800),
                  // autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.3,
                  // scrollDirection: Axis.horizontal,
                ),
              ),
            ),
            SizedBox(
              height: 12,
            ),
            DotsIndicator(
              dotsCount: sliderImages.length,
              position: currentIndex,
              decorator: DotsDecorator(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
                size: Size(10, 10),
              ),
            ),
            Expanded(
              child: isLoading == true
                  ? Center(child: CircularProgressIndicator())
                  : isNoData == true
                  ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text("no Data Found"),
                        appButton(
                            buttonName: "Refresh",
                            onPressed: () {
                              getProducts();
                            })
                      ],
                    ),
                  ))
                  : ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: allData!.length,
                itemBuilder: (BuildContext context, int index) {
                  var singleData = allData![index];
                  return Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(color: Colors.grey.withOpacity(0.3), spreadRadius: 2, blurRadius: 2),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.network(
                          singleData.image!,
                          height: 100,
                          width: 100,
                          fit: BoxFit.cover,
                          loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                            if (loadingProgress == null) {
                              return child;
                            }
                            return Container(
                              height: 100,
                              width: 100,
                              child: Center(
                                child: CircularProgressIndicator(
                                  value: loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                      : null,
                                ),
                              ),
                            );
                          },
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Name : ${singleData.name}"),
                              Text("desc : ${singleData.desc}"),
                              Text("Price : ${singleData.price} Rupees"),
                              Text("Ratings : ${singleData.ratings} / 10"),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 15,
                        ),
                        Column(
                          children: [
                            GestureDetector(onTap: () {}, child: Icon(Icons.add_shopping_cart)),
                            SizedBox(
                              height: 16,
                            ),
                            GestureDetector(
                                onTap: () {
                                  var dialog = AlertDialog(
                                    content: Text("Do you want to delete?"),
                                    actions: [
                                      GestureDetector(
                                          onTap: () async {
                                            Navigator.pop(context);
                                            showProgressDialog(context);
                                            var productData = await FirebaseFirestore.instance
                                                .collection('Products')
                                                .doc("${singleData.id}")
                                                .delete();

                                            hideProgress(context);
                                            getProducts();
                                          },
                                          child: Text("Delete")),
                                    ],
                                  );

                                  showDialog(
                                      context: context,
                                      builder: (builder) {
                                        return dialog;
                                      });
                                },
                                child: Icon(Icons.delete)),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        ),
      );
  }
}
