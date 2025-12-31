import 'package:amazon_clone/prodobj.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';



import 'SignIn.dart';
import 'cart.dart';
import 'cart_data.dart';
import 'cart_item.dart';



class ProdDisplay extends StatefulWidget {

  final int index;
  final List<String> m;
  ProdDisplay({super.key, required this.index, required this.m});


  final List<String> alsoBoughtImages = [//scrollbar
    "assets/c1.jpg",
    "assets/c1.jpg",
    "assets/c1.jpg",
    "assets/c1.jpg",
    "assets/c1.jpg",
  ];




  @override
  _ProdDisplayState createState() => _ProdDisplayState();
}

class _ProdDisplayState extends State<ProdDisplay> {

  void addToCart() {
    final existingIndex = cartItems.indexWhere(
          (item) => item.name == prodobj[widget.index].name,
    );

    if (existingIndex >= 0) {
      // product already in cart → ADD quantity
      cartItems[existingIndex].quantity += dropdownValue;
    } else {
      // new product
      cartItems.add(
        CartItem(
          name: prodobj[widget.index].name,
          image: prodobj[widget.index].img,
          price: prodobj[widget.index].price,
          quantity: dropdownValue, // ✅ IMPORTANT
        ),
      );
    }

    setState(() {}); // refresh navbar count

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Added $dropdownValue item(s) to cart")),
    );
  }





  bool selectedValue = false;
  final TextEditingController _inputController=TextEditingController();
  String? _errmessage;

  int dropdownValue = 1;

  int get cartCount {
    int count = 0;
    for (var item in cartItems) {
      count += item.quantity;
    }
    return count;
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
        );
      },
    );}
//
  @override
  Widget build(BuildContext context){
    // int cartCount = 0;//1 fake data for testing ui

    return Scaffold(
        drawer: _amazonDrawer(context),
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
                                        builder: (_) => Cart(
                                          index: widget.index,
                                          arr: widget.m, // OR [] if you don’t use it
                                        ),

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
                            overflow: TextOverflow.ellipsis,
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
          // padding: const EdgeInsets.all(16),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child:Image.asset( prodobj[widget.index].logo, height: 50, width: 60,),
                      ),

                      SizedBox(width: 3,),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 15, width: 80,  child: Text(prodobj[widget.index].name, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),),),
                          // SizedBox(height: 1,),
                          SizedBox(height: 20, width: 80,  child: Text("Visit the store", style: TextStyle(fontSize: 10,color: Colors.blue),),)
                        ],
                      )
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 50,width:390,child: Text(prodobj[widget.index].description,style: TextStyle(fontSize: 10),maxLines: 4,),)

                      // const SizedBox(height: 20,),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(prodobj[widget.index].img, height: 250, width: 380,)
                    ],
                  ),
                  SizedBox(height: 8,),
                  const Text('___________________________________________________________'),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text("Size: "),
                      SizedBox(child: Text("100 g (Pack of 1)",style: TextStyle(fontWeight: FontWeight.bold),),)
                    ],
                  ),
                  SizedBox(height: 8,),
                  Scrollbar(child: SingleChildScrollView(scrollDirection: Axis.horizontal,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color:Colors.black12,
                              borderRadius: BorderRadius.all(Radius.circular(8.0)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(child: Text("100 g (Pack of 1)",style: TextStyle(fontWeight: FontWeight.bold),),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("179.00"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("179.00 / 100 g"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("in stock",style: TextStyle(color: Colors.green),),)
                                  ],
                                )
                              ],
                            ),
                          ),
                          SizedBox(width: 8,),

                          Container(
                            decoration: BoxDecoration(
                              color:Colors.black12,
                              borderRadius: BorderRadius.all(Radius.circular(8.0)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(child: Text("100 g (Pack of 2)",style: TextStyle(fontWeight: FontWeight.bold),),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("299.00"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("149.50 / 100 g"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("in stock",style: TextStyle(color: Colors.green),),)
                                  ],
                                )
                              ],
                            ),
                          ),

                          SizedBox(width: 8,),

                          Container(
                            decoration: BoxDecoration(
                              color:Colors.black12,
                              borderRadius: BorderRadius.all(Radius.circular(8.0)),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(child: Text("100 g (Pack of 3)",style: TextStyle(fontWeight: FontWeight.bold),),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("399.00"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("133.00 / 100 g"),)
                                  ],
                                ),
                                Row(
                                  children: [
                                    SizedBox(child: Text("in stock",style: TextStyle(color: Colors.green),),)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ))
                  ),
                  SizedBox(height: 3,),
                  const Text('___________________________________________________________'),
                  Row(
                    children: [
                      Image.asset("assets/soapLogo.png",height: 20, width: 30,),
                      SizedBox(width: 5,),
                      SizedBox(child: Text("See all offers & discounts",style: TextStyle(fontWeight: FontWeight.bold),),)
                    ],
                  ),
                  SizedBox(height: 2,),
                  const Text('___________________________________________________________'),

                  Container(
                    decoration: BoxDecoration(
                      color:Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(width: 500,height: 20, child: Text("One-time purchase:",style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),),),
                        Row(
                          children: [
                            SizedBox(width: 90,height: 50, child: Text("-23%",style: TextStyle(fontSize: 30, color: Colors.red),),),
                            SizedBox(width: 90,height: 50, child: Text("₹301",style: TextStyle( fontSize: 40),),),
                          ],
                        ),
                        SizedBox(width: 500,height: 20, child: Text("Inclusive of all taxes",style: TextStyle(fontSize: 10),),),
                        SizedBox(width: 500,height: 20, child: Text("FREE delivery Thrusday, 1 january on your first order.",style: TextStyle(fontSize: 10),),),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              color: Colors.black,
                              size: 20,),

                            SizedBox(width: 300, height: 20, child: Text(
                              "Delivering to Mumbai 400037 - Update location ⌵",
                              style: TextStyle(
                                color: Colors.blue,
                                fontSize: 13,
                              ),)),
                          ],
                        ),

                        Container(
                          width: double.infinity, // full width
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Text(
                                "Quantity: $dropdownValue",
                                style: const TextStyle(fontSize: 16),
                              ),

                              const Spacer(), // pushes dropdown to the end

                              DropdownButton<int>(
                                value: dropdownValue,
                                underline: const SizedBox(), // removes underline
                                icon: const Icon(Icons.arrow_drop_down),
                                items: const [
                                  DropdownMenuItem(value: 1, child: Text("1")),
                                  DropdownMenuItem(value: 2, child: Text("2")),
                                  DropdownMenuItem(value: 3, child: Text("3")),
                                  DropdownMenuItem(value: 4, child: Text("4")),
                                  DropdownMenuItem(value: 5, child: Text("5")),
                                  DropdownMenuItem(value: 6, child: Text("6")),
                                  DropdownMenuItem(value: 7, child: Text("7")),
                                  DropdownMenuItem(value: 8, child: Text("8")),
                                  DropdownMenuItem(value: 9, child: Text("9")),
                                  DropdownMenuItem(value: 10, child: Text("10")),
                                  DropdownMenuItem(value: 11, child: Text("11")),

                                ],
                                onChanged: (int? newValue) {
                                  setState(() {
                                    dropdownValue = newValue!;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
/////
                      ////////
                        //Dropdown → used to select an option
//                       //           opens down from a field
//                       //Drawer → opens from the side of the screen
                        //          used to navigate to screens

                        //Dropdown = selection | Drawer = navigation





                        SizedBox(
                          width: double.infinity, // 👈 full width
                          child:

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow,
                            ),
                            onPressed: () {
                              addToCart(); // ✅ add product

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => Cart(
                                    index: widget.index,
                                    arr: widget.m,
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              "Add to Cart",
                              style: TextStyle(color: Colors.black),
                            ),
                          ),


                        ),
                        SizedBox(height: 5,),

                        SizedBox(
                          width: double.infinity, // 👈 full width
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onPressed: () {},
                            child: const Text(
                              'Buy now',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),


                        Row(
                            children: [
                              Checkbox(
                                value: selectedValue,
                                onChanged: (bool? newValue) {
                                  setState(() {
                                    selectedValue = newValue!;
                                  });
                                },
                              ),
                              const Text('Sends as a gift. include custom message'),
                            ]
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: double.infinity,//full width
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Subscribe & Save
                        Row(
                          children: const [
                            Text(
                              "Subscribe & Save",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 6),
                            Icon(Icons.autorenew, size: 18),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Price Row
                        Row(
                          children: const [
                            Text(
                              "-26%",
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "₹285.95",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 8),
                            Text(
                              "(₹142.98 / 100 g)",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        // Delivery info
                        const Text(
                          "FREE delivery Friday, 2 January on your first order",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 6),

                        // Ships & Sold info
                        const Text(
                          "Ships from: Amazon",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "Sold by: yeh mera india",
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),


                  const Text("Add to Wish List"),


                  // ================= SHOP WITH CONFIDENCE SECTION =================
                  const SizedBox(height: 12),

                  const ShopWithConfidenceSection(),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const Text("Frequently bought together",style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),)

                    ],),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(prodobj[widget.index].img, height: 80, width: 80,),
                      const Text("+"),
                      Image.asset(prodobj[widget.index].img, height: 80, width: 80,),
                    ],
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.black,
                        elevation: 1,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                          side: const BorderSide(color: Colors.black), // black border

                        ),
                      ),
                      onPressed: () {
                        showBuyBothBottomSheet(context, widget.index);
                      },

                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text(
                              "Buy Both: ₹602",
                              style: TextStyle(fontSize: 18),
                            ),
                            // Spacer(),//pushes all icon to the end
                            // instead of Spacer use positoned bcz spacer gives all text start thats why use positioned right 0
                            Positioned(
                              right: 0,
                              child: Icon(Icons.chevron_right),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),


                  //scrollbar/////////
                  alsoBoughtSection(),


                  //customer review section
                  customerReviewsSection(),

                  //top review from india
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: topReviewCard(),
                  )

















                ]
            )
        )
    );
  }//build class




  // ================= AMAZON DRAWER =================

  Widget _amazonDrawer(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [

            // 🔹 Header
            Container(
              color: Colors.black,
              padding: const EdgeInsets.all(16),
              child: const Row(
                children: [
                  Icon(Icons.person, color: Colors.white),
                  SizedBox(width: 10),
                  Text(
                    "Sign in",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              ),
            ),

            _drawerTitle("Trending"),
            _drawerItem("Bestsellers"),
            _drawerItem("New Releases"),
            _drawerItem("Movers and Shakers"),

            _drawerDivider(),

            _drawerTitle("Top Categories for You"),
            _drawerItem("Mobiles"),
            _drawerItem("Computers"),
            _drawerItem("Books"),
            _drawerItem("Amazon Fashion"),
            _drawerItem("See All Categories"),

            _drawerDivider(),

            _drawerTitle("Programs & Features"),
            _drawerItem("Today's Deals"),
            _drawerItem("Amazon Pay"),
            _drawerItem("Try Prime"),
            _drawerItem("Sell on Amazon"),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(String text) {
    return ListTile(
      title: Text(text),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        Navigator.pop(context);
      },
    );
  }

  Widget _drawerTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }

  Widget _drawerDivider() {
    return const Divider(thickness: 1);
  }



  //scrollbar
  // ================= ALSO BOUGHT SECTION =================
  Widget alsoBoughtSection() {
    final ScrollController _scrollController = ScrollController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "What other items do customers buy after viewing this item?",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 180,
          child: Scrollbar(
            controller: _scrollController,
            thumbVisibility: true,
            child: ListView.separated(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: widget.alsoBoughtImages.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return _alsoBoughtItem(widget.alsoBoughtImages[index]);
              },
            ),
          ),
        ),
      ],
    );
  }

  // ================= IMAGE CARD =================
  Widget _alsoBoughtItem(String imagePath) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      child: Image.asset(
        imagePath,
        fit: BoxFit.contain,
      ),
    );
  }


/////////////////////////////////
///////////////////////////////////
  // customer review section
  Widget customerReviewsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Customer reviews",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 6),

        Row(
          children: [
            Row(
              children: List.generate(
                5,
                    (index) => Icon(
                  index < 4 ? Icons.star : Icons.star_border,
                  color: Colors.orange,
                  size: 18,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text("3.9 out of 5"),
          ],
        ),

        const SizedBox(height: 4),

        const Text(
          "21,794 global ratings",
          style: TextStyle(color: Colors.grey, fontSize: 13),
        ),

        const SizedBox(height: 16),

        const Text(
          "Customers say",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 8),

        const Text(
          "Customers appreciate this soap's handmade quality, natural ingredients "
              "made from sandalwood and saffron, and its mild, soothing fragrance. "
              "The product effectively moisturizes and softens skin, helping remove tan "
              "and lighten skin tone. While some customers find it very effective, others "
              "report it doesn't work for their skin, and opinions on value for money are divided.",
          style: TextStyle(fontSize: 14, height: 1.4),
        ),

        const SizedBox(height: 6),

        const Text(
          "AI Generated from the text of customer reviews",
          style: TextStyle(fontSize: 12, color: Colors.grey),
        ),

        const SizedBox(height: 14),

        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: const [
            ReviewTag("Quality (1K)"),
            ReviewTag("Scent (688)"),
            ReviewTag("Removes tanning (621)"),
            ReviewTag("Skin moisture (426)"),
            ReviewTag("Skin softness (280)"),
            ReviewTag("Natural ingredients (183)"),
            ReviewTag("Effectiveness (672)"),
            ReviewTag("Value for money (459)"),
          ],
        ),
      ],
    );
  }
  ///
  /// top review form india section
  Widget topReviewCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        const Text(
          "Top reviews from India",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 16),

        // User row
        Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 10),
            const Text(
              "Kapil Sharma",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
          ],
        ),

        const SizedBox(height: 6),

        // Rating + verified
        Row(
          children: [
            Row(
              children: List.generate(
                5,
                    (index) => const Icon(Icons.star, size: 16, color: Colors.orange),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              "Verified Purchase",
              style: TextStyle(
                color: Colors.orange,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        // Review title
        const Text(
          "Excellent",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 4),

        // Meta info
        const Text(
          "Reviewed in India on 15 December 2025\nSize: 100 g (Pack of 3)",
          style: TextStyle(fontSize: 13, color: Colors.grey),
        ),

        const SizedBox(height: 8),

        // Review text
        const Text(
          "I recently purchased and extremely happy with this Ghar Soaps "
              "Sandalwood & Saffron soap (pack of 3). The fragrance is natural, "
              "soothing, and long-lasting. It feels very gentle on the skin and "
              "gives a fresh, clean feeling after every use. The quality is truly impressive...",
          style: TextStyle(fontSize: 14, height: 1.4),
        ),

        const SizedBox(height: 6),

        // See more
        const Text(
          "See more",
          style: TextStyle(color: Colors.blue, fontSize: 14),
        ),

        const SizedBox(height: 10),

        // Helpful + Share + Report
        Row(
          children: [
            const Text(
              "3 people found this helpful",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignInPage()),
                );
              },
              child: const Text("Helpful"),
            ),
            TextButton(
              onPressed: () {
                launchUrl(
                  Uri.parse(
                    "mailto:?subject=Product Review&body=Check this product review!",
                  ),
                );
              },
              child: const Text("Share"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignInPage()),
                );
              },
              child: const Text("Report"),
            ),
          ],
        ),
      ],
    );
  }



}//_prodDisplaystate class





/// ================= SHOP WITH CONFIDENCE SECTION =================
class ShopWithConfidenceSection extends StatefulWidget {
  const ShopWithConfidenceSection({super.key});

  @override
  State<ShopWithConfidenceSection> createState() =>
      _ShopWithConfidenceSectionState();
}

class _ShopWithConfidenceSectionState
    extends State<ShopWithConfidenceSection> {
  bool showMoreConfidence = false;
  bool showSizeTable = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text(
          "Shop with confidence",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: Column(
                children: const [
                  ConfidenceItem(Icons.payment, "Pay on Delivery"),
                  ConfidenceItem(Icons.local_shipping, "Amazon Delivered"),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: const [
                  ConfidenceItem(Icons.inventory_2, "Non-Returnable"),
                  ConfidenceItem(Icons.verified, "Top Brand"),
                ],
              ),
            ),
          ],
        ),

        if (showMoreConfidence)
          Row(
            children: const [
              Expanded(
                child: ConfidenceItem(
                    Icons.local_shipping, "Free Delivery"),
              ),
              Expanded(
                child: ConfidenceItem(
                    Icons.lock, "Secure transaction"),
              ),
            ],
          ),

        const SizedBox(height: 8),

        InkWell(
          onTap: () {
            setState(() {
              showMoreConfidence = !showMoreConfidence;
            });
          },
          child: Row(
            children: [
              Icon(showMoreConfidence
                  ? Icons.expand_less
                  : Icons.expand_more),
              const SizedBox(width: 4),
              Text(
                showMoreConfidence ? "See less" : "See more",
                style: const TextStyle(color: Colors.blue),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        InkWell(
          onTap: () {
            setState(() {
              showSizeTable = !showSizeTable;
            });
          },
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  "Size & weight",
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Icon(showSizeTable
                  ? Icons.expand_less
                  : Icons.expand_more),
            ],
          ),
        ),

        if (showSizeTable) ...[
          InfoRow("Item Weight", "200 Grams"),
          InfoRow("Age Range (Description)", "Adult"),
          InfoRow("Number of Items", "2"),
        ],
      ],
    );
  }
}

/// ================= CONFIDENCE ITEM =================
class ConfidenceItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const ConfidenceItem(this.icon, this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= INFO ROW (TABLE) =================
class InfoRow extends StatelessWidget {
  final String title;
  final String value;

  const InfoRow(this.title, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: MediaQuery.of(context).size.width * 0.45,
          padding: const EdgeInsets.all(12),
          color: Colors.grey.shade100,
          child: Text(title),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Text(value),
          ),
        ),
      ],
    );
  }
}//size and weight table end



////bottom screens opens
Widget buildBottomSheetItem({
  required String image,
  required String title,
  required String price,
  required bool isChecked,
  required ValueChanged<bool?> onChanged,
})
{
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Checkbox(
        value: isChecked,
        onChanged: onChanged,
      ),
      ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          image,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              price,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

void showBuyBothBottomSheet(BuildContext context, int index) {

  bool item1Checked = true;
  bool item2Checked = true;

  const int price1 = 301;
  const int price2 = 301;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {

          // ✅ CALCULATE TOTAL
          int totalPrice = 0;
          if (item1Checked) totalPrice += price1;
          if (item2Checked) totalPrice += price2;

          bool hasSelection = item1Checked || item2Checked;
          bool bothSelected = item1Checked && item2Checked;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Text(
                      "Frequently bought together",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),


                SizedBox(height: 16),

                buildBottomSheetItem(
                  image: "assets/c1.jpg",
                  title: "Ghar Soaps Sandalwood & Saffron",
                  price: "₹301",
                  isChecked: item1Checked,
                  onChanged: (value) {
                    setState(() {
                      item1Checked = value!;
                    });
                  },
                ),

                const SizedBox(height: 12),

                buildBottomSheetItem(
                  image: "assets/c1.jpg",
                  title: "Ghar Soaps Kojic Acid Soap",
                  price: "₹301",
                  isChecked: item2Checked,
                  onChanged: (value) {
                    setState(() {
                      item2Checked = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                //  TOTAL PRICE BUTTON (ONLY IF SELECTED)
                if (hasSelection)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        // elevation: 1.0,
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: null, // just display price
                      child: Text(
                        "Total price: ₹$totalPrice",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 10),

                //  ADD TO CART BUTTON
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0.5,
                      backgroundColor: hasSelection
                          ? Colors.yellow
                          : Colors.yellow,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: hasSelection
                        ? () {
                      debugPrint("click add");
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //       builder: (context) =>ModelCart(index: index, n: widget.m)
                      //
                      //   ),
                      // );
                    }
                        : null, // disables button

                    child: Text(
                      hasSelection
                          ? (bothSelected
                          ? "Add both to cart"
                          : "Add to cart")
                          : "Choose items to buy together",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color:
                        hasSelection ? Colors.black : Colors.black54,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

///////////////customer review
class ReviewTag extends StatelessWidget {
  final String text;
  const ReviewTag(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}







