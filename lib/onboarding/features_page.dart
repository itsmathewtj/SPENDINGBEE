import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/about_page.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';
import 'package:spendingbee_web_user/onboarding/pricing_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';

class FeaturesPage extends StatelessWidget {
  const FeaturesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
  top: 0,
  left: 0,
  right: 0,
  height: 420,  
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
 
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(child: FeaturesHeaderSection()),
                          ],
                        ),
                      ),

                      FeaturesGridSection(),

                      PlatformsSection(),

                      CtaBannerSection(),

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



//Features Cta Section
class FeaturesHeaderSection extends StatelessWidget {
  const FeaturesHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: 10000, // ✅ FULL WIDTH
      constraints: BoxConstraints(
        minHeight: screenHeight * 0.5, // ✅ ADJUST HEIGHT HERE
      ),
      padding: const EdgeInsets.symmetric(vertical: 16), // tighter padding
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Powerful features for modern marketers",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 20),

          const SizedBox(
            width: 760,
            child: Text(
              "Everything you need to test, optimize, and scale your ad campaigns with confidence.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: Colors.white70,
                height: 1.6,
              ),
            ),
          ),

          const SizedBox(height: 40),

          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.flash_on, size: 20),
            label: const Text(
              "Start Free Trial",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6366F1),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 18,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }
}


//FeaturesGrid Section
class FeaturesGridSection extends StatelessWidget {
  const FeaturesGridSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: GridView.count(
            crossAxisCount: 3,
            crossAxisSpacing: 32,
            mainAxisSpacing: 32,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),

            /// 🔥 CARD HEIGHT CONTROL
            childAspectRatio: 1.0, // Taller cards

            children: const [
              HoverCard(
                child: FeatureCard(
                  icon: Icons.play_arrow,
                  iconBg: Color(0xFFEFF6FF),
                  iconColor: Color(0xFF6366F1),
                  title: "AI-Powered Simulations",
                  description:
                      "Test your ad campaigns before spending a dollar. Our AI analyzes your creative, targeting, and offer to predict performance.",
                  bullets: [
                    "Predict ROAS before launch",
                    "Test multiple variations",
                    "Get optimization recommendations",
                    "Save budget on failed experiments",
                  ],
                ),
              ),
              HoverCard(
                child: FeatureCard(
                  icon: Icons.monitor_heart_outlined,
                  iconBg: Color(0xFFECFDF5),
                  iconColor: Color(0xFF22C55E),
                  title: "Campaign Diagnosis",
                  description:
                      "Real-time health monitoring for all your live campaigns. Get instant alerts when performance drops.",
                  bullets: [
                    "24/7 campaign monitoring",
                    "Instant issue detection",
                    "Automated fix suggestions",
                    "Performance trend analysis",
                  ],
                ),
              ),
              HoverCard(
                child: FeatureCard(
                  icon: Icons.warning_amber_outlined,
                  iconBg: Color(0xFFFFF7ED),
                  iconColor: Color(0xFFF59E0B),
                  title: "Waste Detection",
                  description:
                      "Identify where your ad budget is being wasted. Find underperforming segments and budget leaks.",
                  bullets: [
                    "Budget leak identification",
                    "Audience waste analysis",
                    "Creative fatigue detection",
                    "ROI optimization insights",
                  ],
                ),
              ),
              HoverCard(
                child: FeatureCard(
                  icon: Icons.groups_outlined,
                  iconBg: Color(0xFFEFF6FF),
                  iconColor: Color(0xFF3B82F6),
                  title: "Competitor Intelligence",
                  description:
                      "See what your competitors are doing. Analyze their creatives, offers, and ad strategies.",
                  bullets: [
                    "Track competitor ads",
                    "Analyze creative strategies",
                    "Benchmark performance",
                    "Discover winning patterns",
                  ],
                ),
              ),
              HoverCard(
                child: FeatureCard(
                  icon: Icons.menu_book_outlined,
                  iconBg: Color(0xFFF5F3FF),
                  iconColor: Color(0xFF6366F1),
                  title: "Scaling Playbooks",
                  description:
                      "Step-by-step guides for scaling your winning campaigns. Follow proven strategies from top performers.",
                  bullets: [
                    "Proven scaling frameworks",
                    "Budget increase guides",
                    "Platform-specific tactics",
                    "Risk mitigation strategies",
                  ],
                ),
              ),
              HoverCard(
                child: FeatureCard(
                  icon: Icons.description_outlined,
                  iconBg: Color(0xFFECFDF5),
                  iconColor: Color(0xFF22C55E),
                  title: "Advanced Reports",
                  description:
                      "Comprehensive reports that give you actionable insights. White-label options for agencies.",
                  bullets: [
                    "Custom report builder",
                    "White-label branding",
                    "Automated scheduling",
                    "Export in multiple formats",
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
class FeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String description;
  final List<String> bullets;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.bullets,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            color: Colors.black.withOpacity(0.06),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.6,
              color: Color(0xFF475569),
            ),
          ),
          const SizedBox(height: 18),
          ...bullets.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: CircleAvatar(
                      radius: 3,
                      backgroundColor: Color(0xFF22C55E),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF334155),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class HoverCard extends StatefulWidget {
  final Widget child;

  const HoverCard({super.key, required this.child});

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        transform: _hovered
            ? (Matrix4.identity()..translate(0, -10))
            : Matrix4.identity(),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              blurRadius: _hovered ? 40 : 20,
              offset: const Offset(0, 12),
              color: Colors.black.withOpacity(_hovered ? 0.12 : 0.06),
            ),
          ],
        ),
        child: widget.child,
      ),
    );
  }
}



//Platforms Section
class PlatformsSection extends StatelessWidget {
  const PlatformsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          /// TITLE
          const Text(
            "Works with your favorite platforms",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 16),

          /// SUBTITLE
          const SizedBox(
            width: 720,
            child: Text(
              "Connect your ad accounts in seconds and start optimizing across all major platforms.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                height: 1.6,
                color: Color(0xFF475569),
              ),
            ),
          ),

          const SizedBox(height: 80),

          /// PLATFORM CARDS
          Wrap(
            spacing: 32,
            runSpacing: 32,
            alignment: WrapAlignment.center,
            children: const [
              PlatformCard(
                letter: "M",
                title: "Meta Ads",
                subtitle: "Facebook & Instagram",
              ),
              PlatformCard(
                letter: "G",
                title: "Google Ads",
                subtitle: "Search & Display",
              ),
              PlatformCard(
                letter: "T",
                title: "TikTok Ads",
                subtitle: "Video advertising",
              ),
              PlatformCard(
                letter: "Y",
                title: "YouTube Ads",
                subtitle: "Video campaigns",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class PlatformCard extends StatelessWidget {
  final String letter;
  final String title;
  final String subtitle;

  const PlatformCard({
    super.key,
    required this.letter,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 220,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          /// ICON BADGE
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Text(
                letter,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          /// TITLE
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 8),

          /// SUBTITLE
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14.5,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}


//CtaBanner Section
class CtaBannerSection extends StatelessWidget {
  const CtaBannerSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFC),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 40,
              vertical: 32,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1), // Indigo / Purple
              borderRadius: BorderRadius.circular(36),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// TITLE
                const Text(
                  "Ready to optimize your ads?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 16),

                /// SUBTITLE
                const SizedBox(
                  width: 700,
                  child: Text(
                    "Join thousands of marketers who use SpendingBee to test, fix, and scale their campaigns.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.6,
                      color: Colors.white70,
                    ),
                  ),
                ),

                const SizedBox(height: 48),

                /// BUTTONS
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// PRIMARY BUTTON
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Start free trial
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF0F172A),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 22,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Start Free Trial",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    /// SECONDARY BUTTON
                    OutlinedButton(
                      onPressed: () {
                        // TODO: View pricing
                      },
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Colors.white.withOpacity(0.4),
                        ),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 22,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        "View Pricing",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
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
class _SocialIcon extends StatelessWidget {
  final IconData icon;

  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 18),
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
