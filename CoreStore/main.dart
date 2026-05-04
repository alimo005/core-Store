import 'dart:io';
import 'store.dart';
import 'foodProduct.dart';
import 'cleaningProduct.dart';

void main() {
  Store myStore = Store();

  // --- بضاعة افتتاحية ---
  myStore.addInitialProduct(
    FoodProduct(
      id: 1,
      name: "Milk",
      price: 5.0,
      quantity: 10,
      weight: 1.0,
      expiryDate: DateTime(2026, 12, 1),
    ),
  );

  while (true) {
    print(
      "\n1. Display | 2. Search | 3. Buy/Add | 4. Sell | 5. Clean | 6. Exit",
    );
    stdout.write("Choice: ");
    String choice = stdin.readLineSync() ?? "";

    if (choice == '6') break;

    switch (choice) {
      case '1':
        myStore.displayAllProducts();
        break;

      case '2':
        stdout.write("Enter product name: ");
        String name = stdin.readLineSync() ?? "";
        var p = myStore.findProductByName(name);
        if (p != null) {
          p.displayDetails();
        } else {
          print("Product not found.");
        }
        break;

      case '3':
        stdout.write("Enter the product name you want to buy/add: ");
        String name = stdin.readLineSync() ?? "";

        // 1. نبحث أولاً هل المنتج موجود؟
        var existing = myStore.findProductByName(name);

        if (existing != null) {
          // حالة المنتج موجود: فقط نطلب الكمية الجديدة
          print(
            "Product '$name' already exists. Current quantity: ${existing.quantity}",
          );
          stdout.write("How many units are you adding? ");
          int extraQty = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

          if (extraQty > 0) {
            existing.quantity += extraQty; // زيادة مباشرة
            print("Stock updated successfully!");
          }
        } else {
          // حالة المنتج جديد: نطلب التفاصيل بناءً على النوع
          print("\n--- New Product Detected ---");
          print("Choose category: (1) Food  (2) Cleaning");
          String type = stdin.readLineSync() ?? "";

          print("Enter ID:");
          int id = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
          print("Enter Price:");
          double price = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;
          print("Enter Quantity:");
          int qty = int.tryParse(stdin.readLineSync() ?? "") ?? 0;

          if (type == '1') {
            // تفاصيل خاصة بمنتجات الطعام
            print("Enter Weight (kg):");
            double weight = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;
            print("Enter Expiry Date (YYYY-MM-DD):");
            DateTime exp =
                DateTime.tryParse(stdin.readLineSync() ?? "") ?? DateTime.now();

            // نرسل الكائن جاهزاً للمخزن
            myStore.addFoodProduct(
              FoodProduct(
                id: id,
                name: name,
                price: price,
                quantity: qty,
                weight: weight,
                expiryDate: exp,
              ),
            );
          } else if (type == '2') {
            // تفاصيل خاصة بمنتجات التنظيف
            myStore.addCleaningProduct(
              CleaningProduct(id: id, name: name, price: price, quantity: qty),
            );
          } else {
            print("Invalid category. Addition cancelled.");
          }
        }
        break;

      case '4': // مثال على البيع بدون تكرار
        stdout.write("Enter product name to sell: ");
        String name = stdin.readLineSync() ?? "";
        var p = myStore.findProductByName(name);

        if (p != null) {
          print("Available: ${p.quantity}. How many to sell?");
          int qty = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
          if (qty <= p.quantity && qty > 0) {
            myStore.executeSale(p, qty);
          } else {
            print("Invalid quantity.");
          }
        } else {
          print("Product not found.");
        }
        break;

      case '5':
        print("\n--- Starting Expiry Date Check ---");
        // استدعاء الدالة التي كتبناها في كلاس Store
        myStore.removeExpiredProducts();
        break;

      // ... يمكنك إكمال باقي الحالات بنفس النمط
    }
  }
}
