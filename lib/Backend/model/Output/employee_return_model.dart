import 'package:pharmace/Backend/model/Output/shop_return_model.dart';

class EmployeeReturnModel {
  final String? id;
  final String name;
  final String email;
  final String? phone;
  final String? password;
  final String? role;
  final bool? isFromOwner;
  final bool? activeStatus;
  final bool? isLogOut;
  final String? createdAt;
  final ShopReturnModel? shop;

  const EmployeeReturnModel({
    this.id,
    required this.name,
    required this.email,
    this.phone,
    this.password,
    this.role,
    this.isFromOwner,
    this.createdAt,
    this.shop,
    this.activeStatus,
    this.isLogOut
  });

  EmployeeReturnModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? role,
    bool? isFromOwner,
    bool? activeStatus,
    bool? isLogOut,
    String? createdAt,
    ShopReturnModel? shop,
  }) {
    return EmployeeReturnModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      role: role ?? this.role,
      isFromOwner: isFromOwner ?? this.isFromOwner,
      activeStatus: activeStatus ?? this.activeStatus,
      isLogOut: isLogOut ?? this.isLogOut,
      createdAt: createdAt ?? this.createdAt,
      shop: shop ?? this.shop,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'email': email,
      if (phone != null) 'phone': phone,
      if (password != null) 'password': password,
      if (role != null) 'role': role,
      if (isFromOwner != null) 'isFromOwner': isFromOwner,
      if (activeStatus != null) 'activeStatus': activeStatus,
      if (isLogOut != null) 'isLogOut': isLogOut,
      if (createdAt != null) 'createdAt': createdAt,
      if (shop != null) 'shop': shop?.toJson(),
    };
  }

  factory EmployeeReturnModel.fromJson(Map<String, dynamic> json) {
    // Helper to safely parse booleans from bool, num, or String
    bool? parseBool(dynamic val) {
      if (val == null) return null;
      if (val is bool) return val;
      if (val is num) return val == 1;
      if (val is String) {
        final lower = val.trim().toLowerCase();
        if (lower == 'true' || lower == '1') return true;
        if (lower == 'false' || lower == '0') return false;
      }
      return null;
    }

    return EmployeeReturnModel(
      id: (json['id'] ?? json['_id'])?.toString(),
      name:
          (json['name'] ?? json['empName'] ?? json['fullName'])?.toString() ??
          '',
      email: (json['email'] ?? json['empEmail'])?.toString() ?? '',
      phone: (json['phone'] ?? json['phoneNumber'])?.toString(),
      password: json['password']?.toString(),
      role: (json['role'] ?? json['empRole'])?.toString(),
      isFromOwner: parseBool(json['isFromOwner'] ?? json['is_from_owner']),
      activeStatus: parseBool(
        json['activeStatus'] ??
            json['isActive'] ??
            json['active'] ??
            json['is_active'],
      ),
      isLogOut: parseBool(json['isLogOut'] ?? json['is_log_out']),
      createdAt: json['createdAt']?.toString(),
      shop: json['shop'] != null && json['shop'] is Map<String, dynamic>
          ? ShopReturnModel.fromJson(json['shop'] as Map<String, dynamic>)
          : null,
    );
  }

  static List<EmployeeReturnModel> fromJsonList(List<dynamic> jsonList) {
    return jsonList
        .map(
          (item) => EmployeeReturnModel.fromJson(item as Map<String, dynamic>),
        )
        .toList();
  }
}

typedef EmployeeOutputModel = EmployeeReturnModel;
