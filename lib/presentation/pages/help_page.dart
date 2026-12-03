import 'package:flutter/material.dart';
import 'package:ticketscan_new/l10n/app_localizations.dart';
import '../../core/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:convert';
import 'package:flutter/services.dart'; // for rootBundle
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';

class FaqItem {
  final String question;
  final String answer;

  FaqItem({required this.question, required this.answer});
}

class HelpPage extends StatefulWidget {
  const HelpPage({super.key});

  @override
  State<HelpPage> createState() => _HelpPageState();
}

class _HelpPageState extends State<HelpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  // Pre-fill with logged-in user's email (hidden field)
  final _emailController = TextEditingController(
    text: SupabaseService.currentUser?.email ?? '',
  );
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  bool _isLoading = false;
  bool _showForm = false; // whether contact form is expanded

  @override
  void initState() {
    super.initState();
    // No longer needed to load FAQ in initState because we use FutureBuilder
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      try {
        // Invoke Supabase Edge Function to send the contact email
        final _ = await Supabase.instance.client.functions.invoke(
          'send-mail',
          body: {
            'name': _nameController.text.trim(),
            'email': _emailController.text.trim(),
            'subject': _subjectController.text.trim(),
            'message': _messageController.text.trim(),
          },
        );
        // If the function returns an error, it will throw.
        if (mounted) {
          setState(() => _isLoading = false);
          _showSuccessDialog();
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Erreur d\'envoi : $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppLocalizations.of(context)!.supportTitle),
        content: Text(AppLocalizations.of(context)!.successMessageSent),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context)!.ok),
          ),
        ],
      ),
    );
  }

  Future<List<FaqItem>> _loadFaqFromAssets() async {
    // Get the locale before the async call to avoid using BuildContext across async gap
    final locale = Localizations.localeOf(context);
    final String raw = await rootBundle.loadString('assets/faq.json');
    final Map<String, dynamic> jsonData = json.decode(raw);
    final String langKey = locale.languageCode == 'fr' ? 'fr' : 'en';
    final List<dynamic> faqList = jsonData[langKey];
    return faqList
        .map(
          (item) => FaqItem(
            question: item['question'] as String,
            answer: item['answer'] as String,
          ),
        )
        .toList();
  }

  Widget _buildFAQList(bool isDark, Color heading, Color muted) {
    return FutureBuilder<List<FaqItem>>(
      future: _loadFaqFromAssets(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Error loading FAQ: ${snapshot.error}'));
        }
        final faqItems = snapshot.data ?? [];
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: faqItems.length,
          itemBuilder: (context, index) {
            final item = faqItems[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              child: ExpansionTile(
                title: Text(
                  item.question,
                  style: TextStyle(fontWeight: FontWeight.w600, color: heading),
                ),
                backgroundColor: Theme.of(
                  context,
                ).cardColor.withValues(alpha: 0.05),
                childrenPadding: EdgeInsets.zero,
                collapsedBackgroundColor: Theme.of(
                  context,
                ).cardColor.withValues(alpha: 0.02),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(item.answer, style: TextStyle(color: muted)),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildContactFormHeader(bool isDark, Color heading, Color muted) {
    return InkWell(
      onTap: () {
        setState(() {
          _showForm = !_showForm;
        });
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Write us button
            PrimaryButton(
              text: AppLocalizations.of(context)!.writeUs,
              onPressed: () {
                setState(() {
                  _showForm = !_showForm;
                });
              },
              isLoading: false,
            ),
            const SizedBox(height: 12),
            // Description text
            Text(
              AppLocalizations.of(context)!.supportDescription,
              style: TextStyle(color: muted),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactFormBody(bool isDark, Color heading, Color muted) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // ---- NAME ----
            CustomTextField(
              controller: _nameController,
              label: AppLocalizations.of(context)!.name,
              hintText: AppLocalizations.of(context)!.nameHint,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.errorFieldRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // ---- EMAIL (HIDDEN) ----
            // We keep the controller but do NOT render a field.
            // Uncomment the block below if you ever need to show it for debugging.
            /*
            CustomTextField(
              controller: _emailController,
              label: AppLocalizations.of(context)!.email,
              hintText: AppLocalizations.of(context)!.email_hint,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.errorFieldRequired;
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(value)) {
                  return AppLocalizations.of(context)!.error_invalid_email;
                }
                return null;
              },
            ),
            */
            const SizedBox(height: 16),
            // ---- SUBJECT ----
            CustomTextField(
              controller: _subjectController,
              label: AppLocalizations.of(context)!.subject,
              hintText: AppLocalizations.of(context)!.subjectHint,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.errorFieldRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            // ---- MESSAGE ----
            CustomTextField(
              controller: _messageController,
              label: AppLocalizations.of(context)!.message,
              hintText: AppLocalizations.of(context)!.messageHint,
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return AppLocalizations.of(context)!.errorFieldRequired;
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            // ---- SEND BUTTON (label from localisation) ----
            PrimaryButton(
              text: AppLocalizations.of(context)!.sendButton,
              onPressed: _submitForm,
              isLoading: _isLoading,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Color heading = isDark
        ? const Color(0xFFECF0F1)
        : const Color(0xFF102A56);
    final Color muted = isDark
        ? const Color(0xFFBDC3C7)
        : const Color(0xFF5A7194);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).cardColor,
        foregroundColor: heading,
        elevation: 0,
        title: Text(
          AppLocalizations.of(context)!.supportTitle,
          style: TextStyle(fontWeight: FontWeight.w800, color: heading),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Contact form header (always visible)
            _buildContactFormHeader(isDark, heading, muted),
            // Animated form body
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _showForm
                  ? _buildContactFormBody(isDark, heading, muted)
                  : Container(), // empty container when collapsed
            ),
            const SizedBox(height: 24),
            // FAQ title
            Text(
              AppLocalizations.of(context)!.faq,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: heading,
              ),
            ),
            const SizedBox(height: 16),
            _buildFAQList(isDark, heading, muted),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}
