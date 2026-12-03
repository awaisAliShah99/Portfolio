import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/constants/app_constants.dart';
import '../../core/utils/launch_link.dart';
import '../../shared/buttons/action_button.dart';
import '../../shared/cards/glass_panel.dart';
import '../../shared/widgets/reveal_on_visible.dart';
import '../../shared/widgets/section_heading.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (AppConstants.emailAddress.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Contact details will be added here soon.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final subject = Uri.encodeComponent(
      'Portfolio message from ${_nameController.text}',
    );
    final body = Uri.encodeComponent(
      '${_messageController.text}\n\nReply to: ${_emailController.text}',
    );
    await launchLink(
      'mailto:${AppConstants.emailAddress}?subject=$subject&body=$body',
    );
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 70),
    child: RevealOnVisible(
      id: 'contact',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Get in touch',
            title: 'Have an idea? Let’s talk.',
            description: 'Interested in software engineering, thoughtful collaboration, or a good technical challenge.',
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final wide = constraints.maxWidth > 760;
              final details = _ContactDetails(
                onEmail: AppConstants.emailAddress.isEmpty
                    ? null
                    : () {
                        launchLink('mailto:${AppConstants.emailAddress}');
                      },
                onGitHub: AppConstants.githubUrl.isEmpty
                    ? null
                    : () {
                        launchLink(AppConstants.githubUrl);
                      },
                onLinkedIn: AppConstants.linkedInUrl.isEmpty
                    ? null
                    : () {
                        launchLink(AppConstants.linkedInUrl);
                      },
              );
              final form = _ContactForm(
                formKey: _formKey,
                nameController: _nameController,
                emailController: _emailController,
                messageController: _messageController,
                onSubmit: _submit,
              );
              return wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 4, child: details),
                        const SizedBox(width: 18),
                        Expanded(flex: 6, child: form),
                      ],
                    )
                  : Column(
                      children: [details, const SizedBox(height: 15), form],
                    );
            },
          ),
        ],
      ),
    ),
  );
}

class _ContactDetails extends StatelessWidget {
  const _ContactDetails({
    required this.onEmail,
    required this.onGitHub,
    required this.onLinkedIn,
  });

  final VoidCallback? onEmail;
  final VoidCallback? onGitHub;
  final VoidCallback? onLinkedIn;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsets.all(25),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact details',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 19),
        _ContactItem(
          icon: const Icon(
            Icons.mail_outline_rounded,
            size: 16,
            color: AppColors.accent,
          ),
          title: 'Email',
          value: AppConstants.emailAddress.isEmpty
              ? 'Add email address'
              : AppConstants.emailAddress,
          onTap: onEmail,
        ),
        const SizedBox(height: 15),
        _ContactItem(
          icon: const Icon(
            Icons.phone_outlined,
            size: 16,
            color: AppColors.accent,
          ),
          title: 'Phone',
          value: AppConstants.phoneNumber.isEmpty
              ? 'Add phone number'
              : AppConstants.phoneNumber,
          onTap: AppConstants.phoneNumber.isEmpty
              ? null
              : () {
                  launchLink(
                    'tel:${AppConstants.phoneNumber.replaceAll(' ', '')}',
                  );
                },
        ),
        const SizedBox(height: 15),
        _ContactItem(
          icon: const FaIcon(
            FontAwesomeIcons.github,
            size: 16,
            color: AppColors.accent,
          ),
          title: 'GitHub',
          value: AppConstants.githubUrl.isEmpty
              ? 'Profile link coming soon'
              : AppConstants.githubUrl,
          onTap: onGitHub,
        ),
        const SizedBox(height: 15),
        _ContactItem(
          icon: const FaIcon(
            FontAwesomeIcons.linkedinIn,
            size: 16,
            color: AppColors.accent,
          ),
          title: 'LinkedIn',
          value: AppConstants.linkedInUrl.isEmpty
              ? 'Profile link coming soon'
              : AppConstants.linkedInUrl,
          onTap: onLinkedIn,
        ),
      ],
    ),
  );
}

class _ContactItem extends StatelessWidget {
  const _ContactItem({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  final Widget icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(9),
    child: Row(
      children: [
        icon,
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 8,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _ContactForm extends StatelessWidget {
  const _ContactForm({
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.messageController,
    required this.onSubmit,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController messageController;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) => GlassPanel(
    padding: const EdgeInsets.all(25),
    child: Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Send a message',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              final fields = [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Your name'),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Enter your name'
                      : null,
                ),
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Your email'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Enter your email';
                    }
                    if (!value.contains('@') || !value.contains('.')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
              ];
              if (constraints.maxWidth < 480) {
                return Column(
                  children: [fields[0], const SizedBox(height: 12), fields[1]],
                );
              }
              return Row(
                children: [
                  Expanded(child: fields[0]),
                  const SizedBox(width: 12),
                  Expanded(child: fields[1]),
                ],
              );
            },
          ),
          const SizedBox(height: 13),
          TextFormField(
            controller: messageController,
            minLines: 4,
            maxLines: 5,
            decoration: const InputDecoration(
              labelText: 'Your message',
              alignLabelWithHint: true,
            ),
            validator: (value) => value == null || value.trim().isEmpty
                ? 'Write a short message'
                : null,
          ),
          const SizedBox(height: 18),
          ActionButton(
            label: 'Send message',
            icon: Icons.arrow_forward_rounded,
            primary: true,
            onPressed: onSubmit,
          ),
        ],
      ),
    ),
  );
}
