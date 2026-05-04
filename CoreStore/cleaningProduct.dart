import 'product.dart';

class CleaningProduct extends Product {

  // Constructor 

  CleaningProduct({
    required super.id,
    required super.name,
    required super.price,
    required super.quantity,
  });


  @override
  void displayDetails(){
    super.displayDetails();
  }
}
