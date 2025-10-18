class Pegawai {
  final String id;
  final String name;
  final String position;
  final String phone;
  final String email;
  final String address;
  final String createdAt;
  final String updatedAt;

  Pegawai({
    required this.id,
    required this.name,
    required this.position,
    required this.phone,
    required this.email,
    required this.address,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Pegawai.fromJson(Map<String, dynamic> json) {
    return Pegawai(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      position: json['position'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      address: json['address'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'position': position,
      'phone': phone,
      'email': email,
      'address': address,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
