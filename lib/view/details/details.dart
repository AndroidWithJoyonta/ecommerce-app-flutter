import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_ecomoerce/controller/product_controller.dart';
import 'package:test_ecomoerce/utils/appColor.dart';
import 'package:get/get.dart';
import 'package:test_ecomoerce/wigets/custom_button.dart';

class Details extends StatelessWidget {
  final QueryDocumentSnapshot item;

  const Details({super.key, required this.item});

  @override
  Widget build(BuildContext context) {



    List number = const [20, 30, 40, 50, 60];
    final controller = Get.put(ProductController());

    Size size = MediaQuery.sizeOf(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: Padding(
        padding: const EdgeInsets.all(0.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: size.height * .4,
              color: AppColor.cartBackground,
              padding: EdgeInsets.all(10),
              child: Center(
                child: Hero(
                  tag: 'hero',
                  child: Image.network(
                    item['image'],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name'],
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.yellow),
                      Icon(Icons.star, color: Colors.yellow),
                      Icon(Icons.star, color: Colors.yellow),
                      Icon(Icons.star, color: Colors.yellow),
                    ],
                  ),
                  SizedBox(height: 8),

                  Text(
                    item['price'],
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),

                  Text(
                    'About',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),

                  Text(
                    'The upgraded S6 SiP runs up to 20 percent faster, allowing apps to also launch 20 percent faster, while maintaining the same all-day 18-hour battery life.',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                      color: Colors.black.withOpacity(0.4),
                    ),
                  ),
                  SizedBox(height: 10),

                  SizedBox(
                    height: 40,

                    child: ListView.builder(
                      itemCount: number.length,
                      scrollDirection: Axis.horizontal,
                      primary: false,
                      shrinkWrap: true,
                      itemBuilder: (_, index) {
                        final dat = number[index];
                        return Obx(
                          () => InkWell(
                            onTap: () {
                              controller.selectedIndex.value = index;
                            },
                            child: Container(
                              width: 40,
                              margin: EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: controller.selectedIndex.value == index
                                    ? AppColor.primaryColor
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  color: Colors.black.withOpacity(.1),
                                ),
                              ),

                              child: Center(
                                child: Text(
                                  dat.toString(),
                                  style: TextStyle(
                                    color:
                                        controller.selectedIndex.value == index
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                 SizedBox(height: 100,),
                  CustomButton(text: 'Add to cart',onTap: (){
                    controller.addToCart(item);
                  },)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
