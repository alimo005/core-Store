import 'product.dart';
import 'cleaningProduct.dart';
import 'foodProduct.dart';

class Store {
  List<Product> _productList = [];

  void addInitialProduct(Product p) {
    _productList.add(p);
  }

  void displayAllProducts() {
    if (_productList.isEmpty) {
      print("\n--- The warehouse is currently empty ---");
    } else {
      print("\n--- Current Inventory ---");
      for (var product in _productList) {
        product.displayDetails();
      }
    }
  }

  Product? findProductByName(String name) {
    for (var product in _productList) {
      if (product.name.toLowerCase() == name.toLowerCase()) {
        return product; 
      }
    }
    return null; 
  }

  void addFoodProduct(FoodProduct product) {
    _productList.add(product);
    print("${product.name} added successfully!");
  }

  void addCleaningProduct(CleaningProduct product) {
    _productList.add(product);
    print("${product.name} added successfully!");
  }

  void executeSale(Product product, int quantity) {
    product.quantity -= quantity;
    print("Sale confirmed. Remaining: ${product.quantity}");
  }

  void removeExpiredProducts() {
    bool itemsRemoved = false;
    _productList.removeWhere((product) {
      if (product is FoodProduct) {
        if (DateTime.now().isAfter(product.expiryDate)) {
          print("Removing expired item: ${product.name}");
          itemsRemoved = true;
          return true;
        }
      }
      return false;
    });

    if (!itemsRemoved) {
      print("No expired products found.");
    } else {
      print("Inventory cleanup finished.");
    }
  }
}