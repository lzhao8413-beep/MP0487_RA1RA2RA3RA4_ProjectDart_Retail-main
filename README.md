# RetailFlow - Retail Business Management System
<img width="518" height="293" alt="image" src="https://github.com/user-attachments/assets/c41bde9d-9ead-4228-86ed-86972e855aca" />

A comprehensive command-line retail management application built with Dart. This application demonstrates interactive CLI development, collection management, order processing, inventory tracking, and business analytics for modern retail operations.

## Project Focus

RetailFlow provides a complete retail business management solution with:
- **Inventory Management**: Manage product catalog with pricing, stock levels, and categories
- **Order Processing**: Create and track customer orders with real-time stock updates
- **Customer Management**: Register and track customer information and purchase history
- **Sales Analytics**: View revenue metrics, order distribution, and customer spending analysis
- **Transaction Tracking**: Record and manage payment transactions for all orders
- **Command-line Interface**: User-friendly interactive menu for all retail operations

## Features

### Product Inventory
- Add and manage products with name, price, and stock levels
- Organize products by category
- Real-time stock updates on order placement
- View complete product catalog with availability status

### Customer Management
- Register new customers with contact information
- Track customer purchase history and total spending
- Automatic customer registration on first order
- View all registered customers and their metrics

### Order Processing
- Create orders with automatic stock validation
- Prevent overselling with inventory checks
- Support multiple orders per customer
- Track order status (Pending, Confirmed, Shipped, Delivered, Cancelled)

### Sales Analytics & Reporting
- Calculate total revenue from completed orders
- Analyze average order value
- View order status distribution
- Track customer spending patterns
- Generate comprehensive sales reports

### Transactions
- Record payment transactions for each order
- Support multiple payment methods (Cash, Credit Card, Debit Card, Digital)
- Track transaction completion status

## Project Structure

```
retail_manager/
├── bin/
│   └── main.dart              # Application entry point
├── lib/
│   └── src/
│       ├── constants.dart      # Application constants and messages
│       └── internal.dart       # Domain models and helper functions
├── test/
│   └── retail_test.dart        # Unit tests for models and functions
├── pubspec.yaml               # Project configuration
└── README.md                  # This file
```

## Data Models

### Product
Represents a product in the retail inventory:
```dart
Product(
  id: 101,
  name: 'Wireless Mouse',
  price: 29.99,
  stock: 150,
  category: 'Electronics',
  dateAdded: DateTime.now(),
)
```

### Customer
Represents a customer profile:
```dart
Customer(
  id: 1001,
  name: 'John Smith',
  phone: '555-1234',
  email: 'john.smith@email.com',
  registeredDate: DateTime.now(),
  totalSpent: 450.50,
)
```

### Order
Represents a sales order:
```dart
Order(
  id: 5001,
  customerId: 1001,
  productId: 101,
  quantity: 2,
  totalPrice: 59.98,
  status: 'Delivered',
  orderDate: DateTime.now(),
)
```

### Transaction
Represents a payment transaction:
```dart
Transaction(
  id: 9001,
  orderId: 5001,
  amount: 59.98,
  paymentMethod: 'Credit Card',
  transactionDate: DateTime.now(),
  status: 'Completed',
)
```

## How to Run the Project Locally

### 1. Get Dependencies
First, fetch all project dependencies:

```bash
dart pub get
```

### 2. Run the Application
Execute the main application with:

```bash
dart run bin/main.dart
```

## How to Run the Project Locally

### 1. Get Dependencies
First, fetch all project dependencies:

```bash
dart pub get
```

### 2. Run the Application
Execute the main application with:

```bash
dart run bin/main.dart
```

Or alternatively:

```bash
dart run
```

The application will start an interactive command-line menu where you can:
- Manage products and inventory with real-time stock updates
- Create and process customer orders
- View all placed orders with status tracking
- Register and manage customer profiles
- Generate comprehensive sales reports and analytics
- Exit the application

## How to Launch Tests Locally

### Run All Tests
Execute the complete test suite:

```bash
dart test
```

### Run Tests with Verbose Output
For detailed test execution information:

```bash
dart test -v
```

### Run Specific Test File
To run only the retail management tests:

```bash
dart test test/retail_test.dart
```

## Dependencies

- **lints**: ^6.0.0 - Dart linting rules for code quality
- **test**: ^1.25.6 - Testing framework for Dart

## Key Functions

### Inventory Management
- `findProductById(products, productId)` - Locate products by ID
- `hassufficientStock(product, quantity)` - Check stock availability
- `updateProductStock(product, quantity)` - Deduct stock after order

### Customer Management
- `findCustomerById(customers, customerId)` - Find customer by ID
- `getCustomerOrderCount(orders, customerId)` - Count customer's orders
- `calculateCustomerTotalSpending(orders, customerId)` - Sum customer spending

### Order Processing
- `validateProductId(input, productsList)` - Validate product selection
- `parseQuantity(input)` - Parse order quantity from user input

### Sales Analytics
- `calculateTotalRevenue(orders)` - Sum all delivered order revenue
- `calculateAverageOrderValue(orders)` - Calculate average transaction value

## Sample Menu Flow

1. **Manage Products & Inventory** - Add or view products with stock levels
2. **Create New Order** - Place orders with automatic stock deduction
3. **View Orders** - Display all orders with status and customer info
4. **Manage Customers** - View customer profiles and spending history
5. **View Sales Report** - Analyze revenue, order distribution, and trends
6. **Exit** - Close the application

## Example Usage

```
=== Welcome to RetailFlow - Retail Business Management System ===

--- MAIN MENU ---
1. Manage Products & Inventory
2. Create New Order
3. View Orders
4. Manage Customers
5. View Sales Report
6. Exit
Please select an option (1-6): 2

--- Create New Order ---
Enter customer name: John Smith
Enter customer phone: 555-1234
Enter Product ID: 101
Enter quantity to order: 2

--> [Success] Order placed successfully!
Order Details:
  - Customer: John Smith
  - Product: Wireless Mouse
  - Quantity: 2
  - Total: $59.98
```

## Future Enhancements

- Database integration for persistent storage
- Multi-user authentication and role-based access
- Advanced inventory forecasting and alerts
- Customer loyalty and discount programs
- Barcode/QR code scanning for products
- Mobile app integration
- Email notifications for order status
- Comprehensive financial reporting

## License

This project is open source and available under the MIT License.

