import 'dart:async';
import 'package:flutter/material.dart';

class HeaderPage extends StatefulWidget {
  const HeaderPage({super.key});

  @override
  State<HeaderPage> createState() => _HeaderPageState();
}

class _HeaderPageState extends State<HeaderPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
        slivers: [
          const SliverToBoxAdapter(child: _TopBanner()),
          const SliverToBoxAdapter(child: _UtilityStrip()),
          SliverPersistentHeader(
            pinned: true,
            delegate: _HeaderBarDelegate(bannerColor: const Color(0xFFE65100)),
          ),
          const SliverToBoxAdapter(child: Divider(height: 1)),
          const SliverToBoxAdapter(child: _CategoryNavBar()),
          const SliverToBoxAdapter(child: Divider(height: 1)),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const SliverToBoxAdapter(
            child: _ResponsiveSection(
              child: _ImageCarousel(
                images: [
                  'assets/slide1.webp',
                  'assets/slide2.webp',
                  'assets/slide3.webp',
                ],
                height: 320,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(
            child: _ResponsiveSection(
              child: _CanvaBanner(height: 360),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
          const SliverToBoxAdapter(
            child: _ResponsiveSection(
              child: _SectionTitle(title: 'Shop By Business Needs'),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          const SliverToBoxAdapter(
            child: _ResponsiveSection(
              child: _CategoryGrid(),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
      ),
    );
  }
}

class _TopBanner extends StatelessWidget {
  const _TopBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40,
      color: const Color(0xFF4A148C), // Deep purple
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Flat 15% Off on all orders | Use Code: PRINTO15',
                style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500),
              ),
              Row(
                children: const [
                  Icon(Icons.phone, color: Colors.white, size: 14),
                  SizedBox(width: 4),
                  Text('+91 98765 43210', style: TextStyle(color: Colors.white, fontSize: 12)),
                  SizedBox(width: 16),
                  Text('Track Order', style: TextStyle(color: Colors.white, fontSize: 12)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UtilityStrip extends StatelessWidget {
  const _UtilityStrip();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("India's largest print-on-demand platform", style: TextStyle(fontSize: 12, color: Colors.black54)),
              Row(
                children: [
                  InkWell(
                    onTap: () {},
                    child: const Text('Find a Store', style: TextStyle(fontSize: 12, color: Colors.black87)),
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () {},
                    child: const Text('Bulk Orders', style: TextStyle(fontSize: 12, color: Colors.black87)),
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () => Navigator.pushNamed(context, '/admin'),
                    child: const Text('Admin', style: TextStyle(fontSize: 12, color: Colors.black87)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryNavBar extends StatelessWidget {
  const _CategoryNavBar();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: const [
                _NavItem('All Products'),
                _NavItem('Calendars & Diaries'),
                _NavItem('Same Day Delivery', highlight: true),
                _NavItem('Stationery'),
                _NavItem('Corporate Gifts'),
                _NavItem('Photo Gifts', accent: Colors.redAccent),
                _NavItem('Packaging'),
                _NavItem('Apparel'),
                _NavItem('Drinkware', accent: Colors.teal),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final bool highlight;
  final Color? accent;
  const _NavItem(this.label, {this.highlight = false, this.accent});

  @override
  Widget build(BuildContext context) {
    final color = accent ?? (highlight ? Colors.deepOrange : Colors.black87);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: highlight ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}

class _ResponsiveSection extends StatelessWidget {
  final Widget child;
  const _ResponsiveSection({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: child,
        ),
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  final List<String> images;
  final double height;
  const _ImageCarousel({
    required this.images,
    this.height = 320,
  });

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || widget.images.isEmpty) return;
      final next = (_index + 1) % widget.images.length;
      _animateTo(next);
    });
  }

  void _animateTo(int page) {
    setState(() => _index = page);
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: widget.height,
      child: Stack(
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (context, i) {
              final path = widget.images[i];
              return ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  path,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (c, e, s) => Container(
                    color: const Color(0xFFEDEFF2),
                    alignment: Alignment.center,
                    child: Text(path, style: const TextStyle(color: Colors.black54)),
                  ),
                ),
              );
            },
          ),

          Positioned(
            left: 8,
            top: 0,
            bottom: 0,
            child: _RoundIcon(
              icon: Icons.chevron_left,
              onTap: () {
                final prev = (_index - 1 + widget.images.length) % widget.images.length;
                _animateTo(prev);
                _startTimer();
              },
            ),
          ),

          Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: _RoundIcon(
              icon: Icons.chevron_right,
              onTap: () {
                final next = (_index + 1) % widget.images.length;
                _animateTo(next);
                _startTimer();
              },
            ),
          ),

          Positioned(
            bottom: 10,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(widget.images.length, (i) {
                    final active = i == _index;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: active ? 20 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: active ? Colors.white : Colors.white70,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Auto slides every 4s',
                  style: TextStyle(color: Colors.white, fontSize: 11, shadows: [Shadow(blurRadius: 3, color: Colors.black54)]),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoundIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black45,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

class _CanvaBanner extends StatelessWidget {
  final double height;
  const _CanvaBanner({this.height = 360});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/canva.webp',
          fit: BoxFit.cover,
          errorBuilder: (c, e, s) => Container(
            color: const Color(0xFFEDEFF2),
            alignment: Alignment.center,
            child: const Text('Add banner at assets/canva.webp'),
          ),
        ),
      ),
    );
  }
}

class _HeaderBarDelegate extends SliverPersistentHeaderDelegate {
  final Color bannerColor;
  _HeaderBarDelegate({required this.bannerColor});

  @override
  double get minExtent => 72;

  @override
  double get maxExtent => 72;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Material(
      elevation: overlapsContent ? 4 : 2,
      color: Colors.white,
      shadowColor: Colors.black12,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Image.asset(
              'assets/printo1.png',
              height: 44,
              errorBuilder: (context, error, stack) => const FlutterLogo(size: 44),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: SizedBox(
                height: 44,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search',
                    hintStyle: const TextStyle(fontSize: 14),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
                    prefixIcon: const Icon(Icons.search),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: const BorderSide(color: Color(0xFFDBDEE3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(22),
                      borderSide: const BorderSide(color: Color(0xFFB8BDC5)),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Row(
              children: const [
                Icon(Icons.support_agent_outlined, size: 20),
                SizedBox(width: 6),
                Text('Help Center', style: TextStyle(fontSize: 13)),
              ],
            ),
            const SizedBox(width: 16),
            InkWell(
              onTap: () => _showLoginDialog(context),
              child: Row(
                children: const [
                  Icon(Icons.person_outline, size: 20),
                  SizedBox(width: 6),
                  Text('Login / Signup', style: TextStyle(fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, size: 22),
                Positioned(
                  right: -6,
                  top: -6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: bannerColor,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Text('0', style: TextStyle(color: Colors.white, fontSize: 10)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _HeaderBarDelegate oldDelegate) {
    return oldDelegate.bannerColor != bannerColor;
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  @override
  Widget build(BuildContext context) {
    final items = const [
      _CategoryTile(
        title: 'For Startups',
        imagePath: 'assets/startups.jpg',
      ),
      _CategoryTile(
        title: 'Events & Promotions',
        imagePath: 'assets/events.jpg',
      ),
      _CategoryTile(
        title: 'Cafe And Restaurant Essentials',
        imagePath: 'assets/cafe.jpg',
      ),
      _CategoryTile(
        title: 'Employee Engagement',
        imagePath: 'assets/employee.jpg',
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final crossAxisCount = w >= 1000 ? 4 : w >= 760 ? 3 : w >= 520 ? 2 : 1;
        return GridView.count(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1,
          children: items,
        );
      },
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String title;
  final String imagePath;
  const _CategoryTile({required this.title, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/categories'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (c, e, s) => Container(
                  color: const Color(0xFFEDEFF2),
                  alignment: Alignment.center,
                  child: Text(imagePath, style: const TextStyle(color: Colors.black54)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$title >',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6A1B9A),
            ),
          ),
        ],
      ),
    );
  }
}

void _showLoginDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Login'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            TextField(
              decoration: InputDecoration(labelText: 'Phone or Email'),
            ),
            SizedBox(height: 12),
            Text('We will send you an OTP'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Send OTP'),
          ),
        ],
      );
    },
  );
}

