// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../controller/product_provider.dart';
// import 'home_page.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final _usernameController = TextEditingController(text: "mor_2314");
//   final _passwordController = TextEditingController(text: "83r5^_");
//
//   Future<void> _login() async {
//     final provider = Provider.of<ProductProvider>(context, listen: false);
//     bool success = await provider.login(
//       _usernameController.text,
//       _passwordController.text,
//     );
//
//     if (success) {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const HomeScreen()),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Login failed")),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final provider = Provider.of<ProductProvider>(context);
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//
//           children: [
//             SizedBox(height: 40,),
//             Image(image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4vJ_OWTlIYgn3gct91ug8z51tPL0y_Dhf5Q&s")),
// SizedBox(height: 60,),
//             TextField(
//               controller: _usernameController,
//               decoration: const InputDecoration(labelText: "Username",
//               prefixIcon: Icon(Icons.person),
//                 border: OutlineInputBorder()
//
//
//               ),
//
//             ),
//             const SizedBox(height: 20),
//             TextField(
//               controller: _passwordController,
//               obscureText: true,
//               decoration: const InputDecoration(labelText: "Password",prefixIcon: Icon(Icons.lock),border: OutlineInputBorder()),
//             ),
//             const SizedBox(height: 30),
//
//             Center(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text("You don't have an Accound ",style: TextStyle(fontSize: 18),),
//                   SizedBox(),
//                   TextButton(onPressed: (){}, child: Text("Register",style: TextStyle(fontSize: 18,color: Colors.red)))
//                 ],
//               ),
//             ),
//             SizedBox(height: 40),
//             provider.isLoading
//                 ? const CircularProgressIndicator()
//                 : SizedBox(height: 50,width: 350,
//               child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
//                 onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
//                 },
//                 child: const Text("Login",style: TextStyle(color: Colors.white),),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/product_provider.dart';
import 'home_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController(text: "mor_2314");
  final _passwordController = TextEditingController(text: "83r5^_");

  Future<void> login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = Provider.of<ProductProvider>(context, listen: false);
    bool success = await provider.login(
      _usernameController.text.trim(),
      _passwordController.text.trim(),
    );

    if (success) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context)=>HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Login Success")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Image(
                image: NetworkImage("https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ4vJ_OWTlIYgn3gct91ug8z51tPL0y_Dhf5Q&s"),
              ),
              const SizedBox(height: 60),

              // Username / Email
              TextFormField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: "Username or Email",
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a username or email';
                  }


                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }


                  return null;
                },
              ),

              const SizedBox(height: 30),

              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("You don't have an account ", style: TextStyle(fontSize: 18)),
                    TextButton(
                      onPressed: () {},
                      child: const Text("Register", style: TextStyle(fontSize: 18, color: Colors.red)),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              provider.isLoading
                  ? const CircularProgressIndicator()
                  : SizedBox(
                height: 50,
                width: 350,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                  onPressed:(){
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomeScreen()));

                  },
                  child: const Text("Login", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
