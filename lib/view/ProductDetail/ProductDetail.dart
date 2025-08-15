import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get_grocery/view/Cart/CartScreen.dart';
import 'package:get_grocery/view/CommonWidgets/BottomNavigationBar.dart';

import '../../model/CartItemModel.dart';
import '../../model/cart_data.dart';
class ProductDetail extends StatefulWidget {
  final String title;
  final String description;
  final String imageUrl;
  final double price;


  const ProductDetail({super.key, required this.title,
  required this.description, required this.imageUrl, required this.price,});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int quantity = 1;

  void addToCart(){
    globalCart.add(CartItem(title: widget.title, imageUrl: widget.imageUrl, price: widget.price));
    Get.snackbar("YAHOOOO", "Added to cart",
        backgroundColor: Colors.green);
  }
  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
        extendBody: true,
        body:
        Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.asset(
                "assets/bg.png",
                fit: BoxFit.cover,
              ),
            ),

            // Top Buttons
            Positioned(
              top: 20,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> MyNavigationBar()));
                      },
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.notifications, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            // Title
            Positioned(
              top: 90,
              left: 40,
              child: Text( "\$${widget.price.toStringAsFixed(1)}",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 34,
                  color: Colors.white,
                  fontFamily: 'Roboto',
                ),
              ),
            ),

            // Image

            // White Container with Content
            Positioned(
              top: 220,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 26,
                          color: Colors.black.withOpacity(0.7),
                          fontFamily: 'Roboto',
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(widget.description,style: TextStyle(
                        color: Colors.black.withOpacity(0.9),
                      ),),

                      SizedBox(height: 16),
                      Text(
                        "Rating",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 9),
                      Row(
                        children: List.generate(5,
                              (index) => Icon(
                            Icons.star,
                            color: Color(0xFF5EC401),
                            size: 15,
                          ),
                        ),
                      ),

                      SizedBox(height: 16),
                      Text(
                        "Our Services",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color:Colors.black.withOpacity(0.7),
                        ),
                      ),

                      SizedBox(height: 8),
                      Text(
                        "We offer a seamless food ordering experience with a user-friendly"
                            " interface that lets you browse a variety of delicious meals. From detailed food"
                            " descriptions to real-time prices, our Food Page ensures you find your favorite"
                            " items with ease. With a single tap, you can add meals to your bag, "
                            "where you can review your selected items and check out quickly. "
                            "Our Add to Bag service helps you manage your order,"
                            " view totals, and make changes before confirming your purchase. Fast, simple,"
                            " and reliable—your food journey starts here",
                        style: TextStyle(color: Colors.black),
                      ),

                      SizedBox(height: 70),

                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 130,
              left: 170,
              child: Image.network( widget.imageUrl,
                height: 150,
              ),
            ),

          ],

        ),
        bottomNavigationBar: Container(
          height: 60,
          padding: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Color(0xFF58A612),
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 4),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.favorite_border, color: Colors.red),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      backgroundColor: Color(0xFF5EC401),
                      content: Text('Liked!', style: TextStyle(color: Colors.white70)),
                    ),
                  );
                },
              ),
              ElevatedButton.icon(
                onPressed: () {

                 addToCart();
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CartScreen(

                      ),
                    ),
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Color(0xFF5EC401),
                      content: Text('Added to Cart', style: TextStyle(color: Colors.white70)),
                    ),
                  );
                },
                icon: Icon(Icons.shopping_cart, color: Color(0xFF58A612), size: 20),
                label: Text("Add to Cart", style: TextStyle(fontSize: 14,
                color: Color(0xFF58A612))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white70,
                  padding: EdgeInsets.symmetric(horizontal: 35, vertical: 9),
                  // minimumSize: Size(16, 18), // Ensures compact size
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),


      );
  }
}
