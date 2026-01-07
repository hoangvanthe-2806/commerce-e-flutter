/// API Endpoints for E-commerce Backend
class ApiEndpoints {
  // Base URL - Change this when deploying
  static const String baseUrl = 'http://10.0.2.2:8080/api'; // For Android Emulator
  // static const String baseUrl = 'http://localhost:8080/api'; // For Web/iOS Simulator
  
  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  
  // User Endpoints
  static const String users = '/users';
  static String userById(int id) => '/users/$id';
  static String userRoles(int userId) => '/users/$userId/roles';
  
  // Product Endpoints
  static const String products = '/products';
  static String productById(int id) => '/products/$id';
  static String productsByCategory(int categoryId) => '/products/category/$categoryId';
  static String productImages(int productId) => '/products/$productId/images';
  static String productImageUpload(int productId) => '/products/$productId/images/upload';
  static String productImageDelete(int productId, int imageId) => '/products/$productId/images/$imageId';
  
  // Category Endpoints
  static const String categories = '/categories';
  static const String categoryTree = '/categories/tree';
  static String categoryById(int id) => '/categories/$id';
  static String childCategories(int parentId) => '/categories/parent/$parentId';
  
  // Cart Endpoints
  static const String cart = '/cart';
  static String cartById(int id) => '/cart/$id';
  static String cartByUser(int userId) => '/cart/user/$userId';
  static const String cartAdd = '/cart/add';
  static String cartUpdateQuantity(int id) => '/cart/$id/quantity';
  static String cartRemoveProduct(int userId, int productId) => '/cart/user/$userId/product/$productId';
  static String cartClear(int userId) => '/cart/user/$userId/clear';
  
  // Order Endpoints
  static const String orders = '/orders';
  static String orderById(int id) => '/orders/$id';
  static String orderByNumber(String orderNumber) => '/orders/number/$orderNumber';
  static String ordersByUser(int userId) => '/orders/user/$userId';
  static String ordersByUserAndStatus(int userId, String status) => '/orders/user/$userId/status/$status';
  static String ordersByStatus(String status) => '/orders/status/$status';
  static const String checkout = '/orders/checkout';
  static String orderStatus(int id) => '/orders/$id/status';
  static String orderPaymentStatus(int id) => '/orders/$id/payment-status';
  
  // Order Item Endpoints
  static const String orderItems = '/order-items';
  static String orderItemById(int id) => '/order-items/$id';
  static String orderItemsByOrder(int orderId) => '/order-items/order/$orderId';
  static String orderItemsByProduct(int productId) => '/order-items/product/$productId';
  
  // Address Endpoints
  static const String addresses = '/addresses';
  static String addressById(int id) => '/addresses/$id';
  static String addressesByUser(int userId) => '/addresses/user/$userId';
  static String defaultAddress(int userId) => '/addresses/user/$userId/default';
  static String setDefaultAddress(int userId, int addressId) => '/addresses/user/$userId/default/$addressId';
  
  // Payment Endpoints
  static const String payments = '/payments';
  static String paymentById(int id) => '/payments/$id';
  static String paymentsByOrder(int orderId) => '/payments/order/$orderId';
  static String paymentsByUser(int userId) => '/payments/user/$userId';
  static String paymentByTransaction(String transactionId) => '/payments/transaction/$transactionId';
  static String paymentsByStatus(String status) => '/payments/status/$status';
  static String paymentStatus(int id) => '/payments/$id/status';
  
  // Review Endpoints
  static const String reviews = '/reviews';
  static String reviewById(int id) => '/reviews/$id';
  static String reviewsByProduct(int productId) => '/reviews/product/$productId';
  static String approvedReviews(int productId) => '/reviews/product/$productId/approved';
  static String reviewsByRating(int productId, int rating) => '/reviews/product/$productId/rating/$rating';
  static String averageRating(int productId) => '/reviews/product/$productId/average-rating';
  static String reviewCount(int productId) => '/reviews/product/$productId/count';
  static String reviewsByUser(int userId) => '/reviews/user/$userId';
  static String reviewsByStatus(String status) => '/reviews/status/$status';
  static String reviewStatus(int id) => '/reviews/$id/status';
  static String reviewReply(int id) => '/reviews/$id/reply';
}
