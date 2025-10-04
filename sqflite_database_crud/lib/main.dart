import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sqflite_database_crud/ui/create_user_screen.dart';
import 'package:sqflite_database_crud/ui/user_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Sqflite CRUD Demo",
      theme: ThemeData(primarySwatch: Colors.blue),
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("SQLite CRUD Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: const Text("Create User"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CreateUserScreen()));
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              child: const Text("Show Users"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const UserListScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
