class User {
  int? id;
  String name;
  String phone;
  String location;

  User({this.id, required this.name, required this.phone, required this.location});

  factory User.fromMap(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      phone: json['phone'],
      location: json['location'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'location': location,
    };
  }
}
