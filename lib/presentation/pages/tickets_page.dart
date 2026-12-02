import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/models/ticket_model.dart';
import '../../data/models/ticket_provider.dart';
import 'package:ticketscan_new/l10n/app_l10n.dart';
import '../../core/services/camera_service.dart';
import '../../core/services/subscription_service.dart';
import 'scan_page.dart';
import 'ticket_list_page.dart';
import 'premium_page.dart';
import 'alerts_page.dart';
import 'profile_page.dart';

class TicketsPage extends StatefulWidget {
  final void Function(int)? onNavigateTab;

  const TicketsPage({super.key, this.onNavigateTab});

  @override
  State<TicketsPage> createState() => _TicketsPageState();
}

class _TicketsPageState extends State<TicketsPage> {
  static const _primary = Color(0xFF147DFF);
  static const _navy = Color(0xFF102A56);
  static const _muted = Color(0xFF5A7194);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<TicketProvider>(context, listen: false).loadTickets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final sub = Provider.of<SubscriptionService>(context);
    final provider = Provider.of<TicketProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = Theme.of(context).scaffoldBackgroundColor;
    final primaryText = isDark ? const Color(0xFFECF0F1) : _navy;

    final canScan = sub.canScan(provider.tickets);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1A1A2E) : surface,
      drawer: Drawer(
        backgroundColor: surface,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(24, 8, 24, 24),
                child: Text(
                  AppL10n.of(context, 'app_name'),
                  style: TextStyle(
                    color: primaryText,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home_outlined, color: _primary),
                title: Text(AppL10n.of(context, 'home')),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(
                  Icons.confirmation_number_outlined,
                  color: _primary,
                ),
                title: Text(AppL10n.of(context, 'my_tickets')),
                onTap: () => _openDrawerPage(const TicketListPage()),
              ),
              ListTile(
                leading: const Icon(Icons.notifications_none, color: _primary),
                title: Text(AppL10n.of(context, 'alerts')),
                onTap: () => _openDrawerPage(const AlertsPage()),
              ),
              ListTile(
                leading: const Icon(Icons.person_outline, color: _primary),
                title: Text(AppL10n.of(context, 'account')),
                onTap: () => _openDrawerPage(
                  ProfilePage(onNavigateTab: widget.onNavigateTab),
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: surface,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: Icon(Icons.menu, color: primaryText),
            tooltip: AppL10n.of(context, 'menu'),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF16213E)
                    : const Color(0xFFE7F1FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.receipt_long_outlined,
                color: _primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  color: primaryText,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
                children: [
                  TextSpan(text: 'Ticket'),
                  TextSpan(
                    text: 'Scan',
                    style: TextStyle(color: _primary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          if (!sub.isPremium && !canScan)
            Container(
              margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.orange.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.warning_amber_rounded,
                    color: Colors.orange,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      AppL10n.of(context, 'limit_reached_msg'),
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: Colors.orange,
                    size: 20,
                  ),
                ],
              ),
            ),
          Expanded(
            child: RefreshIndicator(
              color: Theme.of(context).primaryColor,
              backgroundColor: Colors.grey.shade800,
              onRefresh: () => provider.loadTickets(),
              child: _buildContent(provider),
            ),
          ),
        ],
      ),
    );
  }

  void _openDrawerPage(Widget page) {
    Navigator.pop(context);
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  Widget _buildContent(TicketProvider provider) {
    if (provider.isLoading && provider.tickets.isEmpty)
      return const Center(child: CircularProgressIndicator(color: _primary));

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _buildWelcomeHeader(),
        _buildScanActions(),
        _buildSecurityCard(),
        _buildStatsSection(provider.tickets),
        if (!context.read<SubscriptionService>().isPremium)
          _buildPremiumCard(),
        if (provider.tickets.isEmpty) _buildEmptyState(),
      ],
    );
  }

  Widget _buildWelcomeHeader() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? const Color(0xFFECF0F1) : _navy;
    final bodyColor = isDark ? const Color(0xFFBDC3C7) : _muted;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppL10n.of(context, 'welcome_title'),
            style: TextStyle(
              color: headingColor,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 6),
          Text(
            AppL10n.of(context, 'welcome_subtitle'),
            style: TextStyle(
              color: bodyColor,
              fontSize: 17,
              height: 1.35,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanActions() {
    Future<void> pickImage() async {
      final imagePath = await CameraService.pickImageFromGallery();
      if (!mounted || imagePath == null) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ScanPage(initialImagePath: imagePath),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const ScanPage())),
              icon: const Icon(Icons.camera_alt_outlined),
              label: Text(
                AppL10n.of(context, 'scan_ticket_action'),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 54,
            child: OutlinedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.image_outlined),
              label: Text(
                AppL10n.of(context, 'choose_image_action'),
              ),
              style: OutlinedButton.styleFrom(
                backgroundColor: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFF16213E)
                    : const Color(0xFFEAF3FF),
                foregroundColor: _primary,
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                textStyle: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityCard() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? const Color(0xFFECF0F1) : _navy;
    final bodyColor = isDark ? const Color(0xFFBDC3C7) : _muted;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16213E) : const Color(0xFFEAF3FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: const BoxDecoration(
              color: Color(0xFFD1E5FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: _primary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppL10n.of(context, 'security_title'),
                  style: TextStyle(
                    color: headingColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  AppL10n.of(context, 'security_description'),
                  style: TextStyle(color: bodyColor, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumCard() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? const Color(0xFFECF0F1) : _navy;
    final bodyColor = isDark ? const Color(0xFFBDC3C7) : _muted;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2A2350) : const Color(0xFFF0ECFF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const PremiumPage())),
        child: Row(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: const BoxDecoration(
                color: Color(0xFFE0D5FF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.workspace_premium,
                color: Color(0xFF6A35F2),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppL10n.of(context, 'upgrade_premium'),
                    style: TextStyle(
                      color: headingColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    AppL10n.of(context, 'premium_description'),
                    style: TextStyle(color: bodyColor, height: 1.3),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF6A35F2)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Center(
      heightFactor: 1.4,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.confirmation_number_outlined,
            size: 48,
            color: const Color(0xFF9DB4D1),
          ),
          const SizedBox(height: 16),
          Text(
            AppL10n.of(context, 'no_tickets'),
            style: TextStyle(
              color: isDark ? const Color(0xFFBDC3C7) : _muted,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsSection(List<TicketModel> tickets) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headingColor = isDark ? const Color(0xFFECF0F1) : _navy;
    final subscription = context.read<SubscriptionService>();
    final remainingTickets = (subscription.freeLimit - tickets.length).clamp(
      0,
      subscription.freeLimit,
    );
    final ticketsValue = subscription.isPremium
        ? AppL10n.of(context, 'unlimited')
        : '$remainingTickets';
    final ticketsSubtitle = subscription.isPremium
        ? AppL10n.of(context, 'premium_access')
        : AppL10n.of(context, 'tickets_remaining');
    final expiringCount = tickets
        .where((ticket) => ticket.isWarrantyExpiringSoon())
        .length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppL10n.of(context, 'my_tickets'),
                style: TextStyle(
                  color: headingColor,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const TicketListPage()),
                ),
                icon: const Icon(Icons.chevron_right, size: 18),
                label: Text(AppL10n.of(context, 'see_all')),
                style: TextButton.styleFrom(
                  foregroundColor: _primary,
                  padding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  AppL10n.of(context, 'tickets_label'),
                  ticketsValue,
                  ticketsSubtitle,
                  Icons.confirmation_number_outlined,
                  _primary,
                  Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF16213E)
                      : const Color(0xFFEAF3FF),
                  false,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatItem(
                  AppL10n.of(context, 'products_under_warranty'),
                  '${tickets.where((ticket) => ticket.products.any((product) => product['hasWarranty'] == true)).length}',
                  AppL10n.of(context, 'under_warranty'),
                  Icons.shield_outlined,
                  const Color(0xFF00B87A),
                  Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF0F3460)
                      : const Color(0xFFE8FBF3),
                  false,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatItem(
                  AppL10n.of(context, 'alerts_upcoming'),
                  '$expiringCount',
                  AppL10n.of(context, 'upcoming'),
                  Icons.notifications_none,
                  const Color(0xFFFFA400),
                  Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF2A2350)
                      : const Color(0xFFFFF7DF),
                  false,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildStatItem(
                  AppL10n.of(context, 'premium_plan'),
                  subscription.isPremium
                      ? AppL10n.of(context, 'premium_active')
                      : AppL10n.of(context, 'upgrade_short'),
                  subscription.isPremium
                      ? AppL10n.of(context, 'full_access')
                      : AppL10n.of(context, 'premium_features'),
                  Icons.workspace_premium_outlined,
                  const Color(0xFF6A35F2),
                  Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF2A2350)
                      : const Color(0xFFF0ECFF),
                  true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(
    String title,
    String value,
    String subtitle,
    IconData icon,
    Color color,
    Color background,
    bool accentValue,
  ) {
    return Container(
      constraints: const BoxConstraints(minHeight: 142),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 9),
          SizedBox(
            height: 26,
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                maxLines: 1,
                softWrap: false,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  color: accentValue ? color : _navy,
                  fontSize: accentValue ? 16 : 22,
                ),
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFFBDC3C7)
                  : _muted,
              fontSize: 11,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
