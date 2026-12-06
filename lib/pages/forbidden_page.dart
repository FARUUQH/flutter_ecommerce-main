import 'package:flutter/material.dart';
import 'package:flutter_ecommerce/providers/navigation_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ForbiddenPage extends ConsumerWidget {
  const ForbiddenPage({super.key});

  static const Color _brandGreen = Color(0xFF00AA5B);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rules = const [
      (
        icon: Icons.verified_user_outlined,
        title: 'Verifikasi Akun Diperlukan',
        subtitle: 'Fitur tertentu hanya tersedia untuk akun terverifikasi.',
      ),
      (
        icon: Icons.gavel_outlined,
        title: 'Kebijakan Produk & Transaksi',
        subtitle:
            'Produk terlarang atau melanggar ketentuan platform tidak dapat diakses.',
      ),
      (
        icon: Icons.lock_outline,
        title: 'Pembatasan Wilayah & Keamanan',
        subtitle:
            'Akses ditolak sementara untuk menjaga keamanan akun Anda.',
      ),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text(
          'Forbidden',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.red.shade100),
            ),
            child: Column(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.dangerous_outlined,
                    size: 40,
                    color: Colors.red.shade600,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Akses Dibatasi (403)',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Halaman atau fitur pada bagian ini tidak dapat diakses dengan izin akun saat ini.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Permintaan peninjauan akses telah dikirim.',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.support_agent_outlined),
                        label: const Text('Ajukan Akses'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          side: BorderSide(color: Colors.red.shade200),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          ref.read(selectedNavIndexProvider.notifier).state = 0;
                        },
                        icon: const Icon(Icons.home_outlined),
                        label: const Text('Ke Home'),
                        style: FilledButton.styleFrom(
                          backgroundColor: _brandGreen,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Informasi Pembatasan',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                for (var i = 0; i < rules.length; i++) ...[
                  ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.red.shade50,
                      child: Icon(rules[i].icon, color: Colors.red.shade600),
                    ),
                    title: Text(
                      rules[i].title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      rules[i].subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ),
                  if (i < rules.length - 1)
                    Divider(height: 1, color: Colors.grey.shade200),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
