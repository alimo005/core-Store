abstract class Product {
  Product(this._id, this._name, this._price, this._quantity);

  // Properties

  int _id;
  String _name;
  double _price;
  int _quantity;

  // Setters

  set id(int id) {
    this._id = id;
  }

  set name(String name) {
    this._name = name;
  }

  set price(double price) {
    this._price = price;
  }

  set quantity(int quantity) {
    this._quantity = quantity;
  }

  // Getters

  int get id => this._id;

  String get name => this._name;

  double get price => this._price;

  int get quantity => this._quantity;

  // Methods

  void displayDetails() {
    print(
      "==============================================================================\n",
    );
    print("Product Details \n");
    print(
      " id : $id || name : $name || Price : $price || quantity : $quantity",
    );
    print(
      "==============================================================================\n",
    );
  }
}
