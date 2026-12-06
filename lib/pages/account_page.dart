import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  static const Color _brandGreen = Color(0xFF00AA5B);

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text(
          'Akun',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => _showSnack(context, 'Pengaturan akun dibuka.'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          // ── Profil Pengguna ──
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: _brandGreen.withValues(alpha: 0.14),
                      child: const Icon(
                        Icons.person,
                        size: 32,
                        color: _brandGreen,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text(
                                'Pengguna Tokped',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.amber.shade100,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  'Gold Member',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'pengguna@email.com • +62 812-3456-7890',
                            style: TextStyle(
                              fontSize: 12.5,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _showSnack(context, 'Edit profil.'),
                      icon: const Icon(Icons.edit_outlined, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _WalletStat(
                        icon: Icons.account_balance_wallet_outlined,
                        label: 'Saldo',
                        value: 'Rp250.000',
                        onTap: () => _showSnack(context, 'Detail saldo dibuka.'),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 36,
                      color: Colors.grey.shade200,
                    ),
                    Expanded(
                      child: _WalletStat(
                        icon: Icons.stars_outlined,
                        label: 'Poin',
                        value: '1.420 Poin',
                        onTap: () => _showSnack(context, 'Detail poin dibuka.'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── Status Pesanan ──
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Daftar Transaksi',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () =>
                          _showSnack(context, 'Melihat semua transaksi.'),
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(
                          color: _brandGreen,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _OrderStatusItem(
                      icon: Icons.payments_outlined,
                      label: 'Bayar',
                      onTap: () =>
                          _showSnack(context, 'Menunggu pembayaran (1).'),
                    ),
                    _OrderStatusItem(
                      icon: Icons.inventory_2_outlined,
                      label: 'Diproses',
                      onTap: () => _showSnack(context, 'Pesanan diproses (2).'),
                    ),
                    _OrderStatusItem(
                      icon: Icons.local_shipping_outlined,
                      label: 'Dikirim',
                      onTap: () => _showSnack(context, 'Pesanan dikirim (1).'),
                    ),
                    _OrderStatusItem(
                      icon: Icons.rate_review_outlined,
                      label: 'Ulasan',
                      onTap: () => _showSnack(context, 'Menunggu ulasan.'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ── Aktivitas Saya ──
          _MenuSection(
            title: 'Aktivitas Saya',
            items: [
              (
                icon: Icons.favorite_border,
                title: 'Wishlist',
                subtitle: '12 produk disimpan',
                onTap: () => _showSnack(context, 'Wishlist dibuka.'),
              ),
              (
                icon: Icons.store_outlined,
                title: 'Toko yang Diikuti',
                subtitle: '5 toko favorit',
                onTap: () => _showSnack(context, 'Daftar toko diikuti.'),
              ),
              (
                icon: Icons.confirmation_number_outlined,
                title: 'Kupon Saya',
                subtitle: '3 voucher tersedia',
                onTap: () => _showSnack(context, 'Kupon saya dibuka.'),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // ── Pengaturan ──
          _MenuSection(
            title: 'Pengaturan Akun',
            items: [
              (
                icon: Icons.location_on_outlined,
                title: 'Daftar Alamat',
                subtitle: 'Atur alamat pengiriman utama',
                onTap: () => _showSnack(context, 'Daftar alamat dibuka.'),
              ),
              (
                icon: Icons.shield_outlined,
                title: 'Keamanan Akun',
                subtitle: 'PIN, kata sandi, dan verifikasi',
                onTap: () => _showSnack(context, 'Keamanan akun dibuka.'),
              ),
              (
                icon: Icons.help_outline,
                title: 'Pusat Bantuan',
                subtitle: 'FAQ dan layanan pelanggan',
                onTap: () => _showSnack(context, 'Pusat bantuan dibuka.'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          OutlinedButton.icon(
            onPressed: () => _showSnack(context, 'Anda keluar dari akun.'),
            icon: const Icon(Icons.logout),
            label: const Text('Keluar'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red.shade600,
              side: BorderSide(color: Colors.red.shade200),
              backgroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WalletStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;

  const _WalletStat({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Icon(icon, color: AccountPage._brandGreen, size: 22),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderStatusItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _OrderStatusItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          children: [
            Icon(icon, color: AccountPage._brandGreen, size: 26),
            const SizedBox(height: 6),
            Text(label, style: const TextStyle(fontSize: 12.5)),
          ],
        ),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  final String title;
  final List<({IconData icon, String title, String subtitle, VoidCallback onTap})>
      items;

  const _MenuSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
          for (var i = 0; i < items.length; i++) ...[
            ListTile(
              leading: Icon(items[i].icon, color: Colors.black87),
              title: Text(
                items[i].title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                items[i].subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              onTap: items[i].onTap,
            ),
            if (i < items.length - 1)
              Divider(height: 1, color: Colors.grey.shade200),
          ],
        ],
      ),
    );
  }
}
