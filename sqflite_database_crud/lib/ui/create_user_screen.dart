import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../database_helper/db_helper.dart';
import '../model/user_model.dart';

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _locationController = TextEditingController();
  final DBHelper dbHelper = DBHelper();

  _saveUser() async {
    if (_formKey.currentState!.validate()) {
      User user = User(
        name: _nameController.text,
        phone: _phoneController.text,
        location: _locationController.text,
      );
      await dbHelper.insertUser(user: user);
      Fluttertoast.showToast(msg: "User Created Successfully");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create User")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Name"),
              validator: (val) => val!.isEmpty ? "Enter name" : null,
            ),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: "Phone"),
              validator: (val) => val!.isEmpty ? "Enter phone" : null,
            ),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(labelText: "Location"),
              validator: (val) => val!.isEmpty ? "Enter location" : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveUser, child: const Text("Save"))
          ]),
        ),
      ),
    );
  }
}
