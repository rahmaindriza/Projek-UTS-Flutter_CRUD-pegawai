import 'package:flutter/material.dart';
import 'package:uts_microservice_indri/models/model_pegawai.dart';
import 'package:uts_microservice_indri/pegawai/detail_pegawai.dart';
import 'package:uts_microservice_indri/pegawai/edit_pegawai_page.dart';
import 'package:uts_microservice_indri/pegawai/tambah_pegawai_page.dart';
import '../services/pegawai_service.dart';

class ListPegawaiPage extends StatefulWidget {
  const ListPegawaiPage({super.key});

  @override
  State<ListPegawaiPage> createState() => _ListPegawaiPageState();
}

class _ListPegawaiPageState extends State<ListPegawaiPage> {
  late Future<List<Pegawai>> futurePegawai;

  @override
  void initState() {
    super.initState();
    futurePegawai = PegawaiService.getPegawai();
  }

  void refreshData() {
    setState(() {
      futurePegawai = PegawaiService.getPegawai();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // soft pastel blue
      appBar: AppBar(
        title: const Text("Daftar Pegawai"),
        backgroundColor: const Color(0xFF90CAF9), // pastel blue
        elevation: 0,
      ),
      body: FutureBuilder<List<Pegawai>>(
        future: futurePegawai,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF64B5F6)), // soft blue
            );
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                "Tidak ada data pegawai",
                style: TextStyle(color: Color(0xFF64B5F6), fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final p = snapshot.data![index];
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                color: const Color(0xFFBBDEFB), // pastel blue card
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(
                    p.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)), // dark blue text
                  ),
                  subtitle: Text(
                    "${p.position} • ${p.phone}",
                    style: const TextStyle(color: Color(0xFF1976D2)),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPegawaiPage(pegawai: p),
                      ),
                    );
                  },
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Color(0xFF42A5F5)),
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => EditPegawaiPage(pegawai: p),
                            ),
                          );
                          refreshData();
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.redAccent),
                        onPressed: () async {
                          await PegawaiService.deletePegawai(p.id);
                          refreshData();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TambahPegawaiPage()),
          );
          refreshData();
        },
        backgroundColor: const Color(0xFF64B5F6), // soft blue
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
