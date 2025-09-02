import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class AppListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> installedApps;

  const AppListScreen({
    super.key,
    required this.installedApps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search apps...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Theme.of(context).brightness == Brightness.dark
                  ? Colors.grey[800]
                  : Colors.grey[100],
            ),
            onChanged: (value) {
              // TODO: Implement search functionality
            },
          ),
        ),
        
        // Apps list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: installedApps.length,
            itemBuilder: (context, index) {
              final app = installedApps[index];
              return AppListItem(app: app);
            },
          ),
        ),
      ],
    );
  }
}

class AppListItem extends StatelessWidget {
  final Map<String, dynamic> app;

  const AppListItem({
    super.key,
    required this.app,
  });

  @override
  Widget build(BuildContext context) {
    final appName = app['appName'] as String? ?? 'Unknown';
    final packageName = app['packageName'] as String? ?? '';
    final versionName = app['versionName'] as String? ?? 'Unknown';
    final isCloned = context.watch<AppProvider>().isAppCloned(packageName);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCloned ? Colors.green : Colors.blue,
          child: Icon(
            isCloned ? Icons.check : Icons.android,
            color: Colors.white,
          ),
        ),
        title: Text(
          appName,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: isCloned ? Colors.green : null,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(packageName, style: TextStyle(fontSize: 12)),
            Text('Version: $versionName', style: TextStyle(fontSize: 12)),
            if (isCloned)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Already Cloned',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        ),
        trailing: isCloned
            ? IconButton(
                icon: const Icon(Icons.launch),
                onPressed: () {
                  final cloneInfo = context.read<AppProvider>().getCloneInfo(packageName);
                  if (cloneInfo != null) {
                    context.read<AppProvider>().launchClonedApp(cloneInfo['cloneId']);
                  }
                },
                tooltip: 'Launch Clone',
              )
            : IconButton(
                icon: const Icon(Icons.copy),
                onPressed: () {
                  _showCloneDialog(context, packageName, appName);
                },
                tooltip: 'Clone App',
              ),
        onTap: () {
          if (isCloned) {
            final cloneInfo = context.read<AppProvider>().getCloneInfo(packageName);
            if (cloneInfo != null) {
              context.read<AppProvider>().launchClonedApp(cloneInfo['cloneId']);
            }
          } else {
            _showCloneDialog(context, packageName, appName);
          }
        },
      ),
    );
  }

  void _showCloneDialog(BuildContext context, String packageName, String appName) {
    showDialog(
      context: context,
      builder: (context) => CloneAppDialog(
        packageName: packageName,
        appName: appName,
      ),
    );
  }
}

class CloneAppDialog extends StatefulWidget {
  final String packageName;
  final String appName;

  const CloneAppDialog({
    super.key,
    required this.packageName,
    required this.appName,
  });

  @override
  State<CloneAppDialog> createState() => _CloneAppDialogState();
}

class _CloneAppDialogState extends State<CloneAppDialog> {
  final _textController = TextEditingController();
  bool _isCloning = false;

  @override
  void initState() {
    super.initState();
    _textController.text = '${widget.appName} Clone';
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Clone ${widget.appName}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Enter a name for your cloned app:'),
          const SizedBox(height: 16),
          TextField(
            controller: _textController,
            decoration: const InputDecoration(
              labelText: 'Clone Name',
              border: OutlineInputBorder(),
              hintText: 'Enter clone name...',
            ),
            autofocus: true,
          ),
          const SizedBox(height: 16),
          Text(
            'This will create a separate instance of ${widget.appName} with its own data and storage.',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _isCloning ? null : () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isCloning ? null : _cloneApp,
          child: _isCloning
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Clone'),
        ),
      ],
    );
  }

  void _cloneApp() async {
    final cloneName = _textController.text.trim();
    if (cloneName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a clone name')),
      );
      return;
    }

    setState(() {
      _isCloning = true;
    });

    try {
      final success = await context.read<AppProvider>().cloneApp(
        widget.packageName,
        cloneName,
      );

      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${widget.appName} cloned successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to clone ${widget.appName}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      setState(() {
        _isCloning = false;
      });
    }
  }
}
