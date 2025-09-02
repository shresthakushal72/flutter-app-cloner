import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AppProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _installedApps = [];
  List<Map<String, dynamic>> _clonedApps = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _permissionsGranted = true; // Flutter packages handle permissions automatically

  // Getters
  List<Map<String, dynamic>> get installedApps => _installedApps;
  List<Map<String, dynamic>> get clonedApps => _clonedApps;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get permissionsGranted => _permissionsGranted;

  // Initialize the provider
  Future<void> initialize() async {
    await loadInstalledApps();
    await loadClonedApps();
  }

  // Request necessary permissions (handled by Flutter packages)
  Future<void> requestPermissions() async {
    _permissionsGranted = true;
    notifyListeners();
  }

  // Load installed apps using installed_apps package
  Future<void> loadInstalledApps() async {
    try {
      _setLoading(true);
      final apps = await InstalledApps.getInstalledApps();
      
      _installedApps = apps.map((app) => {
        'packageName': app.packageName,
        'appName': app.name,
        'versionName': app.versionName ?? 'Unknown',
        'versionCode': app.versionCode,
        'icon': app.packageName, // Use package name as icon identifier
        'isSystemApp': false, // Default to false since installed_apps doesn't provide this info
      }).toList();
      
      _clearError();
    } catch (e) {
      _setError('Failed to load installed apps: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Load cloned apps from SharedPreferences
  Future<void> loadClonedApps() async {
    try {
      _setLoading(true);
      final prefs = await SharedPreferences.getInstance();
      final clonedAppsJson = prefs.getString('cloned_apps') ?? '[]';
      final clonedAppsList = jsonDecode(clonedAppsJson) as List;
      _clonedApps = clonedAppsList.cast<Map<String, dynamic>>();
      _clearError();
    } catch (e) {
      _setError('Failed to load cloned apps: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Clone an app (simulate cloning by adding to local storage)
  Future<bool> cloneApp(String packageName, String cloneName) async {
    try {
      _setLoading(true);
      
      // Create a clone entry
      final cloneId = 'clone_${DateTime.now().millisecondsSinceEpoch}';
      final cloneEntry = {
        'cloneId': cloneId,
        'originalPackage': packageName,
        'cloneName': cloneName,
        'clonePackage': '${packageName}.clone',
        'installPath': '/data/app/$packageName.clone',
        'dataPath': '/data/data/$packageName.clone',
        'isInstalled': true,
      };
      
      // Add to local list
      _clonedApps.add(cloneEntry);
      
      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('cloned_apps', jsonEncode(_clonedApps));
      
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to clone app: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Launch a cloned app (try to launch original app)
  Future<bool> launchClonedApp(String cloneId) async {
    try {
      final clonedApp = _clonedApps.firstWhere((app) => app['cloneId'] == cloneId);
      final originalPackage = clonedApp['originalPackage'] as String;
      
      // Try to launch the original app using installed_apps
      final isLaunched = await InstalledApps.startApp(originalPackage);
      
      if (isLaunched != true) {
        _setError('Could not launch app. App might not be installed.');
        return false;
      }
      
      return true;
    } catch (e) {
      _setError('Failed to launch app: $e');
      return false;
    }
  }

  // Delete a clone from local storage
  Future<bool> deleteClone(String cloneId) async {
    try {
      _setLoading(true);
      
      // Remove from local list
      _clonedApps.removeWhere((app) => app['cloneId'] == cloneId);
      
      // Save to SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('cloned_apps', jsonEncode(_clonedApps));
      
      _clearError();
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to delete clone: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Rename a clone in local storage
  Future<bool> renameClone(String cloneId, String newName) async {
    try {
      _setLoading(true);
      
      // Find and update the clone
      final cloneIndex = _clonedApps.indexWhere((app) => app['cloneId'] == cloneId);
      if (cloneIndex != -1) {
        _clonedApps[cloneIndex]['cloneName'] = newName;
        
        // Save to SharedPreferences
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('cloned_apps', jsonEncode(_clonedApps));
        
        _clearError();
        notifyListeners();
        return true;
      } else {
        _setError('Clone not found');
        return false;
      }
    } catch (e) {
      _setError('Failed to rename clone: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Check if an app is already cloned
  bool isAppCloned(String packageName) {
    return _clonedApps.any((clone) => clone['originalPackage'] == packageName);
  }

  // Get clone info for a specific app
  Map<String, dynamic>? getCloneInfo(String packageName) {
    try {
      return _clonedApps.firstWhere((clone) => clone['originalPackage'] == packageName);
    } catch (e) {
      return null;
    }
  }

  // Refresh all data
  Future<void> refresh() async {
    await loadInstalledApps();
    await loadClonedApps();
  }

  // Private helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Clear error message manually
  void clearError() {
    _clearError();
  }
}
