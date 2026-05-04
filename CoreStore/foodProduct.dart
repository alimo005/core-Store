import 'product.dart';


class FoodProduct extends Product {
  FoodProduct({
    required super.id,
    required super.name,
    required super.price,
    required super.quantity,
    required double weight,
    required DateTime expiryDate,
  }) {
    this.weight = weight;
    this.expiryDate = expiryDate;
  }

  // Properties
  DateTime? _expiryDate;

  double? _weight;

  // Setters

  set weight(double value) {
    if (value > 0.0) {
      this._weight = value;
    }
  }

  set expiryDate(DateTime expirydate_Value) {
    this._expiryDate = expirydate_Value;
  }

  // Getters

  double get weight => this._weight!;

  DateTime get expiryDate => this._expiryDate!;

  String get status {
    if (DateTime.now().isAfter(expiryDate)) {
      return "Expired (Not suitable for use)";
    } else {
      return "Valid (Safe to use)";
    }
  }

  @override
  void displayDetails() {
    super.displayDetails();

    print(" || Weight: ${weight}kg");
    print(
      " || Expiry Date: ${expiryDate.year}-${expiryDate.month}-${expiryDate.day}",
    );
    print(" || Status: $status");
    print("=" * 60);
  }
}
