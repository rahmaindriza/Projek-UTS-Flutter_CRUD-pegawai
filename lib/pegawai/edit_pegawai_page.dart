import 'package:flutter/material.dart';
import 'package:uts_microservice_indri/models/model_pegawai.dart';

import '../services/pegawai_service.dart';

class EditPegawaiPage extends StatefulWidget {
  final Pegawai pegawai;
  const EditPegawaiPage({super.key, required this.pegawai});

  @override
  State<EditPegawaiPage> createState() => _EditPegawaiPageState();
}

class _EditPegawaiPageState extends State<EditPegawaiPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _positionController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.pegawai.name);
    _positionController = TextEditingController(text: widget.pegawai.position);
    _phoneController = TextEditingController(text: widget.pegawai.phone);
    _emailController = TextEditingController(text: widget.pegawai.email);
    _addressController = TextEditingController(text: widget.pegawai.address);
  }

  void _updatePegawai() async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);

      bool success = await PegawaiService.updatePegawai(
        widget.pegawai.id,
        _nameController.text,
        _positionController.text,
        _phoneController.text,
        _emailController.text,
        _addressController.text,
      );

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Pegawai berhasil diupdate!'
              : 'Gagal mengupdate pegawai!'),
          backgroundColor: success ? const Color.fromARGB(255, 74, 83, 219) : Colors.red,
        ),
      );

      if (success) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // soft pastel blue
      appBar: AppBar(
        title: const Text('Edit Pegawai'),
        backgroundColor: const Color(0xFF90CAF9), // pastel blue
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Name
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Nama Pegawai',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.person, color: Color(0xFF42A5F5)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 15),

              // Position
              TextFormField(
                controller: _positionController,
                decoration: InputDecoration(
                  labelText: 'Jabatan',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.work, color: Color(0xFF42A5F5)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Jabatan tidak boleh kosong' : null,
              ),
              const SizedBox(height: 15),

              // Phone
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: 'No. Telepon',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.phone, color: Color(0xFF42A5F5)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.phone,
                validator: (value) =>
                    value!.isEmpty ? 'Nomor telepon tidak boleh kosong' : null,
              ),
              const SizedBox(height: 15),

              // Email
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.email, color: Color(0xFF42A5F5)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    value!.isEmpty ? 'Email tidak boleh kosong' : null,
              ),
              const SizedBox(height: 15),

              // Address
              TextFormField(
                controller: _addressController,
                decoration: InputDecoration(
                  labelText: 'Alamat',
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.home, color: Color(0xFF42A5F5)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
                maxLines: 2,
                validator: (value) =>
                    value!.isEmpty ? 'Alamat tidak boleh kosong' : null,
              ),
              const SizedBox(height: 25),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Color(0xFF64B5F6)))
                    : ElevatedButton(
                        onPressed: _updatePegawai,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF64B5F6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: const Text(
                          'Update',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
