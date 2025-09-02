import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // App Info Section
        _buildSection(
          title: 'App Information',
          children: [
            _buildInfoTile(
              icon: Icons.info,
              title: 'Version',
              subtitle: '1.0.0',
            ),
            _buildInfoTile(
              icon: Icons.developer_mode,
              title: 'Developer',
              subtitle: 'App Cloner Team',
            ),
            _buildInfoTile(
              icon: Icons.description,
              title: 'Description',
              subtitle: 'Clone and run multiple instances of apps with isolated data',
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Permissions Section
        _buildSection(
          title: 'Permissions',
          children: [
            Consumer<AppProvider>(
              builder: (context, provider, child) {
                return _buildInfoTile(
                  icon: provider.permissionsGranted 
                      ? Icons.check_circle 
                      : Icons.warning,
                  title: 'System Permissions',
                  subtitle: provider.permissionsGranted 
                      ? 'All permissions granted' 
                      : 'Some permissions required',
                  trailing: provider.permissionsGranted 
                      ? null 
                      : ElevatedButton(
                          onPressed: () => provider.requestPermissions(),
                          child: const Text('Grant'),
                        ),
                );
              },
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Storage Section
        _buildSection(
          title: 'Storage & Data',
          children: [
            _buildInfoTile(
              icon: Icons.storage,
              title: 'Cloned Apps Storage',
              subtitle: 'External app directory',
            ),
            _buildInfoTile(
              icon: Icons.data_usage,
              title: 'Data Isolation',
              subtitle: 'Each clone has separate data',
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // Actions Section
        _buildSection(
          title: 'Actions',
          children: [
            ListTile(
              leading: const Icon(Icons.refresh),
              title: const Text('Refresh Apps List'),
              subtitle: const Text('Reload installed and cloned apps'),
              onTap: () {
                context.read<AppProvider>().refresh();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Apps list refreshed')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.clear_all),
              title: const Text('Clear Error Messages'),
              subtitle: const Text('Clear any displayed error messages'),
              onTap: () {
                context.read<AppProvider>().clearError();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Error messages cleared')),
                );
              },
            ),
          ],
        ),
        
        const SizedBox(height: 24),
        
        // About Section
        _buildSection(
          title: 'About',
          children: [
            ListTile(
              leading: const Icon(Icons.help),
              title: const Text('How to Use'),
              subtitle: const Text('Learn how to clone and manage apps'),
              onTap: () {
                _showHowToUseDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text('Privacy & Security'),
              subtitle: const Text('Information about data handling'),
              onTap: () {
                _showPrivacyDialog(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.bug_report),
              title: const Text('Report Issues'),
              subtitle: const Text('Report bugs or request features'),
              onTap: () {
                _showReportDialog(context);
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: trailing,
    );
  }

  void _showHowToUseDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How to Use App Cloner'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '1. Browse Apps',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Go to "All Apps" tab to see installed applications.'),
              SizedBox(height: 12),
              
              Text(
                '2. Clone an App',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Tap the clone button (📋) next to any app to create a clone.'),
              SizedBox(height: 12),
              
              Text(
                '3. Manage Clones',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('View your cloned apps in the "Cloned Apps" tab.'),
              SizedBox(height: 12),
              
              Text(
                '4. Launch Clones',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Tap on a cloned app to launch it with isolated data.'),
              SizedBox(height: 12),
              
              Text(
                '5. Long Press Options',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Long press on cloned apps to rename or delete them.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Privacy & Security'),
        content: const SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Data Isolation',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Each cloned app runs in its own isolated environment with separate data storage.'),
              SizedBox(height: 12),
              
              Text(
                'No Data Collection',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('App Cloner does not collect, store, or transmit your personal data.'),
              SizedBox(height: 12),
              
              Text(
                'Local Processing',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('All app cloning operations happen locally on your device.'),
              SizedBox(height: 12),
              
              Text(
                'Permissions',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('Required permissions are used only for app cloning functionality.'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Understand'),
          ),
        ],
      ),
    );
  }

  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Issues'),
        content: const Text(
          'If you encounter any issues or have feature requests, please contact us:\n\n'
          '• Email: support@appcloner.com\n'
          '• GitHub: github.com/appcloner/issues\n\n'
          'Please include:\n'
          '• Device model\n'
          '• Android version\n'
          '• App version\n'
          '• Detailed description of the issue',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
