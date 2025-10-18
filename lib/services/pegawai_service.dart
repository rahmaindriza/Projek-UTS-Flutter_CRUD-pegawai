import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:uts_microservice_indri/models/model_pegawai.dart';

class PegawaiService {
  static const baseUrl = "http://localhost:8085";

  // ===================== LOGIN & REGISTER =====================
  static Future<bool> register(
    String nama,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {"nama": nama, "email": email, "password": password},
    );

    print("Register response: ${response.body}");
    final data = json.decode(response.body);
    return data['isSuccess'] == true;
  }

  static Future<Map<String, dynamic>?> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {"email": email, "password": password},
    );

    final data = json.decode(response.body);
    if (data['isSuccess'] == true) {
      return data['user'];
    } else {
      return null;
    }
  }

  // ===================== CRUD PEGAWAI =====================
  static Future<List<Pegawai>> getPegawai() async {
    final response = await http.get(Uri.parse("$baseUrl/getPegawai.php"));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List list = data['data'];
      return list.map((e) => Pegawai.fromJson(e)).toList();
    } else {
      throw Exception('Gagal mengambil data pegawai');
    }
  }

  static Future<Pegawai> getPegawaiById(String id) async {
    final response = await http.post(
      Uri.parse("$baseUrl/getPegawai.php"),
      body: {'id': id},
    );
    final data = json.decode(response.body);
    return Pegawai.fromJson(data['data']);
  }

  // ===================== CREATE =====================
  static Future<bool> tambahPegawai(
    String name,
    String position,
    String phone,
    String email,
    String address,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/insertPegawai.php"),
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {
        "name": name,
        "position": position,
        "phone": phone,
        "email": email,
        "address": address,
      },
    );

    final data = json.decode(response.body);
    return data['isSuccess'] == true;
  }

  // ===================== UPDATE =====================
  static Future<bool> updatePegawai(
    String id,
    String name,
    String position,
    String phone,
    String email,
    String address,
  ) async {
    final response = await http.put(
      Uri.parse("$baseUrl/updatePegawai.php"),
      headers: {"Content-Type": "application/x-www-form-urlencoded"},
      body: {
        "id": id,
        "name": name,
        "position": position,
        "phone": phone,
        "email": email,
        "address": address,
      },
    );

    final data = json.decode(response.body);
    return data['isSuccess'] == true;
  }

  // ===================== DELETE =====================
  static Future<bool> deletePegawai(String id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/deletePegawai.php/$id"), // id dikirim via URL
    );

    print("DeletePegawai response: ${response.body}");

    final data = json.decode(response.body);
    return data['isSuccess'] == true;
  }
}
