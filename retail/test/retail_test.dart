import 'package:retail_manager/src/internal.dart';
import 'package:retail_manager/src/constants.dart';
import 'package:test/test.dart';

void main() {
  group('Retail Domain Models', () {
    test('Product should be created with correct properties', () {
      final product = Product(
        id: AppConstants.defaultProduct1Id,
        name: AppConstants.defaultProduct1Name,
        price: AppConstants.defaultProduct1Price,
        stock: AppConstants.defaultProduct1Stock,
        category: AppConstants.defaultProduct1Category,
        dateAdded: DateTime(2024, 1, 15),
      );
      expect(product.id, AppConstants.defaultProduct1Id);
      expect(product.name, AppConstants.defaultProduct1Name);
      expect(product.price, AppConstants.defaultProduct1Price);
      expect(product.stock, AppConstants.defaultProduct1Stock);
      expect(product.category, AppConstants.defaultProduct1Category);
    });

    test('Customer should be created with correct properties', () {
      final customer = Customer(
        id: 1001,
        name: 'John Smith',
        phone: '555-1234',
        email: 'john.smith@email.com',
        registeredDate: DateTime(2024, 1, 10),
        totalSpent: 450.50,
      );
      expect(customer.id, 1001);
      expect(customer.name, 'John Smith');
      expect(customer.phone, '555-1234');
      expect(customer.totalSpent, 450.50);
    });

    test('Order should be created with correct properties', () {
      final order = Order(
        id: 5001,
        customerId: 1001,
        productId: 101,
        quantity: 2,
        totalPrice: 59.98,
        status: 'Delivered',
        orderDate: DateTime(2024, 10, 1),
      );
      expect(order.id, 5001);
      expect(order.customerId, 1001);
      expect(order.productId, 101);
      expect(order.quantity, 2);
      expect(order.status, 'Delivered');
    });

    test('Transaction should be created with correct properties', () {
      final transaction = Transaction(
        id: 9001,
        orderId: 5001,
        amount: 59.98,
        paymentMethod: 'Credit Card',
        transactionDate: DateTime(2024, 10, 1),
        status: 'Completed',
      );
      expect(transaction.id, 9001);
      expect(transaction.orderId, 5001);
      expect(transaction.amount, 59.98);
      expect(transaction.paymentMethod, 'Credit Card');
      expect(transaction.status, 'Completed');
    });
  });

  group('Retail Helper Functions', () {
    test('findProductById should return product when exists', () {
      final products = [
        Product(
          id: 101,
          name: 'Mouse',
          price: 29.99,
          stock: 100,
          category: 'Electronics',
          dateAdded: DateTime.now(),
        ),
      ];
      final result = findProductById(products, 101);
      expect(result, isNotNull);
      expect(result!.name, 'Mouse');
    });

    test('findProductById should return null when product does not exist', () {
      final products = [
        Product(
          id: 101,
          name: 'Mouse',
          price: 29.99,
          stock: 100,
          category: 'Electronics',
          dateAdded: DateTime.now(),
        ),
      ];
      final result = findProductById(products, 999);
      expect(result, isNull);
    });

    test('findCustomerById should return customer when exists', () {
      final customers = [
        Customer(
          id: 1001,
          name: 'John Smith',
          phone: '555-1234',
          email: 'john@email.com',
          registeredDate: DateTime.now(),
        ),
      ];
      final result = findCustomerById(customers, 1001);
      expect(result, isNotNull);
      expect(result!.name, 'John Smith');
    });

    test('findCustomerById should return null when customer does not exist', () {
      final customers = [
        Customer(
          id: 1001,
          name: 'John Smith',
          phone: '555-1234',
          email: 'john@email.com',
          registeredDate: DateTime.now(),
        ),
      ];
      final result = findCustomerById(customers, 9999);
      expect(result, isNull);
    });

    test('hassufficientStock should return true when stock is available', () {
      final product = Product(
        id: 101,
        name: 'Mouse',
        price: 29.99,
        stock: 100,
        category: 'Electronics',
        dateAdded: DateTime.now(),
      );
      expect(hassufficientStock(product, 50), isTrue);
    });

    test('hassufficientStock should return false when stock is insufficient', () {
      final product = Product(
        id: 101,
        name: 'Mouse',
        price: 29.99,
        stock: 10,
        category: 'Electronics',
        dateAdded: DateTime.now(),
      );
      expect(hassufficientStock(product, 50), isFalse);
    });

    test('updateProductStock should decrease stock correctly', () {
      final product = Product(
        id: 101,
        name: 'Mouse',
        price: 29.99,
        stock: 100,
        category: 'Electronics',
        dateAdded: DateTime.now(),
      );
      updateProductStock(product, 25);
      expect(product.stock, 75);
    });

    test('calculateTotalRevenue should sum all delivered orders', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1002,
          productId: 102,
          quantity: 5,
          totalPrice: 74.95,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1003,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Pending',
          orderDate: DateTime.now(),
        ),
      ];
      final revenue = calculateTotalRevenue(orders);
      expect(revenue, 134.93);
    });

    test('calculateAverageOrderValue should calculate correctly', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1002,
          productId: 102,
          quantity: 5,
          totalPrice: 74.95,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
      ];
      final avgValue = calculateAverageOrderValue(orders);
      expect(avgValue, 67.465);
    });

    test('calculateCustomerTotalSpending should sum customer orders', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1001,
          productId: 102,
          quantity: 1,
          totalPrice: 14.99,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1002,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
      ];
      final spending = calculateCustomerTotalSpending(orders, 1001);
      expect(spending, 74.97);
    });

    test('getCustomerOrderCount should return correct count', () {
      final orders = [
        Order(
          id: 5001,
          customerId: 1001,
          productId: 101,
          quantity: 2,
          totalPrice: 59.98,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5002,
          customerId: 1001,
          productId: 102,
          quantity: 1,
          totalPrice: 14.99,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
        Order(
          id: 5003,
          customerId: 1002,
          productId: 103,
          quantity: 1,
          totalPrice: 89.99,
          status: 'Delivered',
          orderDate: DateTime.now(),
        ),
      ];
      expect(getCustomerOrderCount(orders, 1001), 2);
      expect(getCustomerOrderCount(orders, 1002), 1);
      expect(getCustomerOrderCount(orders, 9999), 0);
    });
  });
}
