import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sqflite_database_crud/model/user_model.dart';

import '../database_helper/db_helper.dart';

class EditUserScreen extends StatefulWidget {
  final User user;
  const EditUserScreen({super.key, required this.user});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _locationController;
  final DBHelper dbHelper = DBHelper();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _phoneController = TextEditingController(text: widget.user.phone);
    _locationController = TextEditingController(text: widget.user.location);
  }

  _updateUser() async {
    if (_formKey.currentState!.validate()) {
      User updatedUser = User(
        id: widget.user.id,
        name: _nameController.text,
        phone: _phoneController.text,
        location: _locationController.text,
      );
      await dbHelper.updateUser(updatedUser);
      Fluttertoast.showToast(msg: "User Updated Successfully");
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit User")),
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
            ElevatedButton(onPressed: _updateUser, child: const Text("Update"))
          ]),
        ),
      ),
    );
  }
}
