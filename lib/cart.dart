import 'package:amazon_clone/prodobj.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'cart_data.dart';
import 'cart_item.dart';

import 'SignIn.dart';

// class Cart extends StatefulWidget {
//   final int index;
//   final List<String> arr;
//   const Cart({super.key, required this.index, required this.arr});
//
//   @override
//   State<Cart> createState() => _CartState();
// }
class Cart extends StatefulWidget {
  final int index;
  final List arr;

  const Cart({
    Key? key,
    required this.index,
    required this.arr,
  }) : super(key: key);

  @override
  State<Cart> createState() => _CartState();
}


class _CartState extends State<Cart> {
  // int quantity = 0;
  // int price = 301;
  // List<int> arr = [];
  // // int cartCount = 1;
  final TextEditingController _inputController=TextEditingController();
  String? _errmessage;

  int get cartCount {
    int count = 0;
    for (var item in cartItems) {
      count += item.quantity;
    }
    return count;
  }


  int get subtotal {
    int sum = 0;
    for (var item in cartItems) {
      sum += item.price * item.quantity;
    }
    return sum;
  }


  void _showAlertDialog(BuildContext context){//location popup
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Choose your location",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Select a delivery location to see product availability and delivery options",
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 10),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    padding: const EdgeInsets.symmetric(horizontal: 60.0, vertical: 5.0),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignInPage()),
                    );
                  },
                  child: const Text(
                    "Sign in to see your addresses",
                    style: TextStyle(color: Colors.black,fontSize: 15),
                  ),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        "or enter an indian pincode",
                        style: TextStyle(fontSize: 10, color: Colors.black),
                      ),
                    ),
                    Expanded(child: Divider(color: Colors.grey, thickness: 1)),
                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputController,
                        decoration: InputDecoration(

                          hintText: "click here to type pincode",
                          hintStyle: TextStyle(
                            color: Colors.black,
                            fontSize: 10,
                          ),
                          prefixIcon:  Icon(Icons.search, color: Colors.black),
                          border: OutlineInputBorder(),
                          errorText: _errmessage,
                        ),
                      ),
                    ),


                    const SizedBox(width: 10),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 1.0),
                      ),
                      onPressed: (){
                        FocusScope.of(context).unfocus();
                        setState(() {
                          if (_inputController.text.trim().length != 6) {
                            _errmessage = "Pincode must be 6 digits";
                          } else {
                            _errmessage = null;
                          }

                        });
                      },
                      child: const Text("Apply", style: TextStyle(color: Colors.black, fontSize: 15),),),
                  ],
                )

              ],
            ),
          ),
        );},
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(170),
        child: AppBar(
          backgroundColor: Colors.black,
          automaticallyImplyLeading: false,
          flexibleSpace: SafeArea(
            bottom: false,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [

                // 🔹 TOP ROW (Logo + Buttons)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [

                      // Logo
                      Row(
                        children: [
                          // ☰ Hamburger
                          Builder(
                            builder: (context) => IconButton(
                              icon: const Icon(
                                Icons.menu,
                                color: Colors.white,
                                size: 30,
                              ),
                              onPressed: () {
                                Scaffold.of(context).openDrawer();
                              },
                            ),
                          ),

                          Image.asset(
                            'assets/logo.png',
                            height: 40,
                            fit: BoxFit.contain,
                          ),

                          const SizedBox(width: 2),
                        ],
                      ),


                      // Right Actions
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignInPage(),
                                ),
                              );
                            },
                            child: const Row(
                              children: [
                                Text(
                                  "Sign in > ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,

                                  ),
                                ),
                                Icon(
                                  Icons.person_outline,
                                  color: Colors.white,
                                  size: 25,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),


                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  CupertinoIcons.cart,
                                  color: Colors.white,
                                  size: 28,
                                ),
                              ),




                              if (cartCount > 0)
                                Positioned(
                                  right: 6,
                                  top: -2,
                                  child: Text(
                                    '$cartCount',
                                    style: const TextStyle(
                                      color: Colors.orange,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),


                              // if (quantity > 0)
                              //   Positioned(
                              //     right: 8,
                              //     top: -1,
                              //     child: Container(
                              //       padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                              //       decoration: BoxDecoration(
                              //         color: Colors.black,
                              //         borderRadius: BorderRadius.circular(10),
                              //       ),
                              //       child: Text(
                              //         '$quantity',
                              //         style: const TextStyle(
                              //           color: Colors.orange,
                              //           fontSize: 16,
                              //           fontWeight: FontWeight.bold,
                              //         ),
                              //       ),
                              //     ),
                              //   ),


                            ],
                          ),


                        ],
                      ),
                    ],
                  ),
                ),

                // 🔹 SEARCH BAR ROW
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: "Search Amazon.in",
                            filled: true,
                            fillColor: Colors.white,
                            hintStyle: const TextStyle(
                              color: Colors.black54,
                              fontSize: 15,
                            ),
                            suffixIcon: Container(
                              margin: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.orange, // Amazon-like yellow/orange
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Icon(
                                Icons.search,
                                color: Colors.black,
                              ),),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(color: Colors.white),
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.orange),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                //location bar
                Container(
                  width: double.infinity,
                  color: Colors.grey.shade800, // Amazon-like grey
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          _showAlertDialog(context);
                        },
                        child: const Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Expanded(
                        child: Text(
                          "Delivering to Mumbai 400037 - Update location ⌵",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                          ),
                          overflow: TextOverflow.ellipsis,//.....
                        ),
                      ),
                    ],
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [

          // 🔹 SUBTOTAL BAR
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: Row(
              children: [
                Text(
                  "Subtotal ₹$subtotal",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                  ),
                  onPressed: () {},
                  child: Text(
                    "Proceed to Buy (${cartCount} items)",
                    style: const TextStyle(color: Colors.black),
                  ),
                )
              ],
            ),
          ),

          // 🔹 CART ITEMS
          Expanded(
            child: ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: [
                            Image.asset(item.image, height: 90),
                            const SizedBox(width: 10),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name,
                                      style: const TextStyle(fontSize: 16)),
                                  Text("₹${item.price}",
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold)),
                                  const Text("In stock",
                                      style: TextStyle(color: Colors.green)),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // 🔹 QUANTITY + DELETE
                        Row(
                          children: [

                            // ➖
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                setState(() {
                                  if (item.quantity > 1) {
                                    item.quantity--;
                                  }
                                });
                              },
                            ),

                            Text('${item.quantity}',
                                style: const TextStyle(fontSize: 16)),

                            // ➕
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                setState(() {
                                  item.quantity++;
                                });
                              },
                            ),

                            const Spacer(),

                            // 🗑 DELETE
                            TextButton(
                              onPressed: () {
                                setState(() {
                                  cartItems.removeAt(index);
                                });
                              },
                              child: const Text("Delete",
                                  style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),


    );
  }
}

