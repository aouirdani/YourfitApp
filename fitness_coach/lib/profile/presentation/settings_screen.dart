import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/env/app_env.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final _formKey = GlobalKey<FormBuilderState>();
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    final brightness = WidgetsBinding.instance.platformDispatcher.platformBrightness;
    _isDarkMode = brightness == Brightness.dark;
  }

  Future<void> _saveApiUrl() async {
    if (_formKey.currentState?.saveAndValidate() ?? false) {
      final values = _formKey.currentState!.value;
      final apiUrl = values['apiUrl'] as String?;
      
      final env = ref.read(appEnvProvider);
      await env.setApiBaseUrlOverride(apiUrl?.isNotEmpty == true ? apiUrl : null);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('API URL updated')),
        );
      }
    }
  }

  Future<void> _testConnection() async {
    // TODO: Implement API health check
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Connection test - Coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final env = ref.watch(appEnvProvider);
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // API Configuration
            Text(
              'API Configuration',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: FormBuilder(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current API URL:',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        env.apiBaseUrl,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 16),
                      FormBuilderTextField(
                        name: 'apiUrl',
                        decoration: const InputDecoration(
                          labelText: 'Custom API URL (optional)',
                          hintText: 'http://localhost:3000/api',
                          helperText: 'Leave empty to use default',
                        ),
                        initialValue: env.hasOverride ? env.apiBaseUrl : '',
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _saveApiUrl,
                              child: const Text('Save'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: _testConnection,
                              child: const Text('Test Connection'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Preferences
            Text(
              'Preferences',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Dark Mode'),
                    subtitle: const Text('Use dark theme'),
                    value: _isDarkMode,
                    onChanged: (value) {
                      setState(() {
                        _isDarkMode = value;
                      });
                      // TODO: Implement theme switching
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Units'),
                    subtitle: const Text('Metric (kg, km)'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Implement units selection
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Rest Timer Defaults'),
                    subtitle: const Text('90 seconds'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Implement rest timer settings
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // About
            Text(
              'About',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Version'),
                    subtitle: const Text('1.0.0'),
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Terms of Service'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Show terms
                    },
                  ),
                  const Divider(),
                  ListTile(
                    title: const Text('Privacy Policy'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // TODO: Show privacy policy
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}