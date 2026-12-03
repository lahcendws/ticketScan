import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:ticketscan_new/l10n/app_localizations.dart';
import '../../core/services/subscription_service.dart';
import '../../data/models/ticket_provider.dart';
import '../widgets/ticket_card.dart';
import 'scan_page.dart';
import 'ticket_detail_page.dart';

class TicketListPage extends StatefulWidget {
  const TicketListPage({super.key});

  @override
  State<TicketListPage> createState() => _TicketListPageState();
}

class _TicketListPageState extends State<TicketListPage> {
  static const _primary = Color(0xFF147DFF);
  static const _navy = Color(0xFF102A56);
  static const _muted = Color(0xFF5A7194);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TicketProvider>().loadTickets();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TicketProvider>();
    final subscription = context.watch<SubscriptionService>();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark
        ? const Color(0xFF1A1A2E)
        : const Color(0xFFF8FBFF);
    final appBarBackgroundColor = isDark
        ? const Color(0xFF16213E)
        : Colors.white;
    final appBarForegroundColor = isDark ? const Color(0xFFECF0F1) : _navy;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: appBarBackgroundColor,
        foregroundColor: appBarForegroundColor,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.myTickets,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: appBarForegroundColor,
          ),
        ),
      ),
      body: RefreshIndicator(
        color: _primary,
        onRefresh: provider.loadTickets,
        child: _buildBody(provider, subscription),
      ),
    );
  }

  Widget _buildBody(TicketProvider provider, SubscriptionService subscription) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final quotaCardColor = isDark
        ? const Color(0xFF16213E)
        : const Color(0xFFE7F1FF);
    final headingColor = isDark ? const Color(0xFFECF0F1) : _navy;
    final bodyColor = isDark ? const Color(0xFFBDC3C7) : _muted;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: quotaCardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                AppLocalizations.of(context)!.registeredTickets,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: bodyColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                provider.tickets.length.toString(),
                style: TextStyle(
                  color: headingColor,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subscription.isPremium
                    ? AppLocalizations.of(context)!.premiumTicketAccess
                    : AppLocalizations.of(context)!.freeOfferLimit,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: bodyColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const ScanPage())),
            icon: const Icon(Icons.camera_alt_outlined),
            label: Text(AppLocalizations.of(context)!.scanTicketAction),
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
        const SizedBox(height: 26),
        Text(
          AppLocalizations.of(context)!.myTickets,
          style: TextStyle(
            color: headingColor,
            fontSize: 21,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        if (provider.isLoading && provider.tickets.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 48),
            child: Center(child: CircularProgressIndicator(color: _primary)),
          )
        else if (provider.tickets.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 48),
            child: Column(
              children: [
                const Icon(
                  Icons.confirmation_number_outlined,
                  size: 52,
                  color: Color(0xFF9DB4D1),
                ),
                const SizedBox(height: 16),
                Text(
                  AppLocalizations.of(context)!.noTickets,
                  style: const TextStyle(color: _muted, fontSize: 16),
                ),
              ],
            ),
          )
        else ...[
          for (final ticket in provider.tickets) ...[
            TicketCard(
              ticket: ticket,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TicketDetailPage(ticket: ticket),
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}
