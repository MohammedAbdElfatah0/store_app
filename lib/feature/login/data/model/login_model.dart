class LoginModel {
  final String accessToken;
  final String refreshToken;
  final String userName;
  final String fristName;
  final String lastName;

  LoginModel({
    required this.accessToken,
    required this.refreshToken,
    required this.userName,
    required this.fristName,
    required this.lastName,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) {
    return LoginModel(
      accessToken: json['accessToken'],
      refreshToken: json['refreshToken'],
      userName: json['userName'] ?? "",
      fristName: json['firstName'] ?? "",
      lastName: json['lastName'] ?? "",
    );
  }
}
