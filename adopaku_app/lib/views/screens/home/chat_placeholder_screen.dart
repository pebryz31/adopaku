import 'package:flutter/material.dart';
import '../../../core/app_colors.dart';

/// Placeholder untuk halaman Chat (sesuai desain "Chat Screen" pada UTS).
/// Di luar cakupan wajib UAS ini, disediakan agar navigasi tetap lengkap.
class ChatPlaceholderScreen extends StatelessWidget {
  const ChatPlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('Chat',
            style: TextStyle(color: AppColors.darkGreen, fontWeight: FontWeight.w700)),
      ),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.chat_bubble_outline, size: 64, color: AppColors.textMuted),
            SizedBox(height: 12),
            Text('Belum ada percakapan',
                style: TextStyle(color: AppColors.textMuted)),
          ],
        ),
      ),
    );
  }
}
