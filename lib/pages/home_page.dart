import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/theme.dart';
import '../components/section_header.dart';
import '../components/profile_line.dart';
import '../components/project_card.dart';
import '../components/blinking_cursor.dart';
import '../components/status_indicator.dart';

/// Main portfolio home page with terminal-style design
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.terminalBg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth <= 600;
          final horizontalPadding = isMobile ? 20.0 : 40.0;
          final maxWidth = 900.0;

          return SelectionArea(
            child: Scrollbar(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: maxWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(context, isMobile),
                        const SizedBox(height: 40),
                        _buildProfileSection(isMobile),
                        const SizedBox(height: 30),
                        _buildConnectSection(context, isMobile),
                        const SectionHeader(title: 'PROFESSIONAL WORK'),
                        _buildProfessionalWork(),
                        const SectionHeader(title: 'FREELANCE WORK'),
                        _buildFreelanceWork(),
                        const SectionHeader(title: 'TECH STACK'),
                        _buildTechStack(),
                        const SectionHeader(title: 'WORKING STYLE'),
                        _buildWorkingStyle(),
                        const SectionHeader(title: 'STATUS'),
                        const StatusIndicator(
                          text: 'Available for Senior Mobile & Freelance Roles',
                        ),
                        const SizedBox(height: 50),
                        _buildLabLink(context),
                        const SizedBox(height: 50),
                        _buildFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SUJAL  ABHANI',
          style: TextStyle(
            fontSize: isMobile ? 24 : 32,
            fontWeight: FontWeight.w600,
            letterSpacing: 4,
            color: AppColors.primaryText,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Flutter Architect',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: AppColors.accentTeal,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Remote • Freelance • Full-time',
          style: TextStyle(fontSize: 14, color: AppColors.secondaryText),
        ),
      ],
    );
  }

  Widget _buildProfileSection(bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        ProfileLine(
          label: 'ROLE',
          value: 'Senior Flutter Developer | Mobile Architect',
        ),
        ProfileLine(label: 'SPECIALTY', value: 'Production-grade mobile apps'),
        ProfileLine(
          label: 'DOMAINS',
          value: 'E-commerce • Workforce • Healthcare • Digital Health',
          isHighlighted: true,
        ),
        ProfileLine(label: 'MODE', value: 'Remote / Contract / Full-time'),
      ],
    );
  }

  Widget _buildConnectSection(BuildContext context, bool isMobile) {
    return Container(
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.terminalBorder),
        borderRadius: BorderRadius.circular(4),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildContactItem(
                  icon: '[@]',
                  label: 'EMAIL',
                  value: 'abhanisujal@gmail.com',
                  onTap: () => _launchEmail('abhanisujal@gmail.com'),
                ),
                const SizedBox(height: 16),
                _buildContactItem(
                  icon: '[#]',
                  label: 'PHONE',
                  value: '+91 9974332212',
                  onTap: () => _launchPhone('+919974332212'),
                ),
              ],
            )
          : Row(
              children: [
                _buildContactItem(
                  icon: '[@]',
                  label: 'EMAIL',
                  value: 'abhanisujal@gmail.com',
                  onTap: () => _launchEmail('abhanisujal@gmail.com'),
                ),
                const SizedBox(width: 20),
                const Text('|', style: TextStyle(color: AppColors.dimText)),
                const SizedBox(width: 20),
                _buildContactItem(
                  icon: '[#]',
                  label: 'PHONE',
                  value: '+91 9974332212',
                  onTap: () => _launchPhone('+919974332212'),
                ),
              ],
            ),
    );
  }

  Widget _buildContactItem({
    required String icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          icon,
          style: const TextStyle(
            color: AppColors.accentGold,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: AppColors.secondaryText, fontSize: 14),
        ),
        const SizedBox(width: 8),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onTap,
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.accentBlue,
                fontSize: 14,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.accentBlue,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _launchEmail(String email) async {
    final uri = Uri.parse('mailto:$email');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Future<void> _launchPhone(String phone) async {
    final uri = Uri.parse('tel:$phone');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  Widget _buildProfessionalWork() {
    return Column(
      children: const [
        ProjectCard(
          title: 'TicketBy',
          location: 'Middle East',
          description: 'Event discovery & ticketing marketplace',
          features: [
            'Live event browsing by city & category',
            'Ticket purchase and user account flows',
            'Organizer listings and backend integrations',
          ],
          url: 'https://app.ticketby.com.sa/en',
        ),
        ProjectCard(
          title: 'Tubo.ph',
          description: 'Mobile workforce attendance & leave platform',
          features: [
            'Geo-tagged clock-in / clock-out',
            'Attendance, overtime, and leave workflows',
            'Employer dashboards and approvals',
          ],
          url: 'http://tubo.ph/',
        ),
        ProjectCard(
          title: 'Synapp',
          description: 'Secure clinical communication platform (GDPR)',
          features: [
            'Encrypted real-time messaging',
            'Care-team coordination workflows',
            'Privacy-first mobile architecture',
          ],
          url: 'https://www.synapp.eu/',
        ),
      ],
    );
  }

  Widget _buildFreelanceWork() {
    return Column(
      children: const [
        ProjectCard(
          title: 'ThyForLife',
          description: 'Thyroid health tracking & support community',
          features: [
            'Symptom, medication, and lab tracking',
            'Reminders and long-term health insights',
            'Community engagement and education',
          ],
          url: 'https://www.thyforlife.com/',
        ),
      ],
    );
  }

  Widget _buildTechStack() {
    const techLines = [
      'Flutter • Dart • Mobile Architecture',
      'REST APIs • Secure Data Handling',
      'Performance Optimization • CI/CD',
      'App Store & Play Store Deployment',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: techLines
          .map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                line,
                style: const TextStyle(
                  color: AppColors.primaryText,
                  fontSize: 14,
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildWorkingStyle() {
    const points = [
      'Ownership from feature design to release',
      'Strong focus on maintainability and scalability',
      'Comfortable in regulated and high-reliability domains',
      'Experience in both company and freelance environments',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: points
          .map(
            (point) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '—',
                    style: TextStyle(color: AppColors.dimText, fontSize: 14),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      point,
                      style: const TextStyle(
                        color: AppColors.primaryText,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildLabLink(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => context.go('/lab'),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.terminalBorder),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Row(
            children: const [
              Text(
                '◈',
                style: TextStyle(color: AppColors.accentPurple, fontSize: 20),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EFFECTS LAB',
                      style: TextStyle(
                        color: AppColors.accentGold,
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Explore cool visual effects built with Flutter Web',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '→',
                style: TextStyle(color: AppColors.accentBlue, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Text(
          'sujal@portfolio:~\$ ',
          style: TextStyle(color: AppColors.accentGreen, fontSize: 14),
        ),
        BlinkingCursor(),
      ],
    );
  }
}
