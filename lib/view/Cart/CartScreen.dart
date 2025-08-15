import 'package:flutter/material.dart';
import 'package:get_grocery/controller/ApiController.dart';
import 'package:get_grocery/model/cart_data.dart';


class CartScreen extends StatefulWidget {


  const CartScreen({super.key,
   });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double calculateTotalPrice(){
    var total = 0.0;
    for(var item in globalCart){
      total += item.price * item.quantity;
    }
    return total;
  }


  @override
  Widget build(BuildContext context) {
    int quantity =0;

    return Scaffold(
      appBar: AppBar(
        title: Text("My Bag (${globalCart.length})"),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
       body: ListView.builder(
      itemCount: globalCart.length,
      itemBuilder: (context, index) {
        final item = globalCart[index];

        return Dismissible(
          key: ValueKey(item.title),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (direction) {
            setState(() {
              globalCart.removeAt(index);
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("${item.title} removed from cart")),
            );
          },

          
          child: ListTile(
            leading: Image.network(item.imageUrl, width: 60),
            title: Text(item.title),
            subtitle: Text("\$${item.price.toStringAsFixed(2)}"),
            trailing: Text("x$quantity"),
          ),
        );
      },
    ),

    bottomNavigationBar: BottomAppBar(
        child: Container(
          padding: EdgeInsets.all(16),
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Total: \$${(calculateTotalPrice().toStringAsFixed(2))}",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              ElevatedButton(
                onPressed: () {


                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFC000),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: Text("CHECKOUT (${globalCart.length})"),
              )
            ],
          ),
        ),
      ),
    );
  }
}
