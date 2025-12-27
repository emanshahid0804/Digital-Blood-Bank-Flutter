class AppUser {
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String? bloodGroup;
  final String type; // 'Donor' or 'Recipient'
  final DateTime? createdAt;

  const AppUser({
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    this.bloodGroup,
    required this.type,
    this.createdAt,
  });

  /// Convert Realtime Database map → AppUser
  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      userId: map['userId'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      bloodGroup: map['bloodGroup'] ?? '',
      type: map['type'] ?? '',
      createdAt: map['createdAt'] != null
          ? DateTime.tryParse(map['createdAt'])
          : null,
    );
  }

  /// Convert AppUser → Realtime Database map
  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'bloodGroup': bloodGroup,
      'type': type,
      'createdAt': createdAt?.toIso8601String(),
    };
  }

  /// Copy with
  AppUser copyWith({
    String? userId,
    String? name,
    String? email,
    String? phone,
    String? bloodGroup,
    String? type,
    DateTime? createdAt,
  }) {
    return AppUser(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      bloodGroup: bloodGroup ?? this.bloodGroup,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'AppUser{userId: $userId, name: $name, email: $email, phone: $phone, bloodGroup: $bloodGroup, type: $type, createdAt: $createdAt}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppUser &&
          runtimeType == other.runtimeType &&
          userId == other.userId &&
          name == other.name &&
          email == other.email &&
          phone == other.phone &&
          bloodGroup == other.bloodGroup &&
          type == other.type &&
          createdAt == other.createdAt);

  @override
  int get hashCode =>
      userId.hashCode ^
      name.hashCode ^
      email.hashCode ^
      phone.hashCode^
      bloodGroup.hashCode ^
      type.hashCode ^
      createdAt.hashCode;
}
