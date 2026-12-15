

/// Represents a Product in the retail store
class Product {
  final int id;
  final String name;
  final double price;
  int stock; // Mutable stock quantity
  final String category;
  final DateTime dateAdded;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.category,
    required this.dateAdded,
  });

  @override
  String toString() =>
      'Product #$id: $name | Price: \$$price | Stock: $stock | Category: $category';
}

/// Represents a Customer
class Customer {
  final int id;
  final String name;
  final String phone;
  final String email;
  final DateTime registeredDate;
  double totalSpent;

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.registeredDate,
    this.totalSpent = 0.0,
  });

  @override
  String toString() =>
      'Customer #$id: $name | Phone: $phone | Email: $email | Total Spent: \$$totalSpent';
}

/// Represents a Sales Order
class Order {
  final int id;
  final int customerId;
  final int productId;
  final int quantity;
  final double totalPrice;
  final String status; // Pending, Confirmed, Shipped, Delivered, Cancelled
  final DateTime orderDate;

  Order({
    required this.id,
    required this.customerId,
    required this.productId,
    required this.quantity,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
  });

  @override
  String toString() =>
      'Order #$id | Customer #$customerId | Product #$productId | Qty: $quantity | Total: \$$totalPrice | Status: $status | Date: ${orderDate.toString().split(' ')[0]}';
}

/// Represents a Transaction/Receipt
class Transaction {
  final int id;
  final int orderId;
  final double amount;
  final String paymentMethod; // Cash, Credit Card, Debit Card, Digital
  final DateTime transactionDate;
  final String status; // Completed, Pending, Failed

  Transaction({
    required this.id,
    required this.orderId,
    required this.amount,
    required this.paymentMethod,
    required this.transactionDate,
    required this.status,
  });

  @override
  String toString() =>
      'Transaction #$id | Order #$orderId | Amount: \$$amount | Method: $paymentMethod | Status: $status';
}

/// Finds a product by ID in the product list
Product? findProductById(List<Product> products, int productId) {
  try {
    return products.firstWhere((p) => p.id == productId);
  } catch (e) {
    return null;
  }
}

/// Finds a customer by ID in the customer list
Customer? findCustomerById(List<Customer> customers, int customerId) {
  try {
    return customers.firstWhere((c) => c.id == customerId);
  } catch (e) {
    return null;
  }
}

/// Validates user input as a valid product ID
///
/// [input] The user input to parse
/// [productsList] The list of available products
/// Returns the parsed product ID if valid, null otherwise
int? validateProductId(String? input, List<Product> productsList) {
  int? chosenId = int.tryParse(input ?? '');
  if (chosenId != null && productsList.any((p) => p.id == chosenId)) {
    return chosenId;
  }
  return null;
}

/// Validates user input as a valid customer ID
///
/// [input] The user input to parse
/// [customersList] The list of customers
/// Returns the parsed customer ID if valid, null otherwise
int? validateCustomerId(String? input, List<Customer> customersList) {
  int? chosenId = int.tryParse(input ?? '');
  if (chosenId != null && customersList.any((c) => c.id == chosenId)) {
    return chosenId;
  }
  return null;
}

/// Parses a double from user input
///
/// [input] The user input to parse
/// Returns the parsed double if valid, null otherwise
double? parseAmount(String? input) {
  return double.tryParse(input ?? '');
}

/// Parses an integer from user input
///
/// [input] The user input to parse
/// Returns the parsed integer if valid, null otherwise
int? parseQuantity(String? input) {
  return int.tryParse(input ?? '');
}

/// Checks if product has sufficient stock for order
///
/// [product] The product to check
/// [quantity] The requested quantity
/// Returns true if stock is available, false otherwise
bool hassufficientStock(Product product, int quantity) {
  return product.stock >= quantity;
}

/// Updates product stock after order
///
/// [product] The product to update
/// [quantity] The quantity to deduct
void updateProductStock(Product product, int quantity) {
  product.stock -= quantity;
}

/// Calculates total orders for a customer
///
/// [orders] The list of all orders
/// [customerId] The customer ID to filter by
/// Returns count of orders
int getCustomerOrderCount(List<Order> orders, int customerId) {
  return orders.where((o) => o.customerId == customerId).length;
}

/// Calculates total spending by a customer
///
/// [orders] The list of all orders
/// [customerId] The customer ID to filter by
/// Returns total amount spent
double calculateCustomerTotalSpending(List<Order> orders, int customerId) {
  double total = 0.0;
  for (var order in orders) {
    if (order.customerId == customerId && order.status == 'Delivered') {
      total += order.totalPrice;
    }
  }
  return total;
}

/// Calculates total revenue from all orders
///
/// [orders] The list of all orders
/// Returns total revenue
double calculateTotalRevenue(List<Order> orders) {
  double total = 0.0;
  for (var order in orders) {
    if (order.status == 'Delivered') {
      total += order.totalPrice;
    }
  }
  return total;
}

/// Calculates average order value
///
/// [orders] The list of all orders
/// Returns average order value
double calculateAverageOrderValue(List<Order> orders) {
  if (orders.isEmpty) return 0.0;
  double total = calculateTotalRevenue(orders);
  int completedOrders = orders.where((o) => o.status == 'Delivered').length;
  return completedOrders > 0 ? total / completedOrders : 0.0;
}
