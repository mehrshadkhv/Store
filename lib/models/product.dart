class Product {
  final String _productName;
  final int _id;
  final String _price;
  String _imageurl;
  final bool _off;
  final String _description;

  Product(this._productName, this._id, this._price, this._imageurl, this._off,
      this._description);

  String get description => _description;

  bool get off => _off;

  String get Imageurl {
    final uri = Uri.tryParse(_imageurl);
    if (uri != null && uri.host == 'welearn.site') {
      return uri.replace(scheme: 'https', host: 'welearn.ir').toString();
    }
    return _imageurl;
  }

  String get price => _price;

  int get id => _id;

  String get productName => _productName;
}
