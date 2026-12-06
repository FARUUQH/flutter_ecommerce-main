import 'package:flutter/material.dart';

class _MailItem {
  final String id;
  final String sender;
  final String subject;
  final String preview;
  final String time;
  final String type;
  final IconData icon;
  final Color iconColor;
  bool isUnread;

  _MailItem({
    required this.id,
    required this.sender,
    required this.subject,
    required this.preview,
    required this.time,
    required this.type,
    required this.icon,
    required this.iconColor,
    required this.isUnread,
  });
}

class MailPage extends StatefulWidget {
  const MailPage({super.key});

  @override
  State<MailPage> createState() => _MailPageState();
}

class _MailPageState extends State<MailPage> {
  static const Color _brandGreen = Color(0xFF00AA5B);

  final List<String> _tabs = const ['Semua', 'Chat', 'Notifikasi', 'Promo'];
  String _selectedTab = 'Semua';

  final List<_MailItem> _items = [
    _MailItem(
      id: 'm1',
      sender: 'TechZone Official',
      subject: 'Pesanan siap dikirim',
      preview:
          'Halo kak, pesanan Mechanical Keyboard RGB sudah kami kemas dan siap diserahkan ke kurir.',
      time: '10:24',
      type: 'Chat',
      icon: Icons.storefront_outlined,
      iconColor: const Color(0xFF1E88E5),
      isUnread: true,
    ),
    _MailItem(
      id: 'm2',
      sender: 'Info Pesanan',
      subject: 'Paket sedang dalam perjalanan',
      preview:
          'Kurir sedang mengantar paket #INV-20261206 menuju alamat Anda.',
      time: '09:15',
      type: 'Notifikasi',
      icon: Icons.local_shipping_outlined,
      iconColor: _brandGreen,
      isUnread: true,
    ),
    _MailItem(
      id: 'm3',
      sender: 'Promo Spesial',
      subject: 'Cashback hingga Rp50.000 hari ini!',
      preview:
          'Gunakan kode voucher HEMAT50 saat checkout sebelum pukul 23:59 WIB.',
      time: 'Kemarin',
      type: 'Promo',
      icon: Icons.local_offer_outlined,
      iconColor: Colors.orange,
      isUnread: false,
    ),
    _MailItem(
      id: 'm4',
      sender: 'UrbanWear ID',
      subject: 'Balasan chat penjual',
      preview:
          'Untuk ukuran L masih tersedia kak, silakan langsung di-checkout ya.',
      time: 'Kemarin',
      type: 'Chat',
      icon: Icons.chat_outlined,
      iconColor: Colors.purple,
      isUnread: false,
    ),
  ];

  List<_MailItem> get _filteredItems {
    if (_selectedTab == 'Semua') return _items;
    return _items.where((item) => item.type == _selectedTab).toList();
  }

  void _markAllRead() {
    setState(() {
      for (final item in _items) {
        item.isUnread = false;
      }
    });
  }

  void _openDetail(_MailItem item) {
    setState(() => item.isUnread = false);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: item.iconColor.withValues(alpha: 0.14),
                  child: Icon(item.icon, color: item.iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.sender,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        '${item.type} • ${item.time}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              item.subject,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 8),
            Text(
              item.preview,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                style: FilledButton.styleFrom(backgroundColor: _brandGreen),
                onPressed: () => Navigator.pop(context),
                child: const Text('Tutup'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;
    final unreadCount = _items.where((e) => e.isUnread).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Row(
          children: [
            const Text(
              'Mail',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            if (unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '$unreadCount',
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Tandai dibaca',
                style: TextStyle(color: _brandGreen),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _tabs.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final tab = _tabs[index];
                  final isSelected = tab == _selectedTab;
                  return ChoiceChip(
                    label: Text(tab),
                    selected: isSelected,
                    selectedColor: _brandGreen.withValues(alpha: 0.14),
                    backgroundColor: const Color(0xFFF5F5F5),
                    side: BorderSide(
                      color: isSelected ? _brandGreen : Colors.grey.shade300,
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? _brandGreen : Colors.black87,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                    onSelected: (_) => setState(() => _selectedTab = tab),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(
                    child: Text(
                      'Tidak ada pesan.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Material(
                        color: item.isUnread
                            ? _brandGreen.withValues(alpha: 0.06)
                            : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () => _openDetail(item),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CircleAvatar(
                                  backgroundColor:
                                      item.iconColor.withValues(alpha: 0.14),
                                  child: Icon(item.icon, color: item.iconColor),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              item.sender,
                                              style: TextStyle(
                                                fontWeight: item.isUnread
                                                    ? FontWeight.bold
                                                    : FontWeight.w600,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            item.time,
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item.subject,
                                        style: TextStyle(
                                          fontWeight: item.isUnread
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        item.preview,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: Colors.grey.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (item.isUnread) ...[
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 8,
                                    height: 8,
                                    margin: const EdgeInsets.only(top: 6),
                                    decoration: const BoxDecoration(
                                      color: _brandGreen,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
