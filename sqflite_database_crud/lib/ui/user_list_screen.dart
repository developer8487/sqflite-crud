import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../database_helper/db_helper.dart';
import '../model/user_model.dart';
import 'edit_user_screen.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final DBHelper dbHelper = DBHelper();
  List<User> users = [];

  _loadUsers() async {
    var list = await dbHelper.getUsers();
    setState(() {
      users = list;
    });
  }

  _deleteUser(int id) async {
    await dbHelper.deleteUser(id);
    Fluttertoast.showToast(msg: "User Deleted");
    _loadUsers();
  }

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User List")),
      body: users.isEmpty
          ? const Center(child: Text("No Users Found"))
          : ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            User user = users[index];
            return Card(
              child: ListTile(
                title: Text(user.name),
                subtitle: Text("${user.phone} | ${user.location}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () async {
                        await Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => EditUserScreen(user: user)));
                        _loadUsers();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteUser(user.id!),
                    ),
                  ],
                ),
              ),
            );
          }),
    );
  }
}
