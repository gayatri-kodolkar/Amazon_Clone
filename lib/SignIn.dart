
import 'package:flutter/material.dart';
class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}
class _SignInPageState extends State<SignInPage> {
final TextEditingController _inputController=TextEditingController();
String? _errmessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: IconButton(
          onPressed: () {},
          icon: const Image(
            image: AssetImage('assets/logo.png'),
            height: 90,
            width: 90,
          ),
        ),centerTitle: true,
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(9.0),//uses for take padding from each side equal
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.grey,
              width: 1.0, // The thickness of the border
            ),
            borderRadius: BorderRadius.circular(8.0),
          ),
        child: Column(
          mainAxisSize: MainAxisSize.min,//uses to no padding between box border and text
          // mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: <Widget>[
            const Text("Sign in or create account",style: TextStyle(fontSize: 25),textAlign: TextAlign.left,),
            const SizedBox(height: 20,),
            const Text("Enter mobile number or email", style: TextStyle(fontWeight:FontWeight.bold,
                fontSize: 18),textAlign: TextAlign.left,),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: TextField(
                // controller: _inputController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  ),
                  errorText: _errmessage,
                ),
                keyboardType: TextInputType.emailAddress,
              ),

            ),
            const SizedBox(height: 10,),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.yellow,
                padding: const EdgeInsets.symmetric(horizontal: 140.0),
              ),
                onPressed: (){
                setState(() {
                  if(_inputController.text.isEmpty){
                    _errmessage = "Enter your mobile number or email";
                  }
                });

                },
              child: const Text("Continue", style: TextStyle(color: Colors.black, fontSize: 20),),),

            const SizedBox(height: 20,)

          ],
        ),
        ),
      ),

    );
  }
}
