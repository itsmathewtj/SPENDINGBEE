import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/about_page.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';
import 'package:spendingbee_web_user/onboarding/pricing_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           Positioned.fill(
            child: Image.asset(
              'assets/images/bg.jpeg',  
              fit: BoxFit.cover,
            ),
          ),

           Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.35),
            ),
          ),

           Column(
            children: [
              const _TopNav(),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: const [
                      SizedBox(height: 70),

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(child: _HeroLeft()),
                            SizedBox(width: 40),
                            _HeroRight(),
                          ],
                        ),
                      ),

                      SizedBox(height: 80),

                      BrandsMarqueeSection(),

                      HowItWorksSection (),

                      HowItWorksCardsSection(),

                      GrowthStatsSection(),

                      Divider(
                        height: 0,          
                        thickness: 1,       
                        color: Colors.white,  
                        indent: 20,        
                        endIndent: 20,      
                      ),

                      SuccessStoriesSection(),

                      FeaturesSection(),

                      AboutSection(),

                      TestimonialsSection(),

                      Divider(
                        height: 0,          
                        thickness: 1,      
                        color: Color.fromARGB(255, 220, 219, 219),  
                        indent: 20,         
                        endIndent: 20,      
                      ),

                      StatsSection(),

                      PricingSection(),

                      FooterSection(),

                     ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


class _TopNav extends StatelessWidget {
  const _TopNav();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 30),
      decoration: BoxDecoration(
        color: const Color(0xFF020617),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(.05)),
        ),
      ),
      child: Row(
        children: [
          Row(
  children: const [
    Image(
      image: AssetImage('assets/images/Logoo.png'),
      width: 54,   
      height: 54,
      fit: BoxFit.contain,
    ),
    SizedBox(width: 6),
    Text(
      'SpendingBee',
      style: TextStyle(
        color: Color.fromARGB(255, 218, 147, 4),
        fontWeight: FontWeight.w700,
        fontSize: 26,
      ),
    ),
  ],
),

          const Spacer(),
          _NavItem(
  'Features',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const FeaturesPage()),
    );
  },
),
_NavItem(
  'Pricing',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const PricingPage()),
    );
  },
),
_NavItem(
  'Resources',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResourcesPage()),
    );
  },
),
_NavItem(
  'About',
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutPage()),
    );
  },
),
const SizedBox(width: 250),

          InkWell(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  },
  child: const Padding(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Text(
      'Log in',
      style: TextStyle(color: Colors.white70),
    ),
  ),
),
const SizedBox(width: 16),

          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Get Started Free',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _NavItem(
    this.title, {
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}


//First Section
class _HeroLeft extends StatelessWidget {
  const _HeroLeft();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white24),
          ),
          child: const Text(
            '✨ AI-Powered Ad Optimization',
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          'Test, Fix & Scale Your',
          style: TextStyle(
            fontSize: 54,
            height: 1.1,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
               Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color.fromARGB(255, 255, 255, 255),
          Color.fromARGB(255, 255, 255, 255),
        ],
      ).createShader(bounds),
      child: const Text(
        'Ads',
        style: TextStyle(
          fontSize: 54,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    ),

    const SizedBox(width: 6),

    ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color.fromARGB(255, 242, 206, 26),
          Color.fromARGB(255, 95, 226, 143),
        ],
      ).createShader(bounds),
      child: const Text(
        'Before',
        style: TextStyle(
          fontSize: 54,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    ),

    const SizedBox(width: 6),

    ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color.fromARGB(255, 95, 226, 143),
          Color.fromARGB(255, 69, 203, 118),
        ],
      ).createShader(bounds),
      child: const Text(
        'You',
        style: TextStyle(
          fontSize: 54,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    ),

    const SizedBox(width: 6),

    ShaderMask(
      shaderCallback: (bounds) => const LinearGradient(
        colors: [
          Color.fromARGB(255, 69, 203, 118),
          Color.fromARGB(255, 109, 142, 121),
        ],
      ).createShader(bounds),
      child: const Text(
        'Burn',
        style: TextStyle(
          fontSize: 54,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    ),
  ],
),

         ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Color.fromARGB(255, 47, 183, 225), 
              Color.fromARGB(255, 144, 57, 198), 
            ],
          ).createShader(bounds),
          child: const Text(
            'Money',
            style: TextStyle(
              fontSize: 54,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const SizedBox(
          width: 520,
          child: Text(
            'Run AI-powered simulations on your ad campaigns before spending a dollar. '
            'Identify issues, optimize creative, and scale with confidence.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 18,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 16,
          children: const [
            _PrimaryButton(),
            _OutlineButton(),
          ],
        ),
      ],
    );
  }
}
class _HeroRight extends StatelessWidget {
  const _HeroRight();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 570),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.06),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Simulation Score',
                    style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                const Text(
                  '87 / 100',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                const _CampaignTile(
                  title: 'Summer Sale Campaign',
                  subtitle: 'Meta Ads • 3 ad sets',
                  status: 'Healthy',
                  statusColor: Colors.green,
                ),
                const SizedBox(height: 14),
                const _CampaignTile(
                  title: 'Brand Awareness',
                  subtitle: 'Google Ads • 2 ad sets',
                  status: 'Needs Optimization',
                  statusColor: Colors.orange,
                ),
                const SizedBox(height: 24),
                const Divider(color: Colors.white24),
                const SizedBox(height: 16),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _Stat('\$427', 'Waste Saved'),
                    _Stat('3.4x', 'ROAS'),
                    _Stat('87%', 'Score'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class _CampaignTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String status;
  final Color statusColor;

  const _CampaignTile({
    required this.title,
    required this.subtitle,
    required this.status,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // 🔹 GLASS BACKGROUND
        color: Colors.white.withOpacity(0.05),

        // 🔹 INSIDE CARD BORDER LINE
        border: Border.all(
          color: statusColor.withOpacity(0.45), // change opacity if needed
          width: 1,
        ),

        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          /// LEFT TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          /// STATUS CHIP
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),

              // 🔹 BORDER FOR STATUS CHIP
              border: Border.all(
                color: statusColor.withOpacity(0.6),
                width: 1,
              ),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: statusColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _Stat extends StatelessWidget {
  final String value, label;
  const _Stat(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white60)),
      ],
    );
  }
}
class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Text(
        '⚡ Start Free Trial',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _OutlineButton extends StatelessWidget {
  const _OutlineButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white24),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Text(
        '▶ See Live Demo',
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}


//BrandsMarqueeSection
class BrandsMarqueeSection extends StatefulWidget {
  const BrandsMarqueeSection({super.key});

  @override
  State<BrandsMarqueeSection> createState() => _BrandsMarqueeSectionState();
}

class _BrandsMarqueeSectionState extends State<BrandsMarqueeSection> {
  final ScrollController _controller = ScrollController();
  Timer? _timer;

  final double speed = 0.6; // pixels per tick (SAFE)
  final double cardWidth = 240;

  final List<String> brands = [
    'Coca-Cola',
    'Amazon',
    'Google',
    'Meta',
    'Netflix',
    'Spotify',
    'Microsoft',
    'Adobe',
    'Tesla',
    'Uber',
  ];

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _timer = Timer.periodic(const Duration(milliseconds: 16), (_) {
        if (!_controller.hasClients) return;

        final max = _controller.position.maxScrollExtent;
        final next = _controller.offset + speed;

        if (next >= max) {
          _controller.jumpTo(0);
        } else {
          _controller.jumpTo(next);
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          const Text(
            'TRUSTED BY LEADING BRANDS WORLDWIDE',
            style: TextStyle(
              letterSpacing: 1.4,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 40),

          SizedBox(
            height: 90,
            child: ClipRect(
              child: SingleChildScrollView(
                controller: _controller,
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                child: Row(
                  children: [
                    ...brands,
                    ...brands, // duplicate for seamless loop
                  ].map((brand) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: _BrandCard(name: brand),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandCard extends StatelessWidget {
  final String name;
  const _BrandCard({required this.name});

  String get initials =>
      name.split(' ').map((e) => e[0]).take(2).join();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 82,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 243, 243, 243),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(0.05),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  initials.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//HowItWorks Section 
class HowItWorksSection extends StatefulWidget {
  const HowItWorksSection({super.key});

  @override
  State<HowItWorksSection> createState() => _HowItWorksSectionState();
}

class _HowItWorksSectionState extends State<HowItWorksSection> {
  int currentStep = 0;

  final List<_StepData> steps = [
    _StepData(
      title: 'Connect Your Platforms',
      description:
          'Link your ad accounts from Meta, Google, TikTok, and YouTube in just one click.',
      icon: Icons.adjust,
    ),
    _StepData(
      title: 'Run AI Simulations',
      description:
          'Test your campaigns before spending. Our AI predicts performance and ROAS.',
      icon: Icons.play_arrow,
    ),
    _StepData(
      title: 'Get Real-Time Diagnosis',
      description:
          'Monitor campaigns 24/7 and get instant alerts when performance drops.',
      icon: Icons.bar_chart,
    ),
    _StepData(
      title: 'Scale With Confidence',
      description:
          'Scale winning campaigns while minimizing wasted spend.',
      icon: Icons.trending_up,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 7, 20, 73),
            Color.fromARGB(255, 12, 50, 42),
            Color.fromARGB(255, 14, 29, 62),
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            children: [
              _badge(),
              const SizedBox(height: 16),
              const Text(
                'Getting started is easy',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'From setup to scaling in just 4 simple steps',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              const SizedBox(height: 80),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: List.generate(
                        steps.length,
                        (index) => _StepTile(
                          index: index,
                          data: steps[index],
                          isActive: index == currentStep,
                          onTap: () =>
                              setState(() => currentStep = index),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),

                  /// RIGHT FIXED CARD
                  _FixedPreview(
                    step: currentStep,
                    totalSteps: steps.length,
                  ),
                ],
              ),

              const SizedBox(height: 40),
              _ctaButton(),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= RIGHT CARD ================= */

class _FixedPreview extends StatelessWidget {
  final int step;
  final int totalSteps;

  const _FixedPreview({
    required this.step,
    required this.totalSteps,
  });

  String get heading {
    switch (step) {
      case 0:
        return 'Connect Platforms';
      case 1:
        return 'Running Simulation';
      case 2:
        return 'Campaign Health';
      case 3:
        return 'Scaling Results';
      default:
        return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 520,
      height: 420,
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.06),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 ADDED HEADING (ONLY ADDITION)
            Text(
              heading,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                child: _preview(step),
              ),
            ),
            const SizedBox(height: 24),
            _DotsIndicator(
              count: totalSteps,
              activeIndex: step,
            ),
          ],
        ),
      ),
    );
  }

  Widget _preview(int step) {
    switch (step) {
      case 0:
        return const Column(
          key: ValueKey(0),
          children: [
            _PlatformRow('Meta Ads', true),
            _PlatformRow('Google Ads', true),
            _PlatformRow('TikTok Ads', false),
            _PlatformRow('YouTube Ads', false),
          ],
        );
      case 1:
        return const Column(
          key: ValueKey(1),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _CheckItem('Analyzing audience'),
            _CheckItem('Predicting ROAS'),
            _CheckItem('Checking creative'),
            SizedBox(height: 20),
            _HighlightCard('Predicted ROAS: 3.4x'),
          ],
        );
      case 2:
        return const Column(
          key: ValueKey(2),
          children: [
            _StatRow(),
            SizedBox(height: 16),
            _WarningCard('Audience fatigue detected'),
          ],
        );
      case 3:
        return const Column(
          key: ValueKey(3),
          children: [
            _ProgressBar('Before SpendingBee', 0.35, '\$2,500/mo'),
            SizedBox(height: 14),
            _ProgressBar(
              'After SpendingBee',
              1,
              '\$8,200/mo',
              color: Colors.green,
            ),
            SizedBox(height: 20),
            _HighlightCard('+228% Revenue Growth'),
          ],
        );
      default:
        return const SizedBox();
    }
  }
}

/* ================= REMAINING WIDGETS (UNCHANGED) ================= */

Widget _badge() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child:
          const Text('How It Works', style: TextStyle(color: Colors.white)),
    );

Widget _ctaButton() => Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Text(
        'Start Your Free Trial  →',
        style: TextStyle(
            color: Colors.white, fontWeight: FontWeight.w600),
      ),
    );

class _StepData {
  final String title;
  final String description;
  final IconData icon;
  _StepData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

/* --- SMALL UI COMPONENTS (UNCHANGED) --- */

class _PlatformRow extends StatelessWidget {
  final String name;
  final bool connected;
  const _PlatformRow(this.name, this.connected);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Expanded(
              child:
                  Text(name, style: const TextStyle(color: Colors.white))),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: connected
                  ? Colors.green.withOpacity(.2)
                  : Colors.white10,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              connected ? 'Connected' : 'Connect',
              style: TextStyle(
                  color: connected ? Colors.green : Colors.white60,
                  fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckItem extends StatelessWidget {
  final String text;
  const _CheckItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.check_circle,
              color: Colors.green, size: 18),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}

class _HighlightCard extends StatelessWidget {
  final String text;
  const _HighlightCard(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1).withOpacity(.25),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(text,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w600)),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _StatCard('Healthy', '12', Colors.green),
        SizedBox(width: 16),
        _StatCard('Needs Attention', '3', Colors.orange),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatCard(this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class _WarningCard extends StatelessWidget {
  final String text;
  const _WarningCard(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.orange.withOpacity(.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning,
              color: Colors.orange, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child:
                Text(text, style: const TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final String label;
  final double value;
  final String amount;
  final Color color;

  const _ProgressBar(
    this.label,
    this.value,
    this.amount, {
    this.color = Colors.white54,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
                child: Text(label,
                    style:
                        const TextStyle(color: Colors.white70))),
            Text(amount,
                style:
                    const TextStyle(color: Colors.white)),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 8,
            backgroundColor: Colors.white12,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _DotsIndicator extends StatelessWidget {
  final int count;
  final int activeIndex;
  const _DotsIndicator({
    required this.count,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: activeIndex == index ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: activeIndex == index
                ? Colors.white
                : Colors.white24,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}
class _StepTile extends StatelessWidget {
  final int index;
  final _StepData data;
  final bool isActive;
  final VoidCallback onTap;

  const _StepTile({
    required this.index,
    required this.data,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isActive
              ? Colors.white.withOpacity(.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isActive ? Border.all(color: Colors.white24) : null,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isActive
                    ? const Color(0xFF6366F1)
                    : Colors.white12,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(data.icon, color: Colors.white),
            ),
            const SizedBox(width: 16),

            /// ✅ SAFE REPLACEMENT
            Flexible(
              fit: FlexFit.loose,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${index + 1}. ${data.title}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    data.description,
                    style: const TextStyle(color: Colors.white60),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//HowItWorksCards Section
class HowItWorksCardsSection extends StatelessWidget {
  const HowItWorksCardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            children: [
              const Text(
                'How it works',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Go from guesswork to data-driven ad optimization in four simple steps.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                ),
              ),
              const SizedBox(height: 72),

              /// ONE LINE CARDS
              Padding(
  padding: const EdgeInsets.symmetric(horizontal: 26),  
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: const [
      _HoverHowCard(
        step: '1',
        icon: Icons.upload,
        title: 'Connect Your Ads',
        description:
            'Link your Meta, TikTok, Google, or YouTube ad accounts in seconds. '
            'We pull your campaign data securely.',
      ),
      _HoverHowCard(
        step: '2',
        icon: Icons.memory,
        title: 'Run AI Simulation',
        description:
            'Our engine analyzes your creative, audience targeting, offer, '
            'and funnel against industry benchmarks.',
      ),
      _HoverHowCard(
        step: '3',
        icon: Icons.description,
        title: 'Get Actionable Fixes',
        description:
            'Receive a detailed report with prioritized recommendations '
            'to improve performance before you spend.',
      ),
      _HoverHowCard(
        step: '4',
        icon: Icons.rocket_launch,
        title: 'Scale with Confidence',
        description:
            'Apply the fixes, retest, and launch campaigns that are '
            'pre-validated to perform at scale.',
      ),
    ],
  ),
),

            ],
          ),
        ),
      ),
    );
  }
}
class _HoverHowCard extends StatefulWidget {
  final String step;
  final IconData icon;
  final String title;
  final String description;

  const _HoverHowCard({
    required this.step,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<_HoverHowCard> createState() => _HoverHowCardState();
}

class _HoverHowCardState extends State<_HoverHowCard> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: isHover
            ? (Matrix4.identity()..translate(0.0, -6.0))
            : Matrix4.identity(),
        width: 290,
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isHover
                ? const Color.fromARGB(255, 224, 225, 227)
                : const Color.fromARGB(255, 234, 235, 237),  
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              blurRadius: isHover ? 40 : 30,
              offset: const Offset(0, 20),
              color: Colors.black.withOpacity(isHover ? 0.12 : 0.08),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// STEP
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: Color(0xFFEFF6FF),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  widget.step,
                  style: const TextStyle(
                    color: Color(0xFF6366F1),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            /// ICON
            Icon(
              widget.icon,
              size: 32,
              color: const Color(0xFF6366F1),
            ),

            const SizedBox(height: 12),

            /// TITLE
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 12),

            /// DESCRIPTION
            Text(
              widget.description,
              style: const TextStyle(
                fontSize: 15,
                height: 1.6,
                color: Color(0xFF475569),
              ),
            ),

            const SizedBox(height: 22),

            /// LEARN MORE
            const Text(
              'Learn more →',
              style: TextStyle(
                color: Color(0xFF6366F1),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//GrowthStats Section
class GrowthStatsSection extends StatelessWidget {
  const GrowthStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF6C6CF6),
            Color(0xFF6C6CF6),
          ],
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            children: [
              /// TOP TABS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  _TabItem(active: true, title: 'Agencies'),
                  _TabItem(title: 'E-Commerce'),
                  _TabItem(title: 'SaaS'),
                  _TabItem(title: 'Startups'),
                ],
              ),

              const SizedBox(height: 30),

              /// TITLE
              const Text(
                "We're in the business of growing\nbusinesses",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 48,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.2,
                ),
              ),

              const SizedBox(height: 30),

              /// STATS ROW
              Padding(
               padding: const EdgeInsets.symmetric(horizontal: 38),  
               child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _AnimatedStat(
                    value: 87,
                    suffix: '%',
                    label:
                        'of marketers say\nSpendingBee helps them\nreduce wasted ad spend',
                  ),
                  _AnimatedStat(
                    value: 2.5,
                    suffix: 'M+',
                    label:
                        'Total ad spend saved by\nour customers this year',
                  ),
                  _AnimatedStat(
                    value: 340,
                    suffix: '%',
                    label:
                        'Average ROAS\nimprovement within the\nfirst 3 months',
                  ),
                  _AnimatedStat(
                    value: 15,
                    suffix: 'K+',
                    label:
                        'Campaigns optimized and\nsimulations run on our\nplatform',
                  ),
                ],
              ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _TabItem extends StatelessWidget {
  final bool active;
  final String title;

  const _TabItem({this.active = false, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: active ? Colors.white.withOpacity(0.18) : Colors.transparent,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
class _AnimatedStat extends StatefulWidget {
  final double value;
  final String suffix;
  final String label;

  const _AnimatedStat({
    required this.value,
    required this.suffix,
    required this.label,
  });

  @override
  State<_AnimatedStat> createState() => _AnimatedStatState();
}

class _AnimatedStatState extends State<_AnimatedStat>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 10000),
    );

    _animation = Tween<double>(
      begin: 0,
      end: widget.value,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (_, __) {
              final textValue = widget.value < 10
                  ? _animation.value.toStringAsFixed(1)
                  : _animation.value.toInt().toString();

              return Text(
                '$textValue${widget.suffix}',
                style: const TextStyle(
                  fontSize: 70,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF22C55E), // green
                ),
              );
            },
          ),
          const SizedBox(height: 16),
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 17,
              height: 1.6,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}



//SuccessStories Section 
class SuccessStoriesSection extends StatelessWidget {
  const SuccessStoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF6C6CF6),
            Color(0xFF6C6CF6),
          ],
        ),
      ),
      child: Column(
        children: [
          const Text(
            'The most innovative companies optimize with SpendingBee',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 60),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              MediaCard(
                // title: 'Growth Labs',
                subtitle: 'Detected \$15K monthly waste in campaigns',
                imagePath: 'assets/images/first.jpg',
              ),
              SizedBox(width: 24),
              MediaCard(
                // title: 'Digital First',
                subtitle: 'Improved ROAS from 2x to 8x',
                imagePath: 'assets/images/second.jpg',
              ),
              SizedBox(width: 24),
              MediaCard(
                // title: 'Media Pro',
                subtitle: 'Saved \$200K annually on ad spend',
                imagePath: 'assets/images/third.jpg',
              ),
              SizedBox(width: 24),
              MediaCard(
                // title: 'AdScale Agency',
                subtitle: 'Doubled conversion rates in 3 months',
                imagePath: 'assets/images/forth.jpg',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

 
class MediaCard extends StatefulWidget {
  // final String title;
  final String subtitle;
  final String imagePath;

  const MediaCard({
    super.key,
    // required this.title,
    required this.subtitle,
    required this.imagePath,
  });

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: GestureDetector(
        onTap: () => showDialog(
          context: context,
          barrierColor: Colors.black.withOpacity(0.6),
          builder: (_) => const VideoModal(),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: 280,
            height: 320,
            child: Stack(
              children: [
                /// IMAGE
                AnimatedScale(
                  scale: hover ? 1.08 : 1.0,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  child: Image.asset(
                    widget.imagePath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),

                /// DARK OVERLAY
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.transparent, Colors.black54],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),

                /// TEXT
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: 72,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text(
                      //   widget.title,
                      //   style: const TextStyle(
                      //     color: Colors.white,
                      //     fontSize: 20,
                      //     fontWeight: FontWeight.w700,
                      //   ),
                      // ),
                      const SizedBox(height: 6),
                      Text(
                        widget.subtitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),

                 Positioned(
                  bottom: 16,
                  left: 16,
                  right: 0,
                  child: AnimatedOpacity(
                    opacity: hover ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: const Center(
                      child: _PlayButton(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

 
class _PlayButton extends StatelessWidget {
  const _PlayButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.25),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.play_arrow,
        color: Colors.white,
        size: 36,
      ),
    );
  }
}

 
class VideoModal extends StatelessWidget {
  const VideoModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(40),
      child: Stack(
        children: [
          Container(
            width: 900,
            height: 520,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF5E6CF2),
                  Color(0xFF22C55E),
                ],
              ),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.play_circle, size: 80, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'Customer Success Story',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Video testimonial coming soon',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),

          /// CLOSE BUTTON
          Positioned(
            right: 16,
            top: 16,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.close, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}


//Features Section
class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,  
      padding: const EdgeInsets.symmetric(vertical: 100),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240),  
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),  
            child: Column(
              children: [
                const Text(
                  'Everything you need to fix ads, not guess',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'A complete toolkit for modern advertisers who want data-driven decisions.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
                const SizedBox(height: 80),

                GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  mainAxisSpacing: 32,
                  crossAxisSpacing: 32,
                  childAspectRatio: 1.35,
                  physics: const NeverScrollableScrollPhysics(),
                  children: const [
                    FeatureCard(
                      icon: Icons.bar_chart_rounded,
                      title: 'AI-Powered Simulations',
                      points: [
                        'Predict performance before spend',
                        'Benchmark against industry standards',
                        'Get a comprehensive health score',
                      ],
                    ),
                    FeatureCard(
                      icon: Icons.radar_rounded,
                      title: 'Audience Intelligence',
                      points: [
                        'Analyze targeting overlap',
                        'Detect audience fatigue signals',
                        'Optimize for conversions',
                      ],
                    ),
                    FeatureCard(
                      icon: Icons.palette_rounded,
                      title: 'Creative Analysis',
                      points: [
                        'Score ad visuals and copy',
                        'Identify winning patterns',
                        'A/B test recommendations',
                      ],
                    ),
                    FeatureCard(
                      icon: Icons.groups_rounded,
                      title: 'Competitor Insights',
                      points: [
                        'Track competitor ad strategies',
                        'Benchmark your position',
                        'Spot market opportunities',
                      ],
                    ),
                    FeatureCard(
                      icon: Icons.flash_on_rounded,
                      title: 'Real-time Diagnosis',
                      points: [
                        'Monitor live campaign health',
                        'Get instant alerts on issues',
                        'Track waste and leaks',
                      ],
                    ),
                    FeatureCard(
                      icon: Icons.shield_rounded,
                      title: 'Scaling Playbooks',
                      points: [
                        'Follow proven scaling frameworks',
                        'Step-by-step guidance',
                        'Risk-adjusted recommendations',
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

 
class FeatureCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final List<String> points;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.points,
  });

  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,

        /// ✅ SAFE HOVER LIFT (NO OVERFLOW)
        transform: hovered
            ? (Matrix4.identity()..translate(0.0, -4.0))
            : Matrix4.identity(),

        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),

          /// BORDER
          border: Border.all(
            color: hovered
                ? const Color.fromARGB(255, 223, 224, 249)
                : const Color.fromARGB(255, 234, 234, 234),
            width: 1.2,
          ),

          /// SHADOW (SAFE VALUES)
          boxShadow: [
            BoxShadow(
              blurRadius: hovered ? 24 : 14,
              offset: const Offset(0, 10),
              color: Colors.black.withOpacity(
                hovered ? 0.10 : 0.05,
              ),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // ✅ prevents overflow
          children: [
            /// ICON (ONLY ICON ZOOMS — SAFE)
            AnimatedScale(
              scale: hovered ? 1.12 : 1.0,
              duration: const Duration(milliseconds: 220),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  widget.icon,
                  color: const Color(0xFF6366F1),
                  size: 22,
                ),
              ),
            ),

            const SizedBox(height: 18),

            /// TITLE
            Text(
              widget.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis, // ✅ safe
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 14),

            /// BULLET POINTS (SAFE WRAPPING)
            ...widget.points.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '• ',
                      style: TextStyle(
                        color: Color(0xFF6366F1),
                        fontSize: 18,
                        height: 1.3,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        e,
                        softWrap: true,
                        style: const TextStyle(
                          fontSize: 14.5,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 6),

            /// LINK
            const Text(
              'View screenshots →',
              style: TextStyle(
                color: Color(0xFF6366F1),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



//About Section

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color.fromARGB(255, 246, 245, 245),
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 120),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT SIDE
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TAG
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEFF2FF),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'About SpendingBee',
                        style: TextStyle(
                          color: Color(0xFF6366F1),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),

                    /// TITLE
                    const Text(
                      "We help marketers stop wasting\nmoney on ads that don't work",
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                        color: Color(0xFF0F172A),
                      ),
                    ),

                    const SizedBox(height: 4),

                    /// DESCRIPTION
                    const Text(
                      "SpendingBee was founded by a team of performance marketers and data scientists who were frustrated by the guesswork in digital advertising. We built the tool we always wished existed—one that lets you test, analyze, and optimize campaigns before spending your budget.",
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.7,
                        color: Color(0xFF475569),
                      ),
                    ),

                    const SizedBox(height: 4),

                    /// FEATURES
                    Wrap(
                      spacing: 80,
                      runSpacing: 20,
                      children: const [
                        FeatureItem(
                          icon: Icons.track_changes_rounded,
                          title: 'Data-Driven',
                          description:
                              'Every recommendation backed by real performance data',
                        ),
                        FeatureItem(
                          icon: Icons.auto_awesome_rounded,
                          title: 'AI-Powered',
                          description:
                              'Advanced algorithms predict campaign outcomes',
                        ),
                        FeatureItem(
                          icon: Icons.shield_rounded,
                          title: 'Secure',
                          description:
                              'Enterprise-grade security for your data',
                        ),
                        FeatureItem(
                          icon: Icons.rocket_launch_rounded,
                          title: 'Fast Results',
                          description:
                              'See improvements within your first week',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 80),

              /// RIGHT SIDE
              Expanded(
                flex: 7,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    /// MAIN CARD
                    Container(
                      padding: const EdgeInsets.all(36),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 40,
                            offset: const Offset(0, 20),
                          ),
                        ],
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InfoBlock(
                            title: 'Mission',
                            content:
                                'Empower every marketer to make data-driven decisions and maximize their advertising ROI.',
                          ),
                          SizedBox(height: 32),
                          Divider(),
                          SizedBox(height: 32),
                          InfoBlock(
                            title: 'Vision',
                            content:
                                'A world where no marketing budget is wasted on underperforming campaigns.',
                          ),
                          SizedBox(height: 32),
                          Divider(),
                          SizedBox(height: 32),
                          InfoBlock(
                            title: 'Founded',
                            content: '2023 • San Francisco, CA',
                          ),
                        ],
                      ),
                    ),

                    /// STATS
                    const Positioned(
                      bottom: -80,
                      left: 40,
                      child: StatCard(
                        value: '50+',
                        label: 'Team Members',
                      ),
                    ),
                    const Positioned(
                      bottom: -80,
                      right: 40,
                      child: StatCard(
                        value: '30+',
                        label: 'Countries',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureItem({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: const Color(0xFF6366F1)),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
}
class InfoBlock extends StatelessWidget {
  final String title;
  final String content;

  const InfoBlock({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF64748B),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xFF0F172A),
          ),
        ),
      ],
    );
  }
}
class StatCard extends StatelessWidget {
  final String value;
  final String label;

  const StatCard({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,   
      height: 110,   
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 30,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//Testimonials Section 

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({super.key});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  int currentIndex = 0;

  final testimonials = [
    {
      "text":
          "SpendingBee saved us 15,000 in wasted ad spend in just the first month. The simulation feature is a game-changer for our agency.",
      "name": "Sarah Chen",
      "role": "Marketing Director, Growth Labs Agency",
      "initials": "SC",
    },
    {
      "text":
          "We used to guess which campaigns would work. Now we know before spending a single dollar. Our ROAS improved by 340% in 3 months.",
      "name": "Michael Rodriguez",
      "role": "Head of Performance, E-Commerce Plus",
      "initials": "MR",
    },
    {
      "text":
          "The waste detection feature alone pays for the subscription 10x over. It's like having an expert auditor on your team 24/7.",
      "name": "Emily Watson",
      "role": "Founder & CEO, Digital First Media",
      "initials": "EW",
    },
    {
      "text":
          "Finally, a tool that helps us optimize campaigns across all platforms in one place. The competitor insights are invaluable.",
      "name": "James Park",
      "role": "Performance Marketing Lead, TechScale Inc",
      "initials": "JP",
    },
  ];

  void next() {
    setState(() {
      currentIndex = (currentIndex + 1) % testimonials.length;
    });
  }

  void prev() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + testimonials.length) % testimonials.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final data = testimonials[currentIndex];

    return Container(
      color: Colors.white, // ✅ PURE WHITE BACKGROUND (ONLY CHANGE)
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 80),
        child: Column(
          children: [
            /// BADGE
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF2FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "Testimonials",
                style: TextStyle(
                  color: Color(0xFF6366F1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// TITLE
            const Text(
              "What our customers say",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w800,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 12),

            /// SUBTITLE
            const Text(
              "Join thousands of marketers who've transformed their ad performance",
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 80),

            /// CARD + ARROWS
            SizedBox(
              width: 1100,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  _TestimonialCard(data),

                  Positioned(
                    left: -22,
                    child: _ArrowButton(
                      icon: Icons.chevron_left,
                      onTap: prev,
                    ),
                  ),

                  Positioned(
                    right: -22,
                    child: _ArrowButton(
                      icon: Icons.chevron_right,
                      onTap: next,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// DOT INDICATORS
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                testimonials.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  height: 8,
                  width: index == currentIndex ? 32 : 8,
                  decoration: BoxDecoration(
                    color: index == currentIndex
                        ? const Color(0xFF6366F1)
                        : const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final Map<String, String> data;

  const _TestimonialCard(this.data);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 900,
      height: 320,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 54, vertical: 46),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 246, 245, 245),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 42, 44, 169).withOpacity(0.15),
              blurRadius: 60,
              offset: const Offset(0, 30),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(
                5,
                (_) => const Icon(Icons.star,
                    size: 22, color: Color(0xFFF59E0B)),
              ),
            ),
            const SizedBox(height: 28),
            Text(
              '"${data["text"]}"',
              style: const TextStyle(
                fontSize: 22,
                height: 1.6,
                color: Color(0xFF0F172A),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: const Color(0xFF6366F1),
                  child: Text(
                    data["initials"]!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data["name"]!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data["role"]!,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ArrowButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
  BoxShadow(
    color: const Color(0xFF6366F1).withOpacity(0.18),
    blurRadius: 20,
    spreadRadius: 2,
    offset: const Offset(4, 4), // ✅ shadow on all sides
  ),
],

        ),
        child: Icon(icon, size: 22, color: const Color(0xFF0F172A)),
      ),
    );
  }
}


//Stats Section
class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 90, horizontal: 80,),
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _StatItem(
                value: '10,000+',
                label: 'Active Users',
              ),
              _StatItem(
                value: '\$2.5M+',
                label: 'Waste Detected',
              ),
              _StatItem(
                value: '340%',
                label: 'Avg. ROAS Improvement',
              ),
              _StatItem(
                value: '98%',
                label: 'Customer Satisfaction',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 44,
            fontWeight: FontWeight.w700,
            color: Color(0xFF0F172A), // Dark navy
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Color(0xFF6B7280), // Soft gray
          ),
        ),
      ],
    );
  }
}


//Pricing Section


class PricingSection extends StatefulWidget {
  const PricingSection({super.key});

  @override
  State<PricingSection> createState() => _PricingSectionState();
}

class _PricingSectionState extends State<PricingSection> {
  bool isSubscription = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60),
      color: const Color(0xfff8fafc),
      child: Column(
        children: [
          /// TITLE
          const Text(
            "Simple, transparent pricing",
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            "Choose a subscription or pay only when you need it.",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 40),

          /// TOGGLE
          _pricingToggle(),

          const SizedBox(height: 60),

          /// PRICING CARDS
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: isSubscription
                ? _subscriptionPlans()
                : _oneTimePlans(),
          ),
        ],
      ),
    );
  }

  Widget _pricingToggle() {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _toggleButton("Subscriptions", true),
          _toggleButton("One-time Use", false),
        ],
      ),
    );
  }

  Widget _toggleButton(String text, bool value) {
    final isActive = isSubscription == value;

    return InkWell(
      onTap: () => setState(() => isSubscription = value),
      borderRadius: BorderRadius.circular(25),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isActive ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }

 
  Widget _subscriptionPlans() {
    return Wrap(
      spacing: 30,
      runSpacing: 30,
      alignment: WrapAlignment.center,
      children: [
        HoverWrapper(
          child: const PricingCard(
            title: "Starter",
            price: "\$29",
            subtitle: "10 simulations/mo",
            features: [
              "1 Workspace",
              "2 Platforms",
              "1 Team member",
              "Email support",
            ],
            tag: "Best for Solo",
          ),
        ),
        HoverWrapper(
          child: const PricingCard(
            title: "Growth",
            price: "\$79",
            subtitle: "50 simulations/mo",
            features: [
              "5 Workspaces",
              "All Platforms",
              "5 Team members",
              "Priority support",
              "Competitor intelligence",
            ],
            highlighted: true,
            tag: "Most Popular",
          ),
        ),
        HoverWrapper(
          child: const PricingCard(
            title: "Pro",
            price: "\$199",
            subtitle: "Unlimited simulations",
            features: [
              "Unlimited Workspaces",
              "All Platforms",
              "Unlimited Team members",
              "Dedicated support",
              "White-label reports",
              "API access",
            ],
            tag: "For Agencies",
          ),
        ),
      ],
    );
  }

 
  Widget _oneTimePlans() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          _fixedOneTimeCard(
            const PricingCard(
              title: "Single",
              price: "\$9",
              subtitle: "1 simulation",
              buttonText: "Buy Now",
            ),
          ),
          const SizedBox(width: 20),
          _fixedOneTimeCard(
            const PricingCard(
              title: "Full Funnel",
              price: "\$39",
              subtitle: "5 simulations",
              tag: "Save 13%",
              buttonText: "Buy Now",
            ),
          ),
          const SizedBox(width: 20),
          _fixedOneTimeCard(
            const PricingCard(
              title: "Pack 10",
              price: "\$69",
              subtitle: "10 simulations",
              tag: "Save 23%",
              buttonText: "Buy Now",
            ),
          ),
          const SizedBox(width: 20),
          _fixedOneTimeCard(
            const PricingCard(
              title: "Pack 50",
              price: "\$299",
              subtitle: "50 simulations",
              tag: "Save 34%",
              buttonText: "Buy Now",
            ),
          ),
        ],
      ),
    );
  }
}

 
Widget _fixedOneTimeCard(Widget child) {
  return HoverWrapper(
    child: SizedBox(
      width: 240,
      height: 320,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: child,
      ),
    ),
  );
}

 
class PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final String subtitle;
  final List<String>? features;
  final bool highlighted;
  final String? tag;
  final String buttonText;

  const PricingCard({
    super.key,
    required this.title,
    required this.price,
    required this.subtitle,
    this.features,
    this.highlighted = false,
    this.tag,
    this.buttonText = "Start 7-day free trial",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 30,
            color: Colors.black.withOpacity(0.05),
          )
        ],
        border: highlighted
            ? Border.all(color: Colors.deepPurple, width: 2)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (tag != null)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                tag!,
                style: const TextStyle(
                  color: Colors.deepPurple,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            price,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          if (features != null)
            ...features!.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.check,
                        size: 18, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(child: Text(e)),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    highlighted ? Colors.deepPurple : Colors.white,
                foregroundColor:
                    highlighted ? Colors.white : Colors.black,
                elevation: 0,
                side: highlighted
                    ? null
                    : BorderSide(color: Colors.grey.shade300),
                padding:
                    const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: Text(buttonText),
            ),
          ),
        ],
      ),
    );
  }
}

/// ================= HOVER WRAPPER =================

class HoverWrapper extends StatefulWidget {
  final Widget child;

  const HoverWrapper({super.key, required this.child});

  @override
  State<HoverWrapper> createState() => _HoverWrapperState();
}

class _HoverWrapperState extends State<HoverWrapper> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: _hovering
            ? (Matrix4.identity()..translate(0.0, -8.0))
            : Matrix4.identity(),
        child: widget.child,
      ),
    );
  }
}


//Footer Section
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color.fromARGB(255, 4, 10, 39),
            Color.fromARGB(255, 4, 10, 39),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP CONTENT
          Wrap(
            spacing: 130,
            runSpacing: 50,
            children: [
              _FooterBrand(),
              _FooterColumn(
                title: 'Product',
                items: ['Features', 'Pricing', 'Integrations', 'Changelog'],
              ),
              _FooterColumn(
                title: 'Resources',
                items: ['Cocumentation', 'Blog', 'Case Studies', 'Help Center'],
              ),
              _FooterColumn(
                title: 'Company',
                items: ['About', 'Careers', 'Contact', 'Partners'],
              ),
              _FooterColumn(
                title: 'Legal',
                items: ['Privacy Policy', 'Terms of Service', 'Cookie Policy'],
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// DIVIDER
          Divider(color: Colors.white.withOpacity(0.12)),

          const SizedBox(height: 20),

          /// BOTTOM ROW
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                '© 2024 SpendingBee. All rights reserved.',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              const _FooterTextLink('Twitter'),
              const SizedBox(width: 24),
              const _FooterTextLink('LinkedIn'),
              const SizedBox(width: 24),
              const _FooterTextLink('YouTube'),
            ],
          ),
        ],
      ),
    );
  }
}
class _FooterBrand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Row(
              children: [
                // Image.asset(
                //   'assets/images/Logos.png',
                //   height: 36,
                //   fit: BoxFit.contain,
                // ),
                const SizedBox(width: 4),
                const Text(
                  'Spending',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
                const Text(
                  'Bee',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ],
            ),

          const SizedBox(height: 18),
          const Text( 
            'Test, fix, and scale your ads with AI-powered simulations.',
            style: TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 15,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 24),

          /// SOCIAL ICONS
          // Row(
          //   children: const [
          //     _SocialIcon(Icons.alternate_email),
          //     _SocialIcon(Icons.business),
          //     _SocialIcon(Icons.play_circle_outline),
          //     _SocialIcon(Icons.camera_alt_outlined),
          //   ],
          // ),
        ],
      ),
    );
  }
}
class _FooterColumn extends StatelessWidget {
  final String title;
  final List<String> items;

  const _FooterColumn({
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 16),
        ...items.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              e,
              style: const TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterStatus extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _FooterStatus(this.icon, this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
class _FooterTextLink extends StatelessWidget {
  final String text;

  const _FooterTextLink(this.text);

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
