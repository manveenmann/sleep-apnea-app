class AppUser {
  String name;
  String phone;
  String email;
  String gender;

  AppUser({
    required this.name,
    required this.phone,
    required this.email,
    required this.gender,
  });

  static AppUser getAppUserEmptyObject() {
    return AppUser(name: "", phone: "", email: "", gender: "");
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'phone': phone, 'email': email, 'gender': gender};
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      name: map['name'] ?? "",
      phone: map['phone'] ?? "",
      email: map['email'] ?? "",
      gender: map['gender'] ?? "",
    );
  }
}
