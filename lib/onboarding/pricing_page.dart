import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/about_page.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
  top: 0,
  left: 0,
  right: 0,
  height: 600,  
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
                            Expanded(child: PricingHeaderSection())
                          ],
                        ),
                      ),

                      const SizedBox(height: 100),

                      PricingSection(),

                      FeatureComparisonSection(),

                      FaqSection(),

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


//PricingHeaderSection
class PricingHeaderSection extends StatelessWidget {
  const PricingHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 110,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Simple, transparent pricing',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 54,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Choose a plan that fits your needs. Start with a 7-day free trial.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFFB6BDD7),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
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
  bool isYearly = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 8),
      child: Column(
        children: [
          /// TOGGLE
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Monthly"),
              const SizedBox(width: 12),
              Switch(
                value: isYearly,
                activeColor: const Color(0xFF6366F1),
                onChanged: (v) => setState(() => isYearly = v),
              ),
              const SizedBox(width: 12),
              const Text("Yearly"),
              if (isYearly) ...[
                const SizedBox(width: 12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD1FAE5),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    "Save 17%",
                    style: TextStyle(
                      color: Color(0xFF065F46),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ]
            ],
          ),

          const SizedBox(height: 60),

          /// CARDS
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 28,
            runSpacing: 28,
            children: [
              PricingCard(
                label: "Best for Solo",
                title: "Starter",
                price: isYearly ? 290 : 29,
                period: isYearly ? "year" : "month",
                subtitle: "10 simulations/mo",
                features: const [
                  "1 Workspace",
                  "2 Platforms",
                  "1 Team member",
                  "Email support",
                  "1 Single simulation credit",
                ],
                highlighted: false,
              ),
              PricingCard(
                label: "Most Popular",
                title: "Growth",
                price: isYearly ? 790 : 79,
                period: isYearly ? "year" : "month",
                subtitle: "50 simulations/mo",
                features: const [
                  "5 Workspaces",
                  "All Platforms",
                  "5 Team members",
                  "Priority support",
                  "Competitor intelligence",
                  "5 Single simulation credits",
                ],
                highlighted: true,
              ),
              PricingCard(
                label: "For Agencies",
                title: "Pro",
                price: isYearly ? 1990 : 199,
                period: isYearly ? "year" : "month",
                subtitle: "Unlimited simulations",
                features: const [
                  "Unlimited Workspaces",
                  "All Platforms",
                  "Unlimited Team members",
                  "Dedicated support",
                  "White-label reports",
                  "API access",
                  "10 Single simulation credits",
                ],
                highlighted: false,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class PricingCard extends StatelessWidget {
  final String label;
  final String title;
  final int price;
  final String period;
  final String subtitle;
  final List<String> features;
  final bool highlighted;

  const PricingCard({
    super.key,
    required this.label,
    required this.title,
    required this.price,
    required this.period,
    required this.subtitle,
    required this.features,
    required this.highlighted,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 510, // 🔥 SAME HEIGHT FOR ALL CARDS
      child: Container(
        padding: const EdgeInsets.all(26),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: highlighted
              ? Border.all(color: const Color(0xFF6366F1), width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 40,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// LABEL
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF6366F1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),

            const SizedBox(height: 12),

            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "\$$price",
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: " /$period",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 22),

            /// FEATURES
            ...features.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 18,
                      color: Color(0xFF22C55E),
                    ),
                    const SizedBox(width: 10),
                    Expanded(child: Text(e)),
                  ],
                ),
              ),
            ),

            const Spacer(), // 🔥 PUSH BUTTON TO BOTTOM

            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: highlighted
                      ? const Color(0xFF6366F1)
                      : Colors.white,
                  foregroundColor:
                      highlighted ? Colors.white : Colors.black,
                  elevation: 0,
                  side: highlighted
                      ? null
                      : const BorderSide(color: Color(0xFFE5E7EB)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {},
                child: const Text("Start 7-day free trial"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//FeatureComparison Section

class FeatureComparisonSection extends StatelessWidget {
  const FeatureComparisonSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          const Text(
            "Compare all features",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 40),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: 900,
              child: Column(
                children: [
                  _headerRow(),
                  const Divider(height: 1, color: Color(0xFFE5E7EB),),
                  _row("Workspaces", "1", "5", "Unlimited"),
                  _row("Simulations/month", "10", "50", "Unlimited"),
                  _row("Team members", "1", "5", "Unlimited"),
                  _row("Platforms", "2", "All", "All"),
                  _row("Live campaign diagnosis", "-", "✓", "✓"),
                  _row("Waste detection", "-", "✓", "✓"),
                  _row("Competitor intelligence", "-", "✓", "✓"),
                  _row("White-label reports", "-", "-", "✓"),
                  _row("API access", "-", "-", "✓"),
                  _row("Dedicated support", "-", "-", "✓"),
                  _row("Priority support", "-", "✓", "✓"),
                  _row("Email support", "✓", "✓", "✓"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// HEADER
  Widget _headerRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: const [
          _HeaderCell("Feature", flex: 3),
          _HeaderCell("Starter"),
          _HeaderCell("Growth"),
          _HeaderCell("Pro"),
        ],
      ),
    );
  }

  /// ROW
  Widget _row(String feature, String starter, String growth, String pro) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFF1F5F9)),
        ),
      ),
      child: Row(
        children: [
          _FeatureCell(feature, flex: 3),
          _ValueCell(starter),
          _ValueCell(growth, highlighted: true),
          _ValueCell(pro),
        ],
      ),
    );
  }
}
class _HeaderCell extends StatelessWidget {
  final String text;
  final int flex;
  final bool highlighted;

  const _HeaderCell(
    this.text, {
    this.flex = 2,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        color: highlighted ? const Color(0xFFF8FAFF) : null,
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: highlighted ? const Color(0xFF6366F1) : Colors.black,
          ),
        ),
      ),
    );
  }
}

class _FeatureCell extends StatelessWidget {
  final String text;
  final int flex;

  const _FeatureCell(this.text, {this.flex = 2});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF334155),
          ),
        ),
      ),
    );
  }
}

class _ValueCell extends StatelessWidget {
  final String value;
  final bool highlighted;

  const _ValueCell(this.value, {this.highlighted = false});

  @override
  Widget build(BuildContext context) {
    final isCheck = value == "✓";

    return Expanded(
      flex: 2,
      child: Container(
        height: 56,
        alignment: Alignment.center,
        color: highlighted ? const Color(0xFFF8FAFF) : null,
        child: isCheck
            ? const Icon(Icons.check,
                color: Color(0xFF22C55E), size: 20)
            : value == "-"
                ? const Text(
                    "—",
                    style: TextStyle(color: Color(0xFFCBD5E1)),
                  )
                : Text(
                    value,
                    style: const TextStyle(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
      ),
    );
  }
}


//Faq Section 
class FaqSection extends StatefulWidget {
  const FaqSection({super.key});

  @override
  State<FaqSection> createState() => _FaqSectionState();
}

class _FaqSectionState extends State<FaqSection> {
  int? openIndex;

  final List<Map<String, String>> faqs = [
    {
      "q": "Can I cancel my subscription anytime?",
      "a": "Yes, you can cancel your subscription at any time. Your access will continue until the end of your current billing period."
    },
    {
      "q": "What happens when I use all my simulations?",
      "a": "If you run out of simulations, you can either wait for your monthly reset or upgrade to a higher plan for more simulations."
    },
    {
      "q": "Do unused simulations roll over?",
      "a": "No, unused simulations don't roll over to the next month. However, you can always upgrade your plan if you need more."
    },
    {
      "q": "What platforms do you support?",
      "a": "We support Meta (Facebook & Instagram), Google Ads, TikTok Ads, and YouTube Ads. More platforms are coming soon."
    },
    {
      "q": "Is there a free trial?",
      "a": "Yes! All plans come with a 7-day free trial. No credit card required to start."
    },
    {
      "q": "What payment methods do you accept?",
      "a": "We accept all major credit cards (Visa, Mastercard, American Express) and PayPal."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Column(
        children: [
          /// ICON
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF6366F1), width: 2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.help_outline,
              color: Color(0xFF6366F1),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Frequently asked questions",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 48),

          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              children: List.generate(
                faqs.length,
                (index) => _FaqTile(
                  question: faqs[index]["q"]!,
                  answer: faqs[index]["a"]!,
                  isOpen: openIndex == index,
                  onTap: () {
                    setState(() {
                      openIndex = openIndex == index ? null : index;
                    });
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  final bool isOpen;
  final VoidCallback onTap;

  const _FaqTile({
    required this.question,
    required this.answer,
    required this.isOpen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 18,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: isOpen ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(Icons.keyboard_arrow_down),
                  ),
                ],
              ),
            ),
          ),

          AnimatedCrossFade(
            firstChild: const SizedBox.shrink(),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  answer,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF475569),
                    height: 1.6,
                  ),
                ),
              ),
            ),
            crossFadeState:
                isOpen ? CrossFadeState.showSecond : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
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
