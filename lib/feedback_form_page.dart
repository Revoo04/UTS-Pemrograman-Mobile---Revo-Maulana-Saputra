import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_campus_feedback/model/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  const FeedbackFormPage({super.key});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _nimController = TextEditingController();

  final List<String> _listFakultas = [
    'Sains dan Teknologi',
    'Adab dan Humaniora',
    'Syariah',
    'Ushuluddin dan Studi Agama',
    'Tarbiyah dan Keguruan',
    'Ekonomi dan Bisnis Islam',
    'Pascasarjana'
  ];
  String? _selectedFakultas;

  final Map<String, bool> _fasilitas = {
    'Perpustakaan': false,
    'Laboratorium': false,
    'Kantin & Area Mahasiswa': false,
    'Wi-Fi Kampus': false,
    'Sarana Olahraga': false,
  };

  double _nilaiKepuasan = 3.0;

  final List<String> _listJenisFeedback = ['Saran', 'Keluhan', 'Apresiasi'];
  String? _jenisFeedback;

  bool _setujuSK = false;

  @override
  void dispose() {
    _namaController.dispose();
    _nimController.dispose();
    super.dispose();
  }

  void _showSKDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Belum Menyetujui'),
        content: const Text(
            'Anda harus menyetujui Syarat & Ketentuan untuk dapat menyimpan feedback.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    if (!_setujuSK) {
      _showSKDialog();
      return;
    }

    if (_formKey.currentState!.validate()) {
      if (_selectedFakultas == null || _jenisFeedback == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Harap lengkapi semua pilihan'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final Map<String, bool> fasilitasTerpilih = Map.from(_fasilitas)
        ..removeWhere((key, value) => value == false);

      final newItem = FeedbackItem(
        nama: _namaController.text,
        nim: _nimController.text,
        fakultas: _selectedFakultas!,
        fasilitas: fasilitasTerpilih,
        nilaiKepuasan: _nilaiKepuasan,
        jenisFeedback: _jenisFeedback!,
        setujuSK: _setujuSK,
      );

      Navigator.pop(context, newItem);
    }
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback Mahasiswa'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle('Data Diri'),
                TextFormField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Mahasiswa',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nama tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _nimController,
                  decoration: const InputDecoration(
                    labelText: 'NIM',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'NIM tidak boleh kosong';
                    }
                    if (int.tryParse(value) == null) {
                      return 'NIM harus berupa angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: _selectedFakultas,
                  decoration: const InputDecoration(
                    labelText: 'Fakultas',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.school),
                  ),
                  items: _listFakultas.map((fakultas) {
                    return DropdownMenuItem(
                      value: fakultas,
                      child: Text(fakultas),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedFakultas = value;
                    });
                  },
                  validator: (value) {
                    if (value == null) {
                      return 'Harap pilih fakultas';
                    }
                    return null;
                  },
                ),

                _buildSectionTitle('Penilaian Fasilitas'),
                ..._fasilitas.keys.map((fasilitas) {
                  return CheckboxListTile(
                    title: Text(fasilitas),
                    value: _fasilitas[fasilitas],
                    onChanged: (value) {
                      setState(() {
                        _fasilitas[fasilitas] = value!;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList(),

                _buildSectionTitle('Tingkat Kepuasan'),
                Row(
                  children: [
                    const Icon(Icons.sentiment_dissatisfied),
                    Expanded(
                      child: Slider(
                        value: _nilaiKepuasan,
                        min: 1,
                        max: 5,
                        divisions: 4,
                        label: _nilaiKepuasan.round().toString(),
                        onChanged: (value) {
                          setState(() {
                            _nilaiKepuasan = value;
                          });
                        },
                      ),
                    ),
                    const Icon(Icons.sentiment_satisfied),
                  ],
                ),
                Center(
                  child: Text(
                    'Nilai: ${_nilaiKepuasan.round()}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),

                _buildSectionTitle('Jenis Feedback'),
                ..._listJenisFeedback.map((jenis) {
                  return RadioListTile<String>(
                    title: Text(jenis),
                    value: jenis,
                    groupValue: _jenisFeedback,
                    onChanged: (value) {
                      setState(() {
                        _jenisFeedback = value;
                      });
                    },
                  );
                }),

                _buildSectionTitle('Konfirmasi'),
                SwitchListTile(
                  title: const Text('Setuju Syarat & Ketentuan'),
                  subtitle: const Text('Saya menyatakan data diisi dengan jujur.'),
                  value: _setujuSK,
                  onChanged: (value) {
                    setState(() {
                      _setujuSK = value;
                    });
                  },
                ),

                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan Feedback'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      textStyle: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}