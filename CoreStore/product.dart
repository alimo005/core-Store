abstract class Product {
  // Constructor
  Product({
    required int id,
    required String name,
    required double price,
    required int quantity,
  }) {
    this.id = id;
    this.name = name;
    this.price = price;
    this.quantity = quantity;
  }

  // Properties
  int? _id;
  String? _name;
  double? _price;
  int? _quantity;

  // Setters

  set id(int id) {
    if (id < 1) {
      print("Wrong entry , The ID number must be greater than 1");
    } else {
      this._id = id;
    }
  }

  set name(String name) {
    this._name = name;
  }

  set price(double price) {
    if (price < 1) {
      print("Incorrect entry; the product price is at least 1 dollar");
    } else {
      this._price = price;
    }
  }

  set quantity(int quantity) {
    this._quantity = quantity;
  }

  // Getters

  int get id => this._id!;

  String get name => this._name!;

  double get price => this._price!;

  int get quantity => this._quantity!;

  // Methods

  void displayDetails() {
    print("=" * 60);
    print("Product Details \n");
    print(
      " id : $id || name : $name || Price : $price || quantity : $quantity",
    );
    print("=" * 60);
  }
}
