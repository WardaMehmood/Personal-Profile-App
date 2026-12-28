import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:personal_profile_app/data/profile_data.dart';

/// Dedicated contact screen with copyable details and a quick message form.
class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _isSending = false;
  bool _messageSent = false;

  @override
  void dispose() {
    _nameController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _copyText(String label, String value) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('$label copied: $value'),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Future<void> _submitNote() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    FocusScope.of(context).unfocus();
    setState(() => _isSending = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;

    setState(() {
      _isSending = false;
      _messageSent = true;
    });
  }

  void _resetForm() {
    _nameController.clear();
    _messageController.clear();
    setState(() => _messageSent = false);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact & Links'),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F2A33),
        foregroundColor: Colors.white,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 680;
          return SingleChildScrollView(
            padding: EdgeInsets.all(isWide ? 28 : 20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colorScheme.primaryContainer,
                              child: Icon(
                                Icons.code_rounded,
                                color: colorScheme.onPrimaryContainer,
                              ),
                            ),
                            title: const Text('GitHub Profile'),
                            subtitle: const Text(ProfileData.githubHandle),
                            trailing: IconButton(
                              tooltip: 'Copy GitHub handle',
                              onPressed: () => _copyText(
                                'GitHub link',
                                ProfileData.githubHandle,
                              ),
                              icon: const Icon(Icons.copy_rounded),
                            ),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colorScheme.secondaryContainer,
                              child: Icon(
                                Icons.school_outlined,
                                color: colorScheme.onSecondaryContainer,
                              ),
                            ),
                            title: const Text('Academic Track'),
                            subtitle: const Text(
                              '${ProfileData.role} (${ProfileData.degree})',
                            ),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            leading: CircleAvatar(
                              backgroundColor: colorScheme.tertiaryContainer,
                              child: Icon(
                                Icons.work_outline_rounded,
                                color: colorScheme.onTertiaryContainer,
                              ),
                            ),
                            title: const Text('Collaboration Focus'),
                            subtitle: const Text(ProfileData.tagline),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Card(
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          child: _messageSent
                              ? Column(
                                  key: const ValueKey('sent'),
                                  children: [
                                    Icon(
                                      Icons.check_circle_rounded,
                                      size: 48,
                                      color: colorScheme.primary,
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Message Ready!',
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Thanks ${_nameController.text.trim()}! '
                                      'Your note has been recorded.',
                                      textAlign: TextAlign.center,
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    OutlinedButton(
                                      onPressed: _resetForm,
                                      child: const Text('Send Another Note'),
                                    ),
                                  ],
                                )
                              : Form(
                                  key: _formKey,
                                  child: Column(
                                    key: const ValueKey('form'),
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Text(
                                        'Send a Quick Note',
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      TextFormField(
                                        controller: _nameController,
                                        decoration: const InputDecoration(
                                          labelText: 'Your Name',
                                          hintText: 'Enter your name',
                                          prefixIcon: Icon(
                                            Icons.person_outline,
                                          ),
                                          border: OutlineInputBorder(),
                                        ),
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return 'Please enter your name.';
                                          }
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 12),
                                      TextFormField(
                                        controller: _messageController,
                                        maxLines: 3,
                                        decoration: const InputDecoration(
                                          labelText: 'Message',
                                          hintText:
                                              'Write a short greeting or inquiry...',
                                          prefixIcon: Icon(
                                            Icons.message_outlined,
                                          ),
                                          alignLabelWithHint: true,
                                          border: OutlineInputBorder(),
                                        ),
                                        validator: (value) {
                                          if (value == null ||
                                              value.trim().isEmpty) {
                                            return 'Please write a message.';
                                          }
                                          return null;
                                        },
                                      ),
                                      const SizedBox(height: 16),
                                      ElevatedButton.icon(
                                        onPressed:
                                            _isSending ? null : _submitNote,
                                        icon: _isSending
                                            ? const SizedBox(
                                                width: 18,
                                                height: 18,
                                                child:
                                                    CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                ),
                                              )
                                            : const Icon(Icons.send_rounded),
                                        label: Text(
                                          _isSending
                                              ? 'Sending...'
                                              : 'Send Note',
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(
                                            0xFF0D7377,
                                          ),
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
