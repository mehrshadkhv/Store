class LoginResponseModel {
  late int _result;
  late String _message;

  LoginResponseModel(this._result, this._message);

  // ignore: unnecessary_getters_setters
  int get result => _result;

  set result(int value) {
    _result = value;
  }

  // ignore: unnecessary_getters_setters
  String get message => _message;

  set message(String value) {
    _message = value;
  }
}
