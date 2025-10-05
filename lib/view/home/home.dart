import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:get/get.dart';

import '../../wigets/CustomSingleProductGrid.dart';
import '../cart/cart.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> image = const [
      'https://t4.ftcdn.net/jpg/02/49/50/15/360_F_249501541_XmWdfAfUbWAvGxBwAM0ba2aYT36ntlpH.jpg',
      'https://static.vecteezy.com/system/resources/previews/002/006/774/non_2x/paper-art-shopping-online-on-smartphone-and-new-buy-sale-promotion-backgroud-for-banner-market-ecommerce-free-vector.jpg',
      'https://static.vecteezy.com/system/resources/previews/011/871/820/non_2x/online-shopping-on-phone-buy-sell-business-digital-web-banner-application-money-advertising-payment-ecommerce-illustration-search-vector.jpg',
    ];

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu),
        actions: [
          IconButton(onPressed: () {
            Get.to(()=> Cart());
          }, icon: Icon(Icons.shopping_cart)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello Fola ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(
                'Let’s start shopping!',
                style: TextStyle(color: Colors.black.withOpacity(.3)),
              ),

              SizedBox(height: 10),

              CarouselSlider.builder(
                itemCount: image.length,
                itemBuilder:
                    (BuildContext context, int itemIndex, int pageViewIndex) =>
                    Container(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          image: DecorationImage(
                            image: NetworkImage(image[itemIndex]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                options: CarouselOptions(
                  height: 140,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.3,
                ),
              ),

              SizedBox(height: 20),
              Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Top Categories',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        'See All',
                        style: TextStyle(
                          fontWeight: FontWeight.normal,
                          fontSize: 14,
                          color: AppColor.primaryColor,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 20),
                  SizedBox(
                    height: 80,
                    child: ListView.builder(
                      itemCount: 5,
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      primary: false,
                      itemBuilder: (_, index) {
                        return Container(
                          width: 80,
                          margin: EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            color: AppColor.cartBackground,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.black.withOpacity(.1),
                              width: 2,
                            ),
                          ),

                          child: Image.asset('assets/watchpng.png'),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20,),

                  StreamBuilder(
                      stream: FirebaseFirestore.instance
                          .collection('items')
                          .snapshots(), builder: (_, snapshot) {
                    return GridView.builder(
                      itemCount: snapshot.data!.docs.length,
                      primary: false,
                      shrinkWrap: true,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.7

                      ),
                      itemBuilder: (_, index) {

                        final data = snapshot.data!.docs[index];

                        return Customsingleproductgrid(item:data,);
                      },
                    );
                  })


                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
