class UserModel {
  final String rationCard;
  final String name;
  final String mobile;
  final String dob;

  UserModel({
    required this.rationCard,
    required this.name,
    required this.mobile,
    required this.dob,
  });

  Map<String, String> toMap() {
    return {
      'rationCard': rationCard,
      'name': name,
      'mobile': mobile,
      'dob': dob,
    };
  }
}
