import 'package:amazon_clone/proddisplay.dart';
import 'package:flutter/material.dart';
import 'SignIn.dart';
import 'package:flutter/cupertino.dart';
import 'cart_data.dart';



class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(//root widget
      // title: 'Amazon',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black87),
      ),
      home:
      const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _inputController=TextEditingController();
  String? _errmessage;
  // int cartCount = 0; // fake value for UI
  List<String> arr = [];

  int get cartCount {//getter
    int count = 0;
    for (var item in cartItems) {
      count = count + item.quantity;
    }
    return count;
  }




  final PageController _pageController = PageController(//PageController is used to control a PageView
    viewportFraction: 0.85, //  this decides how much space each page takes on the screen.
  );//Each page takes 85% of the screen width , 1.0 is full width

  int _currentPage = 0;

  final List<String> images = [
    'assets/g1.jpg',
    'assets/g2.jpg',
    'assets/g3.jpg',
    'assets/g4.jpg',
    'assets/g5.jpg',
    'assets/g6.jpg',
    'assets/g7.jpg',
    'assets/g8.jpg',
  ];


  final List<String> categories = [
    'All',
    'Beauty',
    'Home',
    'Electronics',
    'Appliances',
    'Headphones',
    'Kitchen',
  ];
  String selectedCategory = 'All';
  TextEditingController _inputControllerSearch = TextEditingController();

  bool matchesSearch(String title) {//function
    return title
        .toLowerCase()
        .contains(_inputControllerSearch.text.toLowerCase());
  }


  @override //means -I am using a method that already exists
  void initState() {//<return nothing> <method name>
    super.initState();//Calls the parent class’s initState//Without this → app may crash or behave incorrectly

    Future.delayed(const Duration(seconds: 2), autoSlide);
  }

  void autoSlide() {
    if (!mounted) return;//if widget not on home screen then return////Do not update UI or use controllers if this widget is no longer in the widget tree
    //mounted checks whether the widget is still attached to the screen before running any code.

    if (_currentPage < images.length - 1) {
      _currentPage++;
    } else {
      _currentPage = 0;
    }

    _pageController.animateToPage(//animateToPage → slide animation
      _currentPage,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,//easeInOut → smooth start & end
    );

    Future.delayed(const Duration(seconds: 5), autoSlide);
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
    );

  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _amazonDrawer(context),//sidebar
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
                          InkWell(//InkWell is a material widget that responds to touch by displaying a ripple animation and executing an action.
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

                //  SEARCH BAR ROW
                Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      //  Category Dropdown
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: DropdownButton<String>(
                          value: selectedCategory,
                          underline: const SizedBox(),
                          icon: const Icon(Icons.arrow_drop_down),
                          items: categories.map((cat) {
                            return DropdownMenuItem(
                              value: cat,
                              child: Text(cat, style: const TextStyle(fontSize: 12)),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedCategory = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(width: 6),

                      // 🔍 Search Field
                      Expanded(
                        child: TextField(
                          controller: _inputControllerSearch,
                          decoration: InputDecoration(
                            hintText: "Search Amazon.in",
                            filled: true,
                            fillColor: Colors.white,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.search),
                              onPressed: () {
                                setState(() {}); // trigger filter
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                ),

                //location bar
                Container(
                  width: double.infinity,//full width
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

      body:Scrollbar(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                height: 500,
                child: Stack(//LIFO
                  alignment: Alignment.center,
                  children: [
                    //| Widget             | Shows      | Scroll type        | Example      |
                    // | ------------------ | ---------- | ------------------ | ------------ |
                    // | `ListView.builder` | List items | Continuous scroll  | Chat list    |
                    // | `GridView.builder` | Grid items | Rows & columns     | Product grid |
                    // | `PageView.builder` | Full pages | Page by page swipe | Image slider |
                    PageView.builder(
                      controller: _pageController,
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4), //  GAP HERE
                          child: ClipRRect(//ClipRRect is a Flutter widget used to give rounded corners (border radius) to any widget.
                            borderRadius: BorderRadius.circular(20), // RADIUS 30
                            child: Image.asset(
                              images[index],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        );

                      },
                    ),


                    // LEFT BUTTON
                    Positioned(
                      left: 8,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                        onPressed: () {
                          if (_currentPage > 0) {
                            _currentPage--;
                          } else {
                            _currentPage = images.length - 1;
                          }

                          _pageController.animateToPage(
                            _currentPage,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,//It makes the animation start slowly, move smoothly, and end slowly
                          );
                        },
                      ),
                    ),

                    // RIGHT BUTTON
                    Positioned(
                      right: 10,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                        onPressed: () {
                          if (_currentPage < images.length - 1) {
                            _currentPage++;
                          } else {
                            _currentPage = 0;
                          }

                          _pageController.animateToPage(
                            _currentPage,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),













              SizedBox(height: 25,),
              Container(
                margin: EdgeInsets.all(10),
                padding: EdgeInsets.all(2),
                height: 180,
                decoration: BoxDecoration(
                  color:Colors.white,
                ),child:
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/olevslogo.jpg', height: 50, width: 50,),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 70, width: 100, child: Text('OLEVS Original Chronograph Watches for men',style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 4,),),
                        ],
                      ),
                    ],
                  ),
                  Image.asset('assets/olevswatch.jpg', height: 90, width: 90,),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(height: 30, width: 100, child: Text('OLEVS Watches for Men Original Chronograph', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),maxLines: 2,),)
                        ],
                      ),
                      SizedBox(height: 0,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          TextButton(onPressed: (){}, child: const Text('12% off', style: TextStyle(backgroundColor: Colors.red, color: Colors.black),)),
                          SizedBox(width: 1,),
                          SizedBox(height: 15, width: 100, child: Text('Limited time deal' , style: TextStyle(fontSize: 10, color: Colors.red, fontWeight: FontWeight.bold),),),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SizedBox(height: 25, width: 100, child: Text('₹3,420', style: TextStyle(fontSize: 20),),),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: Colors.orangeAccent),
                              onPressed: (){}, child: const Text('Shop Now')),
                        ],
                      )
                    ],
                  )

                ],
              ),
              ),





              Row(
                children: [
                  SizedBox(height: 20, width: 300, child: Text('Min. 50% off | Unique home finds | Amazon Brands & more',style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),),),
                ],
              ),
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color:Colors.grey,
                ),child:

              Scrollbar(child: SingleChildScrollView(scrollDirection: Axis.horizontal,

                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/s1.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s2.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s3.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s4.jpg',height: 100, width: 100,),
                          ],
                        )

                      ],),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/s5.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s6.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s7.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s8.jpg',height: 100, width: 100,),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/s9.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s10.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s3.jpg',height: 100, width: 100,),
                            SizedBox(width: 5,),
                            Image.asset('assets/s2.jpg',height: 100, width: 100,),
                          ],
                        ),

                      ],
                    )
                  ],
                ),
              )
              ),
              ),









              const SizedBox(height: 25,),
              //vertical
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      if ((selectedCategory == 'All' || selectedCategory == 'Beauty') &&  matchesSearch("Beauty"))
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.white,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 40, width: 350, child: Text("Continue shopping deals | Best Sellers in Beauty", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),
                            SizedBox(height: 5,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => ProdDisplay( index: 0, m: ["0"],),
                                  ),
                                  );
                                },
                                  child: Image.asset('assets/c1.jpg', height: 100, width: 150),
                                ),
                                SizedBox(width: 20,),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ProdDisplay( index: 1, m: ["1"],),
                                      ),
                                    );
                                  },
                                  child: Image.asset('assets/c1_2.jpg', height: 100, width: 150),
                                ),
                              ],
                            ),
                            SizedBox(height: 20,),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: (){
                                    Navigator.push(
                                      context, MaterialPageRoute(
                                      builder: (context)=>ProdDisplay(index: 2, m: ["2"]),),);
                                  },child:
                                Image.asset('assets/c1_3.jpg',height: 100, width: 150),
                                ),

                                SizedBox(width: 5,),
                                GestureDetector(onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => ProdDisplay( index: 3,m: ["3"]),
                                  ),
                                  );
                                },
                                  child: Image.asset('assets/c1_4.jpg', height: 100, width: 150),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 20,),
                      if (selectedCategory == 'All' || selectedCategory == 'Home')
                      Container(
                        decoration: BoxDecoration(
                          color:Colors.white,
                        ),
                        child: Column(
                          // mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(height: 30, width: 350, child: Text("Revamp your home in style", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),
                            // SizedBox(height: 4,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                GestureDetector(onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => ProdDisplay( index: 4,m: ["4"]),
                                  ),
                                  );
                                },
                                  child: Image.asset('assets/c2_1.jpg', height: 100, width: 150),
                                ),
                                SizedBox(width: 45,),
                                GestureDetector(onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                    builder: (context) => ProdDisplay( index: 5,m: ["5"]),
                                  ),
                                  );
                                },
                                  child: Image.asset('assets/c2_2.jpg', height: 100, width: 150),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 30, width: 100, child: Text("Cushion covers, bedsheets and more", style: TextStyle(fontSize: 8, color: Colors.black,),maxLines: 2,),),
                                            SizedBox(width: 45,),
                                            SizedBox(height: 30, width: 100, child: Text("Figurines, vases & more", style: TextStyle(fontSize: 8, color: Colors.black), maxLines: 2,),),
                                          ],
                                        ),
                                        // SizedBox(height: 25,),
                                        Row(
                                          children: [
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 6,m: ["6"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c2_3.jpg', height: 100, width: 150),
                                            ),
                                            SizedBox(width: 45,),
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 7,m: ["7"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c2_4.jpg', height: 100, width: 150),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 30, width: 100, child: Text("Home storage",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                            SizedBox(width: 45,),
                                            SizedBox(height: 30, width: 100, child: Text("Lighting solutions",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                          ],
                                        ),
                                      ],
                                    ),
                                    ),

                                    SizedBox(width: 25,),

                      if (selectedCategory == 'All' || selectedCategory == 'Electronics')
                                    Container(
                                      decoration: BoxDecoration(
                                        color:Colors.white,
                                      ),
                                    child: Column(
                                      // mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        SizedBox(height: 30, width: 350, child: Text("Bulk order discounts + Up to 18% GST savings", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),

                                        Row(
                                          children: [
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 8,m: ["8"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c3_1.jpg', height: 100, width: 150),
                                            ),
                                            SizedBox(width: 5,),
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 9,m: ["9"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c3_2.jpg', height: 100, width: 150),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.start,
                                          children: [
                                            SizedBox(height: 30, width: 100, child: Text("Up to 45% off | Laptops",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                            SizedBox(height: 30, width: 100, child: Text("Up to 60% off | Kitchen appliances",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 10,m: ["10"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c3_3.jpg', height: 100, width: 150),
                                            ),
                                            SizedBox(width: 5,),
                                            GestureDetector(onTap: () {
                                              Navigator.push(context, MaterialPageRoute(
                                                builder: (context) => ProdDisplay( index: 11,m: ["11"]),
                                              ),
                                              );
                                            },
                                              child: Image.asset('assets/c3_4.jpg', height: 100, width: 150),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SizedBox(height: 30, width: 100, child: Text("Min. 50% off | Office furniture",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 3,),),
                                            SizedBox(height: 30, width: 100, child: Text("Up to 60% off | For Business Purchases",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 3,),),
                                          ],
                                        ),
                                      ],
                                    ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            //second row
                            SizedBox(height: 20,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [


                                Container(
                                  decoration: BoxDecoration(
                                    color:Colors.white,
                                  ),
                                  child: Column(
                                    children: [
                                      if (selectedCategory == 'All' || selectedCategory == 'Appliances')
                                      Container(
                                        decoration: BoxDecoration(
                                          color:Colors.white,
                                        ),
                                        child:
                                        Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        children: [
                                          SizedBox(height: 30, width: 350, child: Text('Appliances for your home | Up to 55% off',style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 3,),),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 12,m: ["12"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/rc1_1.jpg', height: 100, width: 150),
                                              ),
                                              const SizedBox(width: 8,),
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 13,m: ["13"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/rc1_2.jpg', height: 100, width: 150),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 30, width: 100, child: Text('Air conditioners', style: TextStyle(fontSize: 8),),),
                                              SizedBox(width: 8,),
                                              SizedBox(height: 30, width: 100, child: Text('Refrigerators', style: TextStyle(fontSize: 8),),),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 14,m: ["14"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/rc1_3.jpg', height: 100, width: 150),
                                              ),
                                              const SizedBox(width: 8,),
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 15,m: ["15"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/rc1_4.jpg', height: 100, width: 150),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 30, width: 100, child: Text('Microwaves',style: TextStyle(fontSize: 8),),),
                                              SizedBox(width: 8,),
                                              SizedBox(height: 30, width: 100, child: Text('Washing machine', style: TextStyle(fontSize: 8),),)
                                            ],
                                          ),
                                        ],
                                      ),
                                      ),
                                      SizedBox(width: 25,),


                                      if (selectedCategory == 'All' || selectedCategory == 'Home')
                                      Container(
                                        decoration: BoxDecoration(
                                          color:Colors.white,
                                        ),
                                        child:
                                        Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                                  const SizedBox(height: 30, width: 350, child: Text('Starting ₹49 | Deals on home essentials', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),

                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  GestureDetector(onTap: () {
                                                    Navigator.push(context, MaterialPageRoute(
                                                      builder: (context) => ProdDisplay( index: 16,m: ["16"]),
                                                    ),
                                                    );
                                                  },
                                                    child: Image.asset('assets/rc2_1.jpg', height: 100, width: 150),
                                                  ),
                                                  SizedBox(width: 8,),
                                                  GestureDetector(onTap: () {
                                                    Navigator.push(context, MaterialPageRoute(
                                                      builder: (context) => ProdDisplay( index: 17,m: ["17"]),
                                                    ),
                                                    );
                                                  },
                                                    child: Image.asset('assets/rc2_2.jpg', height: 100, width: 150),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 30, width: 100, child: Text('Cleaning supplies', style: TextStyle(fontSize: 8),maxLines: 2,),),
                                                  SizedBox(width: 5,),
                                                  const SizedBox(height: 30, width: 100, child: Text('Bathroom accessories', style: TextStyle(fontSize: 8),maxLines: 2,),),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                children: [
                                                  GestureDetector(onTap: () {
                                                    Navigator.push(context, MaterialPageRoute(
                                                      builder: (context) => ProdDisplay( index: 18,m: ["18"]),
                                                    ),
                                                    );
                                                  },
                                                    child: Image.asset('assets/rc2_3.jpg', height: 100, width: 150),
                                                  ),
                                                  SizedBox(width: 8,),
                                                  GestureDetector(onTap: () {
                                                    Navigator.push(context, MaterialPageRoute(
                                                      builder: (context) => ProdDisplay( index: 19,m: ["19"]),
                                                    ),
                                                    );
                                                  },
                                                    child: Image.asset('assets/rc2_4.jpg', height: 100, width: 150),
                                                  ),
                                                ],
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.start,
                                                children: [
                                                  const SizedBox(height: 30, width: 100, child: Text('Home tools', style: TextStyle(fontSize: 8),maxLines: 2,),),
                                                  SizedBox(width: 5,),
                                                  const SizedBox(height: 30, width: 100, child: Text('Wallpapers', style: TextStyle(fontSize: 8),maxLines: 2,),),
                                                ],
                                              ),
                                            ],
                                          ),
                                      ),
                                      SizedBox(width: 25,),

                                      if (selectedCategory == 'All' || selectedCategory == 'Headphones')
                                      Container(
                                        decoration: BoxDecoration(
                                          color:Colors.white,
                                        ),
                                        child:
                                        Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 30, width: 350, child: Text("Starting ₹149 | Headphones", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),
                                          // SizedBox(height: 4,),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 20,m: ["20"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/aa1.jpg', height: 100, width: 150),
                                              ),
                                              SizedBox(width: 5,),
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 21,m: ["21"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/aa2.jpg', height: 100, width: 150),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 30, width: 100, child: Text("Starting ₹249 | boAt", style: TextStyle(fontSize: 8, color: Colors.black,),maxLines: 2,),),
                                              SizedBox(height: 30, width: 100, child: Text("Starting ₹349 | boult", style: TextStyle(fontSize: 8, color: Colors.black), maxLines: 2,),),
                                            ],
                                          ),
                                          SizedBox(height: 5,),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 22, m: ["22"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/aa3.jpg', height: 100, width: 150),
                                              ),
                                              SizedBox(width: 5,),
                                              GestureDetector(onTap: () {
                                                Navigator.push(context, MaterialPageRoute(
                                                  builder: (context) => ProdDisplay( index: 23, m: ["23"]),
                                                ),
                                                );
                                              },
                                                child: Image.asset('assets/aa4.jpg', height: 100, width: 150),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 30, width: 100, child: Text("Starting ₹649 | Noise",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                              SizedBox(height: 30, width: 100, child: Text("Starting ₹149 | Zebronics",style: TextStyle(fontSize: 8, color: Colors.black),maxLines: 2,),),
                                            ],
                                          ),
                                        ],
                                      ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 25,),





                            SizedBox(height: 25,),
                            Column(
                              children: [
                                if (selectedCategory == 'All' || selectedCategory == 'Beauty')
                                Container(
                                  decoration: BoxDecoration(
                                    color:Colors.white,
                                  ),
                                  child:
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    SizedBox(height: 30, width: 350, child: Text('Up to 60% off | Trending products from Emergin…', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),maxLines: 2,),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 24, m: ["24"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b11.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 25, m: ["25"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b12.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index:26,m: ["26"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b13.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 27,m: ["27"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b14.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                ),
                                SizedBox(width: 25,),
                                if (selectedCategory == 'All' || selectedCategory == 'Home')
                                Container(
                                  decoration: BoxDecoration(
                                    color:Colors.white,
                                  ),
                                  child:
                                Column(
                                  children: [
                                    SizedBox(height: 30, width: 350, child: Text('Up to 60% off | Home & kitchen essentials from…', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),maxLines: 2,),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 28,m: ["28"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b21.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 29,m: ["29"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b22.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 30,m: ["30"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b23.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 31,m: ["31"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b24.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                ),
                                SizedBox(width: 25,),
                                if (selectedCategory == 'All' || selectedCategory == 'Kitchen')
                                Container(
                                  decoration: BoxDecoration(
                                    color:Colors.white,
                                  ),
                                  child:
                                Column(
                                  children: [
                                    SizedBox(height: 30, width: 350, child: Text('Up to 75% off | Curated products | Small Busin…', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10),maxLines: 2,),),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 32,m: ["32"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b31.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 33,m: ["33"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b32.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8,),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 34,m: ["34"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b33.jpg', height: 100, width: 150),
                                        ),
                                        SizedBox(width: 8,),
                                        GestureDetector(onTap: () {
                                          Navigator.push(context, MaterialPageRoute(
                                            builder: (context) => ProdDisplay( index: 35,m: ["35"]),
                                          ),
                                          );
                                        },
                                          child: Image.asset('assets/b34.jpg', height: 100, width: 150),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                ),
                              ],
                            ),

                            SizedBox(height: 30,),
                            const Text('_____________________________________________________'),
                            //
                            SizedBox(height: 20,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 30, width: 350, child: Text('See personalized recommendations', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.black),),),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                            ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.yellow),
                                onPressed: (){
                                  Navigator.push(context,
                                    MaterialPageRoute(builder: (context) => const SignInPage()),
                                  );
                                }, child: const Text('Sign in')),],
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(height: 30, width: 150, child: Text('New customer? Start here.', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.black),),),
                              ],
                            ),
                            SizedBox(height: 8,),
                            const Text('_____________________________________________________'),

                          ],
                        ),
                      ),

                  ),
    );


  }

}

//drawer
// ================= AMAZON DRAWER =================

Widget _amazonDrawer(BuildContext context) {
  return Drawer(
    child: SafeArea(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [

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
          _drawerItem(context, "Bestsellers"),
          _drawerItem(context, "New Releases"),
          _drawerItem(context, "Movers and Shakers"),

          _drawerDivider(),

          _drawerTitle("Top Categories"),
          _drawerItem(context, "Mobiles"),
          _drawerItem(context, "Computers"),
          _drawerItem(context, "Books"),
          _drawerItem(context, "Fashion"),

          _drawerDivider(),

          _drawerTitle("Programs & Features"),
          _drawerItem(context, "Today's Deals"),
          _drawerItem(context, "Amazon Pay"),
          _drawerItem(context, "Try Prime"),
        ],
      ),
    ),
  );
}

Widget _drawerItem(BuildContext context, String text) {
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
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
  );
}

Widget _drawerDivider() {
  return const Divider(thickness: 1);
}

