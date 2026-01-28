import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:spendingbee_web_user/onboarding/features_page.dart';
import 'package:spendingbee_web_user/onboarding/login_page.dart';
import 'package:spendingbee_web_user/onboarding/pricing_page.dart';
import 'package:spendingbee_web_user/onboarding/resources_page.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
  top: 0,
  left: 0,
  right: 0,
  height: 500,  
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
                          children: const [
                            Expanded(child: AboutHeaderSection())
                          ],
                        ),
                      ),

                      OurStorySection(),

                      ValuesSection(),

                      JourneyTimelineSection(),

                      TeamSection(),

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


//AboutHeader Section
class AboutHeaderSection extends StatelessWidget {
  const AboutHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: 10000, // ✅ FULL WIDTH
      constraints: BoxConstraints(
        minHeight: screenHeight * 0.1, //   ADJUST HEIGHT HERE
      ),
      padding: const EdgeInsets.symmetric(vertical: 36.3), // tighter padding
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "We're on a mission to end wasted ad spend",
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
              "SpendingBee helps marketers test, optimize, and scale their campaigns with confidence.",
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
             label: const Text(
              "Join Our Journey",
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


//OurStory Section
class OurStorySection extends StatelessWidget {
  const OurStorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // PILL TAG
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3FF),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    "Our Story",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF5B61F6),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // TITLE
                Text(
                  "Born from frustration, built for results",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: width > 900 ? 44 : 34,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF0F172A),
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 22),

                // PARAGRAPH 1
                Text(
                  "We've been in your shoes. As former ad buyers and marketing leaders, we've\n experienced the pain of launching campaigns that fail, burning through budgets on\n experiments that don't work, and struggling to scale winners without breaking them.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    height: 1.8,
                    color: const Color(0xFF475569),
                  ),
                ),

                const SizedBox(height: 5),

                // BOLD QUESTION
                RichText(
                  textAlign: TextAlign.center,
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 19,
                      height: 1.8,
                      color: Color(0xFF475569),
                    ),
                    children: [
                      TextSpan(
                        text:
                            "SpendingBee was born from a simple question: ",
                      ),
                      TextSpan(
                        text:
                            "What if you could test your campaigns\n before spending a single dollar?",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 5),

                // PARAGRAPH 2
                Text(
                  "Today, we're a team of marketers, engineers, and data scientists united by a single\n mission — to help every business get better results from their advertising.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    height: 1.8,
                    color: const Color(0xFF475569),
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


//Values Section 
class ValuesSection extends StatelessWidget {
  const ValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 120),
      child: Column(
        children: [
          // TITLE
          const Text(
            "What we believe in",
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 16),

          // SUBTITLE
          const SizedBox(
            width: 720,
            child: Text(
              "Our values guide everything we do, from the features we build to how we support our customers.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                height: 1.6,
                color: Color(0xFF475569),
              ),
            ),
          ),

          const SizedBox(height: 64),

          // CARDS
          Wrap(
            spacing: 24,
            runSpacing: 24,
            alignment: WrapAlignment.center,
            children: const [
              _ValueCard(
                icon: Icons.track_changes,
                title: "Performance First",
                description:
                    "Every feature we build is designed to help you get better results from your ad spend.",
              ),
              _ValueCard(
                icon: Icons.favorite_border,
                title: "Customer Obsessed",
                description:
                    "We're in this together. Your success is our success, and we're here to help you win.",
              ),
              _ValueCard(
                icon: Icons.flash_on,
                title: "Move Fast",
                description:
                    "The ad landscape changes daily. We ship updates weekly to keep you ahead of the curve.",
              ),
              _ValueCard(
                icon: Icons.group_outlined,
                title: "Transparency",
                description:
                    "No black boxes. We show you exactly how our AI works and why it makes recommendations.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ValueCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String description;

  const _ValueCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  State<_ValueCard> createState() => _ValueCardState();
}

class _ValueCardState extends State<_ValueCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 240,
        height: 260, // ✅ SAME HEIGHT
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        decoration: BoxDecoration(
          // ✅ GRAY BACKGROUND
          color: isHovered
              ? const Color(0xFFF1F5F9) // hover gray
              : const Color.fromARGB(255, 240, 240, 240), // normal gray
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isHovered ? 0.10 : 0.05),
              blurRadius: isHovered ? 32 : 18,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Column(
          children: [
            // ICON
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: const Color(0xFFEFF2FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                widget.icon,
                size: 28,
                color: const Color(0xFF6366F1),
              ),
            ),

            const SizedBox(height: 8),

            // TITLE
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),

            const SizedBox(height: 6),

            // DESCRIPTION
            Expanded(
              child: Text(
                widget.description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.6,
                  color: Color(0xFF475569),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//JourneyTimeline Section
class JourneyTimelineSection extends StatelessWidget {
  const JourneyTimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF8FAFC),
      padding: const EdgeInsets.symmetric(vertical: 80), //reduced section gap
      child: Column(
        children: [
          // TITLE
          const Text(
            "Our journey so far",
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 14), 

          SizedBox(
            width: 1000,
            child: Column(
              children: const [
                _TimelineItem(
                  year: "2021",
                  title: "Founded",
                  description:
                      "Started in a small office in San Francisco with a mission to democratize ad optimization.",
                  isLeft: true,
                ),
                _TimelineItem(
                  year: "2022",
                  title: "First 100 Customers",
                  description:
                      "Launched our MVP and quickly gained traction with e-commerce brands.",
                  isLeft: false,
                ),
                _TimelineItem(
                  year: "2023",
                  title: "Series A",
                  description:
                      "Raised \$12M to expand our AI capabilities and grow the team.",
                  isLeft: true,
                ),
                _TimelineItem(
                  year: "2024",
                  title: "10,000+ Customers",
                  description:
                      "Helping businesses worldwide save millions in wasted ad spend.",
                  isLeft: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String year;
  final String title;
  final String description;
  final bool isLeft;

  const _TimelineItem({
    required this.year,
    required this.title,
    required this.description,
    required this.isLeft,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // ⬇⬇ REDUCED VERTICAL GAP BETWEEN ITEMS
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT CONTENT
          Expanded(
            child: isLeft
                ? _Content(year, title, description, isLeft)
                : const SizedBox(),
          ),

          // CENTER DOT  
         Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Container(
    width: 16,
    height: 16,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: const Color(0xFF6366F1).withOpacity(0.35),
          blurRadius: 10,
        ),
      ],
      border: Border.all(
        color: const Color(0xFF6366F1),
        width: 2,
      ),
    ),
    child: Center(
      child: Container(
        width: 6,
        height: 6,
        decoration: const BoxDecoration(
          color: Color(0xFF6366F1),
          shape: BoxShape.circle,
        ),
      ),
    ),
  ),
),


          // RIGHT CONTENT
          Expanded(
            child: !isLeft
                ? _Content(year, title, description, isLeft)
                : const SizedBox(),
          ),
        ],
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final String year;
  final String title;
  final String description;
  final bool isLeft;

  const _Content(this.year, this.title, this.description, this.isLeft);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: isLeft ? 0 : 24,  //   reduced side spacing
        right: isLeft ? 24 : 0,
      ),
      child: Column(
        crossAxisAlignment:
            isLeft ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          // YEAR PILL
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              year,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // TITLE
          Text(
            title,
            textAlign: isLeft ? TextAlign.right : TextAlign.left,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 8),

          // DESCRIPTION
          Text(
            description,
            textAlign: isLeft ? TextAlign.right : TextAlign.left,
            style: const TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
} 


//Team Section
class TeamSection extends StatelessWidget {
  const TeamSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 80),
      child: Column(
        children: [
          const Text(
            "Meet the team",
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 14),

          const SizedBox(
            width: 760,
            child: Text(
              "We're a passionate group of marketers, engineers, and data scientists on a mission to\n transform advertising.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Color(0xFF475569),
              ),
            ),
          ),

          const SizedBox(height: 60),

          Wrap(
            spacing: 32,
            runSpacing: 48,
            alignment: WrapAlignment.center,
            children: const [
              _TeamCard(
                image: 'assets/images/team_1.jpg',
                name: 'Alex Chen',
                role: 'CEO & Co-Founder',
                description:
                    'Former Google Ads PM with 10+ years in performance marketing. Built and sold two ad-tech startups.',
                showSocials: true,
              ),
              _TeamCard(
                image: 'assets/images/team_2.jpg',
                name: 'Sarah Martinez',
                role: 'CTO & Co-Founder',
                description:
                    'Ex-Meta engineer who led the ML team for ad delivery optimization. PhD in Machine Learning from Stanford.',
                showSocials: true,
              ),
              _TeamCard(
                image: 'assets/images/team_3.jpg',
                name: 'Michael Park',
                role: 'Head of Product',
                description:
                    'Previously at HubSpot leading their marketing automation suite. Passionate about user-centric design.',
                showSocials: true,
              ),
              _TeamCard(
                image: 'assets/images/team_4.jpg',
                name: 'Emily Thompson',
                role: 'Head of Marketing',
                description:
                    'Scaled multiple D2C brands from \$0 to \$10M+ in ad spend. Expert in cross-platform campaign strategy.',
                showSocials: true,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TeamCard extends StatefulWidget {
  final String image;
  final String name;
  final String role;
  final String description;
  final bool showSocials;

  const _TeamCard({
    required this.image,
    required this.name,
    required this.role,
    required this.description,
    this.showSocials = false,
  });

  @override
  State<_TeamCard> createState() => _TeamCardState();
}

class _TeamCardState extends State<_TeamCard> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MouseRegion(
            onEnter: (_) => setState(() => isHovered = true),
            onExit: (_) => setState(() => isHovered = false),
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedScale(
                    scale: isHovered ? 1.06 : 1.0, // ✅ ZOOM EFFECT
                    duration: const Duration(milliseconds: 200),
                    child: Image.asset(
                      widget.image,
                      width: 260,
                      height: 260,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                if (widget.showSocials)
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: isHovered ? 1 : 0,
                    child: Container(
                      width: 260,
                      height: 260,
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            _SocialIcon(Icons.business),
                            SizedBox(width: 16),
                            _SocialIcon(Icons.alternate_email),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Text(
            widget.name,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            widget.role,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF6366F1),
            ),
          ),

          const SizedBox(height: 8), // ✅ REDUCED GAP

          Text(
            widget.description,
            style: const TextStyle(
              fontSize: 15,
              height: 1.6,
              color: Color(0xFF475569),
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;

  const _SocialIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 22,
        color: Color(0xFF0F172A),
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
                  "Join us on our mission",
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
                    "We're always looking for talented people who share our passion for helping businesses\n grow.",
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
                        "Get Started Free",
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
                        "View Open Roles",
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
