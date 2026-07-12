import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/app_colors.dart';
import '../../../models/cat_model.dart';
import '../../widgets/primary_button.dart';

/// Adoption Proposal Screen — mengimplementasikan fitur perangkat **Camera**
/// (via package image_picker). Pengguna wajib mengambil foto rumah/diri
/// sebagai lampiran pengajuan adopsi sebelum mengirim formulir.
class AdoptionProposalScreen extends StatefulWidget {
  final CatModel cat;

  const AdoptionProposalScreen({super.key, required this.cat});

  @override
  State<AdoptionProposalScreen> createState() =>
      _AdoptionProposalScreenState();
}

class _AdoptionProposalScreenState extends State<AdoptionProposalScreen> {
  final _addressController = TextEditingController();
  final _reasonController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  File? _capturedPhoto;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _addressController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  /// Membuka kamera perangkat untuk mengambil foto sebagai bukti lampiran.
  Future<void> _takePhoto() async {
    try {
      final XFile? photo = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 1080,
      );
      if (photo != null) {
        setState(() => _capturedPhoto = File(photo.path));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Tidak dapat mengakses kamera: $e'),
          backgroundColor: AppColors.danger,
        ),
      );
    }
  }

  Future<void> _submit() async {
    if (_capturedPhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan ambil foto terlebih dahulu sebagai lampiran'),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }
    if (_addressController.text.trim().isEmpty ||
        _reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi semua kolom terlebih dahulu'),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(milliseconds: 900)); // simulasi kirim
    setState(() => _isSubmitting = false);

    if (!mounted) return;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Pengajuan Terkirim'),
        content: Text(
          'Pengajuan adopsi untuk ${widget.cat.name} telah dikirim. '
          'Tim Adopaku akan menghubungimu segera.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // tutup dialog
              Navigator.of(context)
                ..pop() // tutup adoption screen
                ..pop(); // kembali ke home
            },
            child: const Text('Selesai', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textDark),
        title: Text('Ajukan Adopsi ${widget.cat.name}',
            style: const TextStyle(
                color: AppColors.darkGreen, fontWeight: FontWeight.w700, fontSize: 16)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Foto Verifikasi',
                style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark),
              ),
              const SizedBox(height: 6),
              const Text(
                'Ambil foto dirimu/rumahmu sebagai lampiran verifikasi adopsi',
                style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: _takePhoto,
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: _capturedPhoto != null
                      ? Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.file(_capturedPhoto!, fit: BoxFit.cover),
                            Positioned(
                              right: 8,
                              bottom: 8,
                              child: CircleAvatar(
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  icon: const Icon(Icons.refresh,
                                      color: AppColors.primary),
                                  onPressed: _takePhoto,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.camera_alt_outlined,
                                size: 40, color: AppColors.textMuted),
                            SizedBox(height: 10),
                            Text('Ketuk untuk membuka kamera',
                                style: TextStyle(color: AppColors.textMuted)),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 20),
              const Text('Alamat Lengkap',
                  style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(height: 8),
              TextField(
                controller: _addressController,
                maxLines: 2,
                decoration: _inputDecoration('Masukkan alamat tempat tinggal'),
              ),
              const SizedBox(height: 16),
              const Text('Alasan Adopsi',
                  style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
              const SizedBox(height: 8),
              TextField(
                controller: _reasonController,
                maxLines: 3,
                decoration: _inputDecoration('Ceritakan alasanmu ingin mengadopsi'),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Kirim Pengajuan',
                isLoading: _isSubmitting,
                onPressed: _submit,
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: AppColors.textMuted),
      filled: true,
      fillColor: AppColors.card,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      contentPadding: const EdgeInsets.all(14),
    );
  }
}
