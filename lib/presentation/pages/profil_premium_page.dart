import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';
import '../../core/services/subscription_service.dart';
import '../../core/services/supabase_service.dart';
import 'package:ticketscan_new/l10n/app_localizations.dart';
import 'premium_page.dart';

class ProfilPremiumPage extends StatelessWidget {
  const ProfilPremiumPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sub = Provider.of<SubscriptionService>(context);
    final user = SupabaseService.currentUser;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color heading = isDark
        ? const Color(0xFFECF0F1)
        : const Color(0xFF102A56);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        foregroundColor: heading,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.premiumTitle,
          style: TextStyle(fontWeight: FontWeight.w800, color: heading),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroCard(context, sub, user?.email ?? 'Utilisateur'),
            const SizedBox(height: 32),
            Text(
              AppLocalizations.of(context)!.premiumFeaturesListTitle,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            _buildFeaturesGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard(
    BuildContext context,
    SubscriptionService sub,
    String email,
  ) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF6A35F2),
            const Color(0xFF147DFF).withValues(alpha: 0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const CircleAvatar(
              radius: 34,
              backgroundColor: Colors.white24,
              child: Icon(Icons.person, color: Colors.white, size: 36),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            email,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              sub.isPremium
                  ? AppLocalizations.of(context)!.premiumBadge
                  : AppLocalizations.of(context)!.free,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            sub.isPremium
                ? AppLocalizations.of(context)!.premiumActiveStatus
                : AppLocalizations.of(context)!.premiumBannerMsg,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13,
            ),
          ),
          if (sub.isPremium) ...[
            const SizedBox(height: 12),
            _buildSubscriptionInfo(context, sub),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                if (sub.isPremium) {
                  final url = Platform.isIOS
                      ? 'https://apps.apple.com/account/subscriptions'
                      : 'https://play.google.com/store/account/subscriptions?sku=premium_monthly&package=com.devevolu.ticketscan';
                  if (await canLaunchUrl(Uri.parse(url))) {
                    await launchUrl(Uri.parse(url));
                  } else {
                    // Ignore launch error; could optionally show a toast but we lack context for snack bar
                  }
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PremiumPage(),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? Colors.white : Colors.white,
                foregroundColor: const Color(0xFF6A35F2),
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(29),
                ),
              ),
              child: Text(
                sub.isPremium
                    ? AppLocalizations.of(context)!.manageSubscription
                    : AppLocalizations.of(context)!.premiumBannerMsg,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubscriptionInfo(BuildContext context, SubscriptionService sub) {
    final String? type = sub.subscriptionType;
    // Convert product_id to a readable short label using localization
    String typeLabel = '';
    if (type == 'premium_monthly') {
      typeLabel = AppLocalizations.of(context)!.monthly;
    } else if (type == 'premium_yearly') {
      typeLabel = AppLocalizations.of(context)!.yearly;
    } else if (type != null) {
      // fallback: replace underscores with spaces and capitalize
      typeLabel = type.replaceAll('_', ' ').toLowerCase();
    }
    final int? days = sub.daysRemaining;
    final String daysLabel = days == null
        ? ''
        : sub.isSubscriptionExpired
        ? AppLocalizations.of(context)!.expired
        : '$days ${AppLocalizations.of(context)!.premiumDaysRemaining}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (typeLabel.isNotEmpty)
          Text(
            typeLabel,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (daysLabel.isNotEmpty)
          Text(
            daysLabel,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.8),
              fontSize: 13,
            ),
          ),
      ],
    );
  }

  Widget _buildFeaturesGrid(BuildContext context) {
    final features = [
      {
        'icon': Icons.confirmation_num,
        'color': const Color(0xFF6A35F2),
        'label': AppLocalizations.of(context)!.featUnlimitedTickets,
      },
      {
        'icon': Icons.picture_as_pdf,
        'color': const Color(0xFFE5484D),
        'label': AppLocalizations.of(context)!.featExport,
      },
      {
        'icon': Icons.notifications_active,
        'color': const Color(0xFFF5A524),
        'label': AppLocalizations.of(context)!.featReminders,
      },
      {
        'icon': Icons.verified_user,
        'color': const Color(0xFF30A46C),
        'label': AppLocalizations.of(context)!.featWarranty,
      },
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.35,
      children: features.map((f) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(f['icon'] as IconData, color: f['color'] as Color, size: 28),
              const SizedBox(height: 10),
              Flexible(
                child: Text(
                  f['label'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
