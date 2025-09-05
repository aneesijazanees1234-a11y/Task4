import 'package:flutter/material.dart';

class login extends StatefulWidget {
  const login({super.key});
    @override
  State<login> createState() =>  _LoginState();
}

class _LoginState extends State<login> {
 bool passwordShow = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task 4"),
      ),
      body:  Center(
        child:Padding(
        padding: const EdgeInsets.only(top: 40),
        child:Column(
          children: [
            Container(
                height: 50,
                width: 300,
                margin: const EdgeInsets.all(10),
                child: TextField(
                  
                  decoration: const InputDecoration(
                    border: UnderlineInputBorder(),
                    labelText: 'Gmail',
                  ),
                ),
              ),
              // Password Field
              Container(
                height: 50,
                width: 300,
                margin: const EdgeInsets.all(10),
                child: TextField(
                  obscureText: passwordShow, // true = hidden, false = visible
                  decoration: InputDecoration(
                    border: const UnderlineInputBorder(),
                    labelText: 'Password',
                    suffixIcon: InkWell(
                      onTap: () {
                        // toggle password visibility
                        setState(() {
                          passwordShow = !passwordShow;
                        });
                      },
                      child: Icon(
                        passwordShow ? Icons.visibility_off : Icons.visibility,
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                  height: 50,
                  width: 300,
                  margin: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      'SIGN IN',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
                Align(
                alignment: Alignment.centerRight,
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.black, fontSize: 15),
                    children: [
                      TextSpan(text: "Don't have account?\n"),
                      TextSpan(
                        text: "signup",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        )
      ),
      ),
    );
  }
}


