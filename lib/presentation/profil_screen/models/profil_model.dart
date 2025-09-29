class ProfilModel {
  final String? id;
  final String? phone_number;
  final String? birthday;
  final String? user_type;
  final String? firstname;
  final String? lastname;
  final String? sponsorship_code;

  ProfilModel({
    this.id,
    this.phone_number,
    this.birthday,
    this.user_type,
    this.firstname,
    this.lastname,
    this.sponsorship_code,
});

  factory ProfilModel.fromJson(Map<String, dynamic> json) {
    return ProfilModel(
      id: json['_id'],
      phone_number: json['phone_number'],
      birthday: json['birthday'],
      user_type: json['user_type'],
      firstname: json['firstname'],
      lastname: json['lastname'],
      sponsorship_code: json['sponsorship_code'],
    );
  }
}
