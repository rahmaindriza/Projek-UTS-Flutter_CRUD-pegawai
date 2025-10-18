import 'package:flutter/material.dart';
import 'package:uts_microservice_indri/models/model_pegawai.dart';

class DetailPegawaiPage extends StatelessWidget {
  final Pegawai pegawai;

  const DetailPegawaiPage({super.key, required this.pegawai});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // soft pastel blue
      appBar: AppBar(
        title: Text("Detail ${pegawai.name}"),
        backgroundColor: const Color(0xFF90CAF9), // pastel blue
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            color: const Color(0xFFBBDEFB), // soft pastel blue card
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDetailRow(Icons.badge, "ID", pegawai.id.toString()),
                  const SizedBox(height: 15),
                  _buildDetailRow(Icons.person, "Nama", pegawai.name),
                  const SizedBox(height: 15),
                  _buildDetailRow(Icons.work, "Jabatan", pegawai.position),
                  const SizedBox(height: 15),
                  _buildDetailRow(Icons.phone, "Telepon", pegawai.phone),
                  const SizedBox(height: 15),
                  _buildDetailRow(Icons.email, "Email", pegawai.email),
                  const SizedBox(height: 15),
                  _buildDetailRow(Icons.home, "Alamat", pegawai.address),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF42A5F5)), // soft blue icon
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            "$label: $value",
            style: const TextStyle(
              fontSize: 18,
              color: Color(0xFF0D47A1), // dark blue text
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
