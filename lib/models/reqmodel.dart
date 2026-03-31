class ReqModel {
  final String? email;
  final String? password;

  ReqModel({this.email, this.password});

  factory ReqModel.fromJson(Map<String, dynamic> json) {
    return ReqModel(
      email: json['email'],
      password: json['password'],
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['email'] = email;
    data['password'] = password;
    return data;
  }
}