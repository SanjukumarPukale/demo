import 'package:demo/new_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
TextEditingController usernameController = TextEditingController();
TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
     
        title: Text(widget.title),
      ),
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
         children: [
          TextFormField(
            controller: usernameController,
            
          ),
          SizedBox(height: 20,),
          TextFormField(
            controller: passwordController,
            
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: () {
              if(usernameController.text.isEmpty || passwordController.text.isEmpty) {
                SnackBar(content: Text("Please enter username and password!"));
                return;
              }
            Navigator.push(context, MaterialPageRoute(builder: (context) => NewScreen(username: usernameController.text,),));
          }, child: Text("Submit"))
         ],
        ),
      ),
    );
  }
}
