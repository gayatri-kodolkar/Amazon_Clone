import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'cart.dart';
import 'cart_item.dart';
import 'prodobj.dart';
import 'SignIn.dart';
import 'cart_data.dart';

class ModelCart extends StatefulWidget {
  final int index;
  final List<String> n;
  const ModelCart({super.key, required this.index, required this.n});

  @override
  State<ModelCart> createState() => _ModelCartState();
}

class _ModelCartState extends State<ModelCart> {
  final TextEditingController _inputController=TextEditingController();
  String? _errmessage;


  int get subtotal {
    int sum = 0;
    for (var item in cartItems) {
      sum += item.price * item.quantity;
    }
    return sum;
  }

  int get cartCount {
    int count = 0;
    for (var item in cartItems) {
      count += item.quantity;
    }
    return count;
  }


  @override
  void initState() {
    super.initState();

    final product = prodobj[widget.index];

    final existingIndex = cartItems.indexWhere(
          (item) => item.name == product.name,
    );

    if (existingIndex >= 0) {
      cartItems[existingIndex].quantity++;
    } else {
      cartItems.add(
        CartItem(
          name: product.name,
          image: product.img,
          price: product.price,
        ),
      );
    }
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
                        FocusScope.of(context).unfocus();//Close the keyboard and remove focus from input fields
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
    final product = prodobj[widget.index];//get product at that position

    return Scaffold(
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
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Cart(index: widget.index, arr: widget.n,),
                                    ),
                                  );
                                },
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
                      GestureDetector(//it detects the user action on screen like tap, doubleTap, swap , drap , longpress
                        onTap: () {
                          _showAlertDialog(context);
                        },
                        child: const Icon(
                          Icons.location_on_outlined,
                          color: Colors.white,
                          size: 20,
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
                          overflow: TextOverflow.ellipsis,//If the text is too long to fit, it cuts the extra part and shows ...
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

      body: SingleChildScrollView(
        child: Column(
          children: [

            // ✅ ADDED TO CART SECTION (LIKE IMAGE)
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Product image
                  Image.asset(
                    product.img,
                    width: 90,
                  ),

                  const SizedBox(width: 12),

                  // Product details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          children: const [
                            Icon(Icons.check_circle,
                                color: Colors.green, size: 22),
                            SizedBox(width: 6),
                            Text(
                              "Added to cart",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 6),

                        Text(
                          product.name,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w500),
                        ),

                        const SizedBox(height: 4),

                        const Text(
                          "Size: 100 g (Pack of 2)",
                          style: TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Divider(),

            // ✅ FREE DELIVERY MESSAGE
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: const [
                  Icon(Icons.check_circle,
                      color: Colors.green, size: 20),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Your order is eligible for FREE Delivery. "
                          "Choose FREE Delivery option at checkout.",
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ✅ RIGHT SIDE BUY SECTION (LIKE IMAGE)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [


                Text(
                "Cart subtotal: ₹$subtotal",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),



              const SizedBox(height: 12),

                  // SizedBox(
                  //   width: double.infinity,
                  //   child: ElevatedButton(
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: Colors.yellow,
                  //       padding: const EdgeInsets.symmetric(vertical: 12),
                  //     ),
                  //     onPressed: () {},
                  //     child: Text(
                  //       "Proceed to Buy ($cartCount item)",
                  //       style: const TextStyle(
                  //           color: Colors.black, fontSize: 16),
                  //     ),
                  //   ),
                  // ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Cart(index: widget.index, arr: widget.n,),
                          ),
                        );
                      },
                      child: const Text(
                        "Go to Cart",
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SignInPage()),
                      );
                    },
                    child: const Text(
                      "For best experience sign in to your account",
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}