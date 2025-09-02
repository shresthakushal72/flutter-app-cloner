class AppConstants {
  // App Information
  static const String appName = 'App Cloner';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Clone and run multiple instances of apps with isolated data';
  
  // Platform Channel
  static const String platformChannel = 'com.example.app_cloner/app_clone';
  
  // Method Names
  static const String methodGetInstalledApps = 'getInstalledApps';
  static const String methodCloneApp = 'cloneApp';
  static const String methodLaunchClonedApp = 'launchClonedApp';
  static const String methodDeleteClone = 'deleteClone';
  static const String methodRenameClone = 'renameClone';
  static const String methodGetClonedApps = 'getClonedApps';
  static const String methodRequestPermissions = 'requestPermissions';
  
  // Parameter Names
  static const String paramPackageName = 'packageName';
  static const String paramCloneName = 'cloneName';
  static const String paramCloneId = 'cloneId';
  static const String paramNewName = 'newName';
  
  // Response Keys
  static const String responseSuccess = 'success';
  static const String responseMessage = 'message';
  
  // UI Constants
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 8.0;
  static const double cardElevation = 4.0;
  static const double borderRadius = 12.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Storage Keys
  static const String storageCloneInfo = 'clone_info';
  static const String storageAppSettings = 'app_settings';
  
  // File Paths
  static const String cloneDirectory = 'app_clones';
  static const String clonePrefix = 'clone_';
  
  // Error Messages
  static const String errorPermissionDenied = 'Permission denied';
  static const String errorAppNotFound = 'App not found';
  static const String errorCloneFailed = 'Failed to clone app';
  static const String errorLaunchFailed = 'Failed to launch app';
  static const String errorDeleteFailed = 'Failed to delete clone';
  static const String errorRenameFailed = 'Failed to rename clone';
  
  // Success Messages
  static const String successAppCloned = 'App cloned successfully';
  static const String successCloneLaunched = 'Clone launched successfully';
  static const String successCloneDeleted = 'Clone deleted successfully';
  static const String successCloneRenamed = 'Clone renamed successfully';
  
  // Info Messages
  static const String infoNoClonedApps = 'No cloned apps yet';
  static const String infoGoToAllApps = 'Go to All Apps to clone your first app';
  static const String infoAppAlreadyCloned = 'This app is already cloned';
  static const String infoCloneNotInstalled = 'Clone is not installed';
  
  // Validation Messages
  static const String validationEnterCloneName = 'Please enter a clone name';
  static const String validationCloneNameEmpty = 'Clone name cannot be empty';
  
  // Dialog Titles
  static const String dialogTitleCloneApp = 'Clone App';
  static const String dialogTitleRenameClone = 'Rename Clone';
  static const String dialogTitleDeleteClone = 'Delete Clone';
  static const String dialogTitleOptions = 'Options';
  static const String dialogTitleHowToUse = 'How to Use App Cloner';
  static const String dialogTitlePrivacy = 'Privacy & Security';
  static const String dialogTitleReport = 'Report Issues';
  
  // Button Labels
  static const String buttonCancel = 'Cancel';
  static const String buttonConfirm = 'Confirm';
  static const String buttonDelete = 'Delete';
  static const String buttonRename = 'Rename';
  static const String buttonClone = 'Clone';
  static const String buttonLaunch = 'Launch';
  static const String buttonGrant = 'Grant';
  static const String buttonRefresh = 'Refresh';
  static const String buttonClear = 'Clear';
  
  // Tab Labels
  static const String tabClonedApps = 'Cloned Apps';
  static const String tabAllApps = 'All Apps';
  static const String tabSettings = 'Settings';
  
  // Section Titles
  static const String sectionAppInfo = 'App Information';
  static const String sectionPermissions = 'Permissions';
  static const String sectionStorage = 'Storage & Data';
  static const String sectionActions = 'Actions';
  static const String sectionAbout = 'About';
  
  // Feature Descriptions
  static const String featureDataIsolation = 'Each clone has separate data';
  static const String featureMultiAccount = 'Perfect for multiple social media accounts';
  static const String featureBatteryOptimized = 'Lightweight and battery-friendly';
  static const String featureSandbox = 'Secure sandbox environment';
}
