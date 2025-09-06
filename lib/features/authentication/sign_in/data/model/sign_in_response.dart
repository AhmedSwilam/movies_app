class UserSignInResponse {
  bool? isSuccess;
  Data? data;
  String? message;
  Null? referenceNo;
  Null? errors;
  Null? propErrors;
  Null? queryOptions;

  UserSignInResponse(
      {this.isSuccess,
        this.data,
        this.message,
        this.referenceNo,
        this.errors,
        this.propErrors,
        this.queryOptions});

  UserSignInResponse.fromJson(Map<String, dynamic> json) {
    isSuccess = json['isSuccess'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    referenceNo = json['referenceNo'];
    errors = json['errors'];
    propErrors = json['propErrors'];
    queryOptions = json['queryOptions'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['isSuccess'] = isSuccess;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    data['referenceNo'] = referenceNo;
    data['errors'] = errors;
    data['propErrors'] = propErrors;
    data['queryOptions'] = queryOptions;
    return data;
  }
}

class Data {
  int? userType;
  TokenUser? tokenUser;
  String? fullName;
  int? season;

  Data({this.userType, this.tokenUser, this.fullName, this.season});

  Data.fromJson(Map<String, dynamic> json) {
    userType = json['userType'];
    tokenUser = json['tokenUser'] != null
        ? TokenUser.fromJson(json['tokenUser'])
        : null;
    fullName = json['fullName'];
    season = json['season'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userType'] = userType;
    if (tokenUser != null) {
      data['tokenUser'] = tokenUser!.toJson();
    }
    data['fullName'] = fullName;
    data['season'] = season;
    return data;
  }
}

class TokenUser {
  String? token;
  String? expireDate;
  String? refreshToken;
  String? expiredRefreshTokenDate;

  TokenUser(
      {this.token,
        this.expireDate,
        this.refreshToken,
        this.expiredRefreshTokenDate});

  TokenUser.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    expireDate = json['expireDate'];
    refreshToken = json['refreshToken'];
    expiredRefreshTokenDate = json['expiredRefreshTokenDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['token'] = token;
    data['expireDate'] = expireDate;
    data['refreshToken'] = refreshToken;
    data['expiredRefreshTokenDate'] = expiredRefreshTokenDate;
    return data;
  }
}