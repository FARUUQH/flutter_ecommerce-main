import 'package:flutter/material.dart';

class _FeedPost {
  final String id;
  final String storeName;
  final String storeBadge;
  final String timeAgo;
  final String category;
  final String caption;
  final String productTitle;
  final String productPrice;
  final String? discountLabel;
  final IconData productIcon;
  final Color accentColor;
  final int initialLikes;
  final int commentsCount;

  const _FeedPost({
    required this.id,
    required this.storeName,
    required this.storeBadge,
    required this.timeAgo,
    required this.category,
    required this.caption,
    required this.productTitle,
    required this.productPrice,
    this.discountLabel,
    required this.productIcon,
    required this.accentColor,
    required this.initialLikes,
    required this.commentsCount,
  });
}

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  static const Color _brandGreen = Color(0xFF00AA5B);

  final List<String> _filters = const ['Semua', 'Promo', 'Terbaru', 'Diikuti'];
  String _selectedFilter = 'Semua';
  final Set<String> _likedPostIds = {};
  final Set<String> _followedStores = {'TechZone Official'};

  final List<_FeedPost> _posts = const [
    _FeedPost(
      id: 'f1',
      storeName: 'TechZone Official',
      storeBadge: 'Official Store',
      timeAgo: '15 menit lalu',
      category: 'Promo',
      caption:
          'Flash Sale hari ini! Dapatkan potongan harga spesial untuk perangkat kerja dan gaming pilihan.',
      productTitle: 'Mechanical Keyboard RGB Wireless',
      productPrice: 'Rp649.000',
      discountLabel: '35% OFF',
      productIcon: Icons.keyboard_alt_outlined,
      accentColor: Color(0xFF1E88E5),
      initialLikes: 128,
      commentsCount: 24,
    ),
    _FeedPost(
      id: 'f2',
      storeName: 'UrbanWear ID',
      storeBadge: 'Power Merchant',
      timeAgo: '1 jam lalu',
      category: 'Terbaru',
      caption:
          'Koleksi jaket casual terbaru sudah ready stock. Bahan adem, cocok untuk aktivitas harian.',
      productTitle: 'Jaket Harrington Minimalis',
      productPrice: 'Rp289.000',
      discountLabel: 'Baru',
      productIcon: Icons.checkroom_outlined,
      accentColor: Color(0xFF00AA5B),
      initialLikes: 84,
      commentsCount: 11,
    ),
    _FeedPost(
      id: 'f3',
      storeName: 'Kopi Nusantara',
      storeBadge: 'Official Store',
      timeAgo: '3 jam lalu',
      category: 'Diikuti',
      caption:
          'Roasting batch baru Arabika Gayo & Toraja sudah tersedia. Gratis ongkir minimal belanja Rp100rb!',
      productTitle: 'Biji Kopi Arabika Gayo 250gr',
      productPrice: 'Rp78.000',
      discountLabel: 'Gratis Ongkir',
      productIcon: Icons.coffee_outlined,
      accentColor: Color(0xFF8D6E63),
      initialLikes: 215,
      commentsCount: 39,
    ),
  ];

  List<_FeedPost> get _visiblePosts {
    if (_selectedFilter == 'Semua') return _posts;
    if (_selectedFilter == 'Diikuti') {
      return _posts
          .where((p) => _followedStores.contains(p.storeName))
          .toList();
    }
    return _posts.where((p) => p.category == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final posts = _visiblePosts;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: const Text(
          'Feed',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Menampilkan update terbaru dari toko.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.explore_outlined),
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
                itemCount: _filters.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final isSelected = filter == _selectedFilter;
                  return ChoiceChip(
                    label: Text(filter),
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
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  );
                },
              ),
            ),
          ),
          Expanded(
            child: posts.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada postingan pada kategori ini.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: posts.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      final isLiked = _likedPostIds.contains(post.id);
                      final isFollowed =
                          _followedStores.contains(post.storeName);
                      final likesCount = post.initialLikes + (isLiked ? 1 : 0);

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor:
                                      post.accentColor.withValues(alpha: 0.15),
                                  child: Icon(
                                    Icons.storefront,
                                    color: post.accentColor,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        post.storeName,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                        ),
                                      ),
                                      Text(
                                        '${post.storeBadge} • ${post.timeAgo}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                OutlinedButton(
                                  onPressed: () {
                                    setState(() {
                                      if (isFollowed) {
                                        _followedStores.remove(post.storeName);
                                      } else {
                                        _followedStores.add(post.storeName);
                                      }
                                    });
                                  },
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: isFollowed
                                        ? Colors.grey.shade700
                                        : _brandGreen,
                                    side: BorderSide(
                                      color: isFollowed
                                          ? Colors.grey.shade300
                                          : _brandGreen,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(isFollowed ? 'Diikuti' : 'Ikuti'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              post.caption,
                              style: const TextStyle(fontSize: 14, height: 1.4),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8F9FA),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 56,
                                    height: 56,
                                    decoration: BoxDecoration(
                                      color: post.accentColor
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Icon(
                                      post.productIcon,
                                      color: post.accentColor,
                                      size: 30,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          post.productTitle,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Text(
                                              post.productPrice,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: _brandGreen,
                                              ),
                                            ),
                                            if (post.discountLabel != null) ...[
                                              const SizedBox(width: 8),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 6,
                                                  vertical: 2,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: Colors.red.shade50,
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                ),
                                                child: Text(
                                                  post.discountLabel!,
                                                  style: TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.red.shade700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    setState(() {
                                      if (isLiked) {
                                        _likedPostIds.remove(post.id);
                                      } else {
                                        _likedPostIds.add(post.id);
                                      }
                                    });
                                  },
                                  icon: Icon(
                                    isLiked
                                        ? Icons.favorite
                                        : Icons.favorite_border,
                                    color: isLiked ? Colors.red : Colors.grey,
                                    size: 20,
                                  ),
                                  label: Text(
                                    '$likesCount',
                                    style: TextStyle(
                                      color: isLiked
                                          ? Colors.red
                                          : Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.chat_bubble_outline,
                                    color: Colors.grey,
                                    size: 19,
                                  ),
                                  label: Text(
                                    '${post.commentsCount}',
                                    style: TextStyle(
                                      color: Colors.grey.shade700,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.share_outlined,
                                    color: Colors.grey,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ],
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
