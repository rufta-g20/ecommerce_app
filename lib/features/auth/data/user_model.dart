class NameModel {
  final String firstname;
  final String lastname;

  NameModel({required this.firstname, required this.lastname});

  factory NameModel.fromJson(Map<String, dynamic> json) {
    return NameModel(
      firstname: json['firstname'] ?? '',
      lastname: json['lastname'] ?? '',
    );
  }
}

class AddressModel {
  final String city;
  final String street;
  final int number;
  final String zipcode;

  AddressModel({
    required this.city,
    required this.street,
    required this.number,
    required this.zipcode,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      city: json['city'] ?? '',
      street: json['street'] ?? '',
      number: json['number'] ?? 0,
      zipcode: json['zipcode'] ?? '',
    );
  }
}

class UserModel {
  final int id;
  final String email;
  final String username;
  final String phone;
  final NameModel name;
  final AddressModel address;

  UserModel({
    required this.id,
    required this.email,
    required this.username,
    required this.phone,
    required this.name,
    required this.address,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      email: json['email'] ?? '',
      username: json['username'] ?? '',
      phone: json['phone'] ?? '',
      name: json['name'] != null
          ? NameModel.fromJson(json['name'])
          : NameModel(firstname: '', lastname: ''),
      address: json['address'] != null
          ? AddressModel.fromJson(json['address'])
          : AddressModel(city: '', street: '', number: 0, zipcode: ''),
    );
  }
}
