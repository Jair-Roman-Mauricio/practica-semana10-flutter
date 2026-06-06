import 'package:flutter/material.dart';

void main() {
  runApp(const MaxVisualApp());
}

class MaxVisualApp extends StatelessWidget {
  const MaxVisualApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HBO Max Home Visual',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        fontFamily: 'Arial',
        textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      home: const MaxHomePage(),
    );
  }
}

class MaxHomePage extends StatelessWidget {
  const MaxHomePage({super.key});

  static const _navItems = ['Series', 'Movies', 'HBO', 'Sports', 'Collections'];
  static const _popularTitles = [
    _CardData('THE LAST NIGHT', 'assets/images/content_last_night.png'),
    _CardData('DRAGON HOUSE', 'assets/images/content_dragon_house.png'),
    _CardData('TRUE CASES', 'assets/images/content_true_cases.png'),
    _CardData('PARADISE BAY', 'assets/images/content_paradise_bay.png'),
    _CardData('CITY LIMITS', 'assets/images/content_city_limits.png'),
  ];
  static const _brandTitles = [
    _CardData('HBO', 'assets/images/brand_stage.png', Color(0xff1f1f24)),
    _CardData(
      'MAX ORIGINAL',
      'assets/images/brand_stage.png',
      Color(0xff15223a),
    ),
    _CardData('DC', 'assets/images/brand_stage.png', Color(0xff154879)),
    _CardData(
      'WARNER BROS.',
      'assets/images/brand_stage.png',
      Color(0xff513712),
    ),
    _CardData('DISCOVERY', 'assets/images/brand_stage.png', Color(0xff123f37)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isCompact = constraints.maxWidth < 920;

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _TopBar(isCompact: isCompact)),
              SliverToBoxAdapter(child: _HeroSection(isCompact: isCompact)),
              const SliverToBoxAdapter(
                child: _ContentBand(
                  title: 'Popular on HBO Max',
                  children: _popularTitles,
                ),
              ),
              const SliverToBoxAdapter(
                child: _ContentBand(
                  title: 'Featured brands',
                  children: _brandTitles,
                  compactCards: true,
                ),
              ),
              SliverToBoxAdapter(child: _PlansSection(isCompact: isCompact)),
              const SliverToBoxAdapter(child: _Footer()),
            ],
          );
        },
      ),
    );
  }
}

class _CardData {
  const _CardData(this.title, this.imagePath, [this.tint]);

  final String title;
  final String imagePath;
  final Color? tint;
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isCompact ? 70 : 82,
      padding: EdgeInsets.symmetric(horizontal: isCompact ? 18 : 42),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.92),
        border: const Border(
          bottom: BorderSide(color: Color(0x221f7fff), width: 1),
        ),
      ),
      child: Row(
        children: [
          const _MaxLogo(),
          if (!isCompact) ...[
            const SizedBox(width: 44),
            for (final item in MaxHomePage._navItems) _NavItem(label: item),
          ],
          const Spacer(),
          if (!isCompact) const _GhostButton(label: 'Sign In'),
          const SizedBox(width: 12),
          const _PrimaryButton(label: 'Subscribe Now', small: true),
        ],
      ),
    );
  }
}

class _MaxLogo extends StatelessWidget {
  const _MaxLogo();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'HBO',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
          ),
        ),
        SizedBox(width: 6),
        Text(
          'max',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 26),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xffd7d9df),
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final height = isCompact ? 690.0 : 760.0;

    return SizedBox(
      height: height,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/max_style_hero.png',
            fit: BoxFit.cover,
            alignment: isCompact ? Alignment.centerRight : Alignment.center,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  Colors.black,
                  Colors.black.withValues(alpha: 0.86),
                  Colors.black.withValues(alpha: 0.24),
                ],
                stops: const [0, 0.48, 1],
              ),
            ),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x33000000), Color(0x00000000), Colors.black],
                stops: [0, 0.56, 1],
              ),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: isCompact ? 520 : 650),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  isCompact ? 24 : 70,
                  30,
                  isCompact ? 24 : 32,
                  0,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _BrandStrip(),
                    SizedBox(height: isCompact ? 28 : 36),
                    Text(
                      'The One to Watch',
                      style: TextStyle(
                        fontSize: isCompact ? 48 : 82,
                        height: 0.92,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Stream HBO, hit movies, iconic series, live sports, true crime, reality, and more.',
                      style: TextStyle(
                        color: const Color(0xffeceff7),
                        fontSize: isCompact ? 18 : 22,
                        height: 1.32,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Wrap(
                      spacing: 14,
                      runSpacing: 14,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: const [
                        _PrimaryButton(label: 'Subscribe Now'),
                        _GhostButton(label: 'Sign In'),
                      ],
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Plans start at \$9.99/month. Cancel anytime.',
                      style: TextStyle(
                        color: Color(0xffaeb5c7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandStrip extends StatelessWidget {
  const _BrandStrip();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 10,
      children: const [
        _MiniBrand(label: 'HBO'),
        _MiniBrand(label: 'MAX ORIGINALS'),
        _MiniBrand(label: 'WARNER BROS.'),
        _MiniBrand(label: 'DC'),
        _MiniBrand(label: 'DISCOVERY'),
      ],
    );
  }
}

class _MiniBrand extends StatelessWidget {
  const _MiniBrand({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xfff4f7ff),
        fontSize: 12,
        fontWeight: FontWeight.w900,
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, this.small = false});

  final String label;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: small ? 42 : 52,
      padding: EdgeInsets.symmetric(horizontal: small ? 18 : 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331f7fff),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: Colors.black,
          fontSize: small ? 12 : 14,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _GhostButton extends StatelessWidget {
  const _GhostButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 19),
      alignment: Alignment.center,
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _ContentBand extends StatelessWidget {
  const _ContentBand({
    required this.title,
    required this.children,
    this.compactCards = false,
  });

  final String title;
  final List<_CardData> children;
  final bool compactCards;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 34, 0, 20),
      color: Colors.black,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 24),
            child: Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.chevron_right, color: Color(0xffcbd2e4)),
                const SizedBox(width: 22),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: compactCards ? 150 : 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(right: 24),
              itemBuilder: (context, index) {
                final item = children[index];
                return _PosterCard(
                  title: item.title,
                  imagePath: item.imagePath,
                  tint: item.tint,
                  compact: compactCards,
                );
              },
              separatorBuilder: (_, _) => const SizedBox(width: 14),
              itemCount: children.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _PosterCard extends StatelessWidget {
  const _PosterCard({
    required this.title,
    required this.imagePath,
    required this.compact,
    this.tint,
  });

  final String title;
  final String imagePath;
  final bool compact;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: compact ? 16 / 8.5 : 16 / 10,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: const Color(0x22ffffff)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x55000000),
              blurRadius: 18,
              offset: Offset(0, 12),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              imagePath,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (context, error, stackTrace) =>
                  const ColoredBox(color: Color(0xff11141d)),
            ),
            if (tint != null)
              ColoredBox(color: tint!.withValues(alpha: compact ? 0.48 : 0.28)),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: compact ? 0.20 : 0.06),
                    Colors.black.withValues(alpha: compact ? 0.54 : 0.22),
                    Colors.black.withValues(alpha: compact ? 0.86 : 0.76),
                  ],
                  stops: const [0, 0.54, 1],
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.44),
                    Colors.black.withValues(alpha: 0.08),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 18,
              right: 18,
              bottom: 18,
              child: Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: compact ? 17 : 22,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlansSection extends StatelessWidget {
  const _PlansSection({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final cards = const [
      _PlanCard(
        name: 'Basic With Ads',
        price: '\$9.99',
        details: 'Stream in Full HD on 2 devices',
      ),
      _PlanCard(
        name: 'Standard',
        price: '\$16.99',
        details: 'Ad-free entertainment and downloads',
        featured: true,
      ),
      _PlanCard(
        name: 'Premium',
        price: '\$20.99',
        details: '4K UHD, Dolby Atmos, and 4 devices',
      ),
    ];

    return Container(
      padding: EdgeInsets.fromLTRB(24, 56, 24, isCompact ? 46 : 70),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Color(0xff050914), Colors.black],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            children: [
              const Text(
                'Choose your HBO Max plan',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 12),
              const Text(
                'Every plan includes premium series, blockbuster movies, originals, and more.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xffb8bfd0),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30),
              if (isCompact)
                Column(children: cards)
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: cards[0]),
                    const SizedBox(width: 16),
                    Expanded(child: cards[1]),
                    const SizedBox(width: 16),
                    Expanded(child: cards[2]),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.name,
    required this.price,
    required this.details,
    this.featured = false,
  });

  final String name;
  final String price;
  final String details;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: featured ? Colors.white : const Color(0xff0d111c),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: featured ? Colors.white : const Color(0xff20283b),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            name,
            style: TextStyle(
              color: featured ? Colors.black : Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: TextStyle(
                  color: featured ? Colors.black : Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Text(
                  '/mo',
                  style: TextStyle(
                    color: featured ? Colors.black54 : const Color(0xff9fa8bc),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            details,
            style: TextStyle(
              color: featured
                  ? const Color(0xff30343e)
                  : const Color(0xffaeb7cc),
              height: 1.35,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 24),
          _PlanPill(featured: featured),
        ],
      ),
    );
  }
}

class _PlanPill extends StatelessWidget {
  const _PlanPill({required this.featured});

  final bool featured;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: featured ? Colors.black : Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        'SELECT PLAN',
        style: TextStyle(
          color: featured ? Colors.white : Colors.black,
          fontSize: 12,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      color: Colors.black,
      child: const Column(
        children: [
          _MaxLogo(),
          SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 22,
            runSpacing: 12,
            children: [
              Text('Privacy', style: _footerStyle),
              Text('Terms', style: _footerStyle),
              Text('Help', style: _footerStyle),
              Text('Devices', style: _footerStyle),
              Text('About', style: _footerStyle),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Static Flutter visual recreation for practice. No functionality included.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xff788197), fontSize: 12),
          ),
        ],
      ),
    );
  }
}

const _footerStyle = TextStyle(
  color: Color(0xffb5bdd0),
  fontSize: 13,
  fontWeight: FontWeight.w700,
);
