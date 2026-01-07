import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final int id;
  final int userId;
  final String fullName;
  final String phoneNumber;
  final String address;
  final String? ward;
  final String? district;
  final String? city;
  final String? postalCode;
  final bool isDefault;
  final String? addressType; // HOME, OFFICE

  const Address({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.phoneNumber,
    required this.address,
    this.ward,
    this.district,
    this.city,
    this.postalCode,
    this.isDefault = false,
    this.addressType,
  });

  String get fullAddress {
    final parts = <String>[];
    parts.add(address);
    if (ward != null && ward!.isNotEmpty) parts.add(ward!);
    if (district != null && district!.isNotEmpty) parts.add(district!);
    if (city != null && city!.isNotEmpty) parts.add(city!);
    return parts.join(', ');
  }

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      fullName: json['fullName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      address: json['address'] ?? '',
      ward: json['ward'],
      district: json['district'],
      city: json['city'],
      postalCode: json['postalCode'],
      isDefault: json['isDefault'] ?? json['default'] ?? false,
      addressType: json['addressType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'address': address,
      'ward': ward,
      'district': district,
      'city': city,
      'postalCode': postalCode,
      'isDefault': isDefault,
      'addressType': addressType,
    };
  }

  Address copyWith({
    int? id,
    int? userId,
    String? fullName,
    String? phoneNumber,
    String? address,
    String? ward,
    String? district,
    String? city,
    String? postalCode,
    bool? isDefault,
    String? addressType,
  }) {
    return Address(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      address: address ?? this.address,
      ward: ward ?? this.ward,
      district: district ?? this.district,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
      addressType: addressType ?? this.addressType,
    );
  }

  @override
  List<Object?> get props => [
    id, userId, fullName, phoneNumber, address, 
    ward, district, city, postalCode, isDefault, addressType
  ];
}
