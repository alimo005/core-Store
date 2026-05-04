import 'product.dart';
import 'cleaningProduct.dart';
import 'foodProduct.dart';

class Store {
  List<Product> _productList = [];

  // دالة لإضافة البيانات الافتتاحية من الـ main
  void addInitialProduct(Product p) {
    _productList.add(p);
  }

  // 1. عرض جميع المنتجات (تبقى كما هي لأنها وظيفة عرض)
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

  // 2. البحث عن منتج (أصبحت تأخذ الاسم وتبحث فقط)
  Product? findProductByName(String name) {
    for (var product in _productList) {
      if (product.name.toLowerCase() == name.toLowerCase()) {
        return product; // نرجع المنتج نفسه إذا وجدناه
      }
    }
    return null; // نرجع null إذا لم نجد شيئاً
  }

  // 3. إضافة منتج طعام جاهز للقائمة
  void addFoodProduct(FoodProduct product) {
    _productList.add(product);
    print("${product.name} added successfully!");
  }

  // 4. إضافة منتج تنظيف جاهز للقائمة
  void addCleaningProduct(CleaningProduct product) {
    _productList.add(product);
    print("${product.name} added successfully!");
  }

  // 5. عملية البيع (تأخذ المنتج والكمية وتنفذ الحسم)
  void executeSale(Product product, int quantity) {
    product.quantity -= quantity;
    print("Sale confirmed. Remaining: ${product.quantity}");
  }

  // 6. حذف التالف (تبقى كما هي لأنها عملية آلية)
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