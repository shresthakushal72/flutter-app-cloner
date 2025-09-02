import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ClonedAppGrid extends StatelessWidget {
  final List<Map<String, dynamic>> clonedApps;

  const ClonedAppGrid({
    super.key,
    required this.clonedApps,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: clonedApps.length,
      itemBuilder: (context, index) {
        final app = clonedApps[index];
        return ClonedAppCard(app: app);
      },
    );
  }
}

class ClonedAppCard extends StatelessWidget {
  final Map<String, dynamic> app;

  const ClonedAppCard({
    super.key,
    required this.app,
  });

  @override
  Widget build(BuildContext context) {
    final cloneName = app['cloneName'] as String? ?? 'Unknown';
    final isInstalled = app['isInstalled'] as bool? ?? false;
    final cloneId = app['cloneId'] as String? ?? '';

    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          if (isInstalled) {
            context.read<AppProvider>().launchClonedApp(cloneId);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('App is not installed. Please install it first.'),
              ),
            );
          }
        },
        onLongPress: () {
          _showOptionsDialog(context, cloneId, cloneName);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: isInstalled ? Colors.blue : Colors.grey,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                isInstalled ? Icons.play_arrow : Icons.download,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                cloneName,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: isInstalled ? Colors.green : Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isInstalled ? 'Installed' : 'Not Installed',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showOptionsDialog(BuildContext context, String cloneId, String cloneName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Options for $cloneName'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Rename'),
              onTap: () {
                Navigator.pop(context);
                _showRenameDialog(context, cloneId, cloneName);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Delete', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                _showDeleteConfirmation(context, cloneId, cloneName);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showRenameDialog(BuildContext context, String cloneId, String currentName) {
    final textController = TextEditingController(text: currentName);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename Clone'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            labelText: 'New Name',
            border: OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final newName = textController.text.trim();
              if (newName.isNotEmpty) {
                final success = await context.read<AppProvider>().renameClone(cloneId, newName);
                if (success) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Clone renamed successfully')),
                  );
                }
              }
            },
            child: const Text('Rename'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, String cloneId, String cloneName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Clone'),
        content: Text('Are you sure you want to delete "$cloneName"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await context.read<AppProvider>().deleteClone(cloneId);
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Clone deleted successfully')),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
