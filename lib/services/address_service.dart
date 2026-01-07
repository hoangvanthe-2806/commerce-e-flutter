import '../core/api/api_client.dart';
import '../core/api/api_endpoints.dart';
import '../models/address.dart';

class AddressService {
  final ApiClient _apiClient = ApiClient.instance;

  /// Get all addresses (Admin)
  Future<List<Address>> getAllAddresses() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.addresses);
      final List<dynamic> data = response.data;
      return data.map((e) => Address.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get address by ID
  Future<Address> getAddressById(int id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.addressById(id));
      return Address.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get addresses by user
  Future<List<Address>> getAddressesByUser(int userId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.addressesByUser(userId),
      );
      final List<dynamic> data = response.data;
      return data.map((e) => Address.fromJson(e)).toList();
    } catch (e) {
      rethrow;
    }
  }

  /// Get default address
  Future<Address?> getDefaultAddress(int userId) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.defaultAddress(userId),
      );
      return Address.fromJson(response.data);
    } catch (e) {
      return null;
    }
  }

  /// Create new address
  Future<Address> createAddress(Address address) async {
    try {
      final response = await _apiClient.post(
        ApiEndpoints.addresses,
        data: address.toJson(),
      );
      return Address.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Update address
  Future<Address> updateAddress(int id, Address address) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.addressById(id),
        data: address.toJson(),
      );
      return Address.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Set default address
  Future<Address> setDefaultAddress(int userId, int addressId) async {
    try {
      final response = await _apiClient.put(
        ApiEndpoints.setDefaultAddress(userId, addressId),
      );
      return Address.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete address
  Future<void> deleteAddress(int id) async {
    try {
      await _apiClient.delete(ApiEndpoints.addressById(id));
    } catch (e) {
      rethrow;
    }
  }
}
