import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../core/app_colors.dart';
import '../core/app_text_styles.dart';
import '../core/external_links.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../widgets/responsive_grid.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = context.isDesktop;
    return Container(
      padding: EdgeInsets.all(desktop ? 40 : 24),
      decoration: BoxDecoration(
        color: AppColors.low.faded(.9),
        borderRadius: BorderRadius.circular(24),
      ),
      child: desktop
          ? const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: _ContactInfo()),
                SizedBox(width: 40),
                Expanded(flex: 7, child: _ContactForm()),
              ],
            )
          : const Column(children: [_ContactInfo(), SizedBox(height: 32), _ContactForm()]),
    );
  }
}

// ───────────────────────── Info column ─────────────────────────
class _ContactInfo extends StatefulWidget {
  const _ContactInfo();

  @override
  State<_ContactInfo> createState() => _ContactInfoState();
}

class _ContactInfoState extends State<_ContactInfo> {
  bool _copied = false;
  Timer? _resetTimer;

  @override
  void dispose() {
    _resetTimer?.cancel();
    super.dispose();
  }

  Future<void> _copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: Profile.email));
    if (!mounted) return;
    setState(() => _copied = true);
    _resetTimer?.cancel();
    _resetTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Text('DIRECT CONNECTION',
                style: AppText.mono(11, w: FontWeight.w600, c: AppColors.secondary, ls: 1.2)),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          "Let's Build a Flutter App.",
          style: AppText.inter(context.isDesktop ? 40 : 28, w: FontWeight.w700, ls: -1),
        ),
        const SizedBox(height: 8),
        Text(
          'Have a cross-platform app or POS project in mind? Get in touch to discuss the details.',
          style: AppText.inter(15, c: AppColors.onVariant, h: 1.6),
        ),
        const SizedBox(height: 24),
        _InfoTile(
          icon: Icons.alternate_email,
          color: AppColors.secondary,
          label: 'Direct Inbox',
          value: Profile.email,
          onTap: () => openExternalUrl(context, 'mailto:${Profile.email}'),
          trailing: _TileButton(
            _copied ? 'COPIED!' : 'COPY',
            AppColors.secondary,
            onPressed: _copyEmail,
          ),
        ),
        const SizedBox(height: 8),
        _InfoTile(
          icon: Icons.phone_outlined,
          color: AppColors.tertiary,
          label: 'Phone',
          value: Profile.phone,
          onTap: () => openExternalUrl(context, 'tel:${Profile.phone}'),
          trailing: const SizedBox.shrink(),
        ),
        const SizedBox(height: 8),
        const SizedBox(height: 12),
        Text(
          'FIND ME ONLINE',
          style: AppText.mono(10, w: FontWeight.w600, c: AppColors.onVariant, ls: 1),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _SocialContactTile(
                icon: Icons.chat_outlined,
                color: const Color(0xFF25D366),
                title: 'WhatsApp',
                onTap: () => openExternalUrl(context, Profile.whatsappUrl),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _SocialContactTile(
                icon: Icons.facebook,
                color: const Color(0xFF1877F2),
                title: 'Facebook',
                onTap: () => openExternalUrl(context, Profile.facebookUrl),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _SocialContactTile(
                icon: Icons.work_outline,
                color: const Color(0xFF0A66C2),
                title: 'LinkedIn',
                onTap: () => openExternalUrl(context, Profile.linkedinUrl),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        _InfoTile(
          icon: Icons.terminal,
          color: AppColors.primary,
          label: 'GitHub',
          value: Profile.github,
          onTap: () => openExternalUrl(context, Profile.githubUrl),
          trailing: const SizedBox.shrink(),
        ),
        const SizedBox(height: 24),
        const _LocationCard(),
      ],
    );
  }
}

class _SocialContactTile extends StatelessWidget {
  const _SocialContactTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        mouseCursor: SystemMouseCursors.click,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 88,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withValues(alpha: .18)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 25),
              const SizedBox(height: 7),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  title,
                  style: AppText.inter(12, w: FontWeight.w700, c: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.trailing,
    this.onTap,
  });

  final IconData icon;
  final Color color;
  final String label, value;
  final Widget trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.high.faded(.8),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(icon, color: color, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(label.toUpperCase(), style: AppText.mono(10)),
                        Text(value, style: AppText.mono(12, c: AppColors.onSurface)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}

class _TileButton extends StatelessWidget {
  const _TileButton(this.label, this.color, {required this.onPressed});

  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(label, style: AppText.mono(10, w: FontWeight.w600, c: color)),
    );
  }
}

class _LocationCard extends StatelessWidget {
  const _LocationCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lowest.faded(.8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('BASE LOCATION', style: AppText.mono(11)),
              Row(
                children: [
                  const Icon(Icons.pin_drop, size: 14, color: AppColors.secondary),
                  const SizedBox(width: 4),
                  Text(Profile.location, style: AppText.mono(12, c: AppColors.onSurface)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('FOCUS', style: AppText.mono(11)),
              Text('Flutter • POS • Cross-platform',
                  style: AppText.mono(12, c: AppColors.secondary)),
            ],
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── Form column ─────────────────────────
class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  static const _scopes = [
    'Flutter application development',
    'POS and payment integrations',
    'Offline-first or real-time systems',
    'Marketplace or booking applications',
    'Other',
  ];
  static const _engagementTypes = [
    'Full-time opportunity',
    'Freelance project',
    'Contract work',
    'Other',
  ];

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _brief = TextEditingController();

  String _scope = _scopes.first;
  String _engagementType = _engagementTypes.first;
  bool _sent = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _brief.dispose();
    super.dispose();
  }

  static String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'Required' : null;

  static String? _validEmail(String? v) {
    final value = v?.trim() ?? '';
    return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value)
        ? null
        : 'Enter a valid email';
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    // TODO: submit the validated inquiry to the contact backend.
    _formKey.currentState!.reset();
    _name.clear();
    _email.clear();
    _brief.clear();
    setState(() => _sent = true);
  }

  @override
  Widget build(BuildContext context) {
    final twoCols = context.isTablet ? 2 : 1;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.lowest.faded(.8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            ResponsiveGrid(
              columns: twoCols,
              gap: 16,
              children: [
                _Field(
                  'Your Name',
                  TextFormField(
                    controller: _name,
                    style: AppText.inter(15),
                    textInputAction: TextInputAction.next,
                    decoration: _decoration('Your name'),
                    validator: _required,
                  ),
                ),
                _Field(
                  'Work Email',
                  TextFormField(
                    controller: _email,
                    style: AppText.inter(15),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: _decoration('you@example.com'),
                    validator: _validEmail,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ResponsiveGrid(
              columns: twoCols,
              gap: 16,
              children: [
                _Field(
                  'Engagement Scope',
                  _Dropdown(
                    value: _scope,
                    items: _scopes,
                    onChanged: (v) => setState(() => _scope = v),
                  ),
                ),
                _Field(
                  'Opportunity Type',
                  _Dropdown(
                    value: _engagementType,
                    items: _engagementTypes,
                    onChanged: (v) => setState(() => _engagementType = v),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _Field(
              'Technical Specs / Brief',
              TextFormField(
                controller: _brief,
                style: AppText.inter(15),
                maxLines: 4,
                decoration: _decoration(
                  'Describe your tech stack, milestone targets, and key architectural challenges...',
                ),
                validator: _required,
              ),
            ),
            if (_sent) ...[
              const SizedBox(height: 16),
              const _SuccessBanner(),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send, size: 20),
                label: Text('Send Project Inquiry',
                    style: AppText.inter(15, w: FontWeight.w600, c: AppColors.onPrimary)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryContainer,
                  foregroundColor: AppColors.onPrimary,
                  elevation: 8,
                  shadowColor: AppColors.primaryContainer,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

InputDecoration _decoration(String hint) => InputDecoration(
      hintText: hint,
      hintStyle: AppText.inter(15, c: AppColors.outlineVariant),
      filled: true,
      fillColor: AppColors.high,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.secondary),
      ),
    );

class _Field extends StatelessWidget {
  const _Field(this.label, this.child);

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(label.toUpperCase(),
              style: AppText.mono(11, w: FontWeight.w600, ls: 1)),
        ),
        child,
      ],
    );
  }
}

class _Dropdown extends StatelessWidget {
  const _Dropdown({required this.value, required this.items, required this.onChanged});

  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      dropdownColor: AppColors.high,
      decoration: _decoration(''),
      items: [
        for (final item in items)
          DropdownMenuItem(
            value: item,
            child: Text(item, style: AppText.inter(14), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }
}

class _SuccessBanner extends StatelessWidget {
  const _SuccessBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.tertiary.faded(.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 16, color: AppColors.tertiary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Thanks for preparing your inquiry. Email ${Profile.name} at ${Profile.email} to send it.',
              style: AppText.mono(12, c: AppColors.tertiary),
            ),
          ),
        ],
      ),
    );
  }
}
