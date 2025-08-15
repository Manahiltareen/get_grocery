// Row(
//   mainAxisAlignment: MainAxisAlignment.start,
//   children: [
//     Text("Quantity: ",
//         style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//
//     // Minus button
//     IconButton(
//       onPressed: () {
//         if (quantity > 1) {
//           setState(() {
//             quantity--;
//           });
//         }
//       },
//       icon: Icon(Icons.remove_circle_outline),
//     ),
//
//     // Quantity number
//     Text(quantity.toString(), style: TextStyle(fontSize: 18)),
//
//     // Plus button
//     IconButton(
//       onPressed: () {
//         setState(() {
//           quantity++;
//         });
//       },
//       icon: Icon(Icons.add_circle_outline),
//     ),
//   ],
// ),
// Text(
//   "Total: \$${(widget.price * quantity).toStringAsFixed(2)}",
//   style: TextStyle(
//     fontSize: 18,
//     color: Colors.green,
//     fontWeight: FontWeight.bold,
//   ),
// ),