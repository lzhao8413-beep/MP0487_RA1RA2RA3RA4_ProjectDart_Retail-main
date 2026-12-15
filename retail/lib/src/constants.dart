/// App constants for hardcoded strings and values
class AppConstants {
  // ===== Welcome & Main Menu Messages =====
  static const String welcomeMessage = '=== Welcome to RetailFlow - Retail Business Management System ===';
  static const String mainMenuTitle = '--- MAIN MENU ---';
  static const String menuOption1 = '1. Manage Products & Inventory';
  static const String menuOption2 = '2. Create New Order';
  static const String menuOption3 = '3. View Orders';
  static const String menuOption4 = '4. Manage Customers';
  static const String menuOption5 = '5. View Sales Report';
  static const String menuOption6 = '6. Exit';
  static const String menuPrompt = 'Please select an option (1-6): ';

  // ===== Product & Inventory Messages =====
  static const String productsTitle = '--- Product Inventory ---';
  static const String productsSeparator = '============================================================';
  static const String noProductsMessage = '(No products available)';
  static const String enterProductNamePrompt = 'Enter product name: ';
  static const String enterProductPricePrompt = 'Enter product price (\$): ';
  static const String enterProductQuantityPrompt = 'Enter initial quantity: ';
  static const String enterProductCategoryPrompt = 'Enter product category: ';

  // ===== Orders Messages =====
  static const String ordersTitle = '--- Sales Orders ---';
  static const String ordersSeparator = '============================================================';
  static const String noOrdersMessage = '(No orders placed)';
  static const String enterCustomerNamePrompt = 'Enter customer name: ';
  static const String enterCustomerPhonePrompt = 'Enter customer phone: ';
  static const String enterProductIdPrompt = 'Enter Product ID: ';
  static const String enterOrderQuantityPrompt = 'Enter quantity to order: ';

  // ===== Customers Messages =====
  static const String customersTitle = '--- Customer List ---';
  static const String customersSeparator = '============================================================';
  static const String noCustomersMessage = '(No customers registered)';

  // ===== Sales Report Messages =====
  static const String salesReportTitle = '--- Sales Report ---';
  static const String totalRevenueLabel = 'Total Revenue: ';
  static const String totalOrdersLabel = 'Total Orders: ';
  static const String averageOrderValueLabel = 'Average Order Value: ';

  // ===== Success & Error Messages =====
  static const String productCreatedSuccess = '--> [Success] Product created with ID: {0}';
  static const String orderCreatedSuccess = '--> [Success] Order placed successfully!';
  static const String customerAddedSuccess = '--> [Success] Customer registered with ID: {0}';
  static const String insufficientStockError = '--> [Error] Insufficient stock for this product.';
  static const String invalidProductIdError = '--> [Error] Invalid Product ID. Please try again.';
  static const String invalidCustomerIdError = '--> [Error] Invalid Customer ID. Please try again.';
  static const String invalidMenuChoiceError = '--> [Error] Invalid choice. Please enter a number between 1 and 6.';
  static const String sessionExitMessage = '\nThank you for using RetailFlow. Goodbye!';

  // ===== Default Products =====
  static const int defaultProduct1Id = 101;
  static const String defaultProduct1Name = 'Wireless Mouse';
  static const double defaultProduct1Price = 29.99;
  static const int defaultProduct1Stock = 150;
  static const String defaultProduct1Category = 'Electronics';

  static const int defaultProduct2Id = 102;
  static const String defaultProduct2Name = 'USB-C Cable';
  static const double defaultProduct2Price = 14.99;
  static const int defaultProduct2Stock = 300;
  static const String defaultProduct2Category = 'Accessories';

  static const int defaultProduct3Id = 103;
  static const String defaultProduct3Name = 'Mechanical Keyboard';
  static const double defaultProduct3Price = 89.99;
  static const int defaultProduct3Stock = 75;
  static const String defaultProduct3Category = 'Electronics';
}
