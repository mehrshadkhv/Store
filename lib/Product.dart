class Product{
  String _ProductName;
  int _Id;
  String _Price;
  String _Imageurl;
  bool _Off;
  String _Description;

  Product(this._ProductName, this._Id, this._Price, this._Imageurl, this._Off,
      this._Description);

  String get Description => _Description;

  bool get Off => _Off;

  String get Imageurl => _Imageurl;

  String get Price => _Price;

  int get Id => _Id;

  String get ProductName => _ProductName;
}