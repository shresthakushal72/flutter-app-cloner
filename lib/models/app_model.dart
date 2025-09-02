class AppInfo {
  final String packageName;
  final String appName;
  final String versionName;
  final int versionCode;
  final String icon;
  final bool isSystemApp;

  AppInfo({
    required this.packageName,
    required this.appName,
    required this.versionName,
    required this.versionCode,
    required this.icon,
    required this.isSystemApp,
  });

  factory AppInfo.fromMap(Map<String, dynamic> map) {
    return AppInfo(
      packageName: map['packageName'] ?? '',
      appName: map['appName'] ?? '',
      versionName: map['versionName'] ?? '',
      versionCode: map['versionCode'] ?? 0,
      icon: map['icon'] ?? '',
      isSystemApp: map['isSystemApp'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'packageName': packageName,
      'appName': appName,
      'versionName': versionName,
      'versionCode': versionCode,
      'icon': icon,
      'isSystemApp': isSystemApp,
    };
  }
}

class ClonedApp {
  final String cloneId;
  final String originalPackage;
  final String cloneName;
  final String clonePackage;
  final String installPath;
  final String dataPath;
  final bool isInstalled;

  ClonedApp({
    required this.cloneId,
    required this.originalPackage,
    required this.cloneName,
    required this.clonePackage,
    required this.installPath,
    required this.dataPath,
    required this.isInstalled,
  });

  factory ClonedApp.fromMap(Map<String, dynamic> map) {
    return ClonedApp(
      cloneId: map['cloneId'] ?? '',
      originalPackage: map['originalPackage'] ?? '',
      cloneName: map['cloneName'] ?? '',
      clonePackage: map['clonePackage'] ?? '',
      installPath: map['installPath'] ?? '',
      dataPath: map['dataPath'] ?? '',
      isInstalled: map['isInstalled'] ?? false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'cloneId': cloneId,
      'originalPackage': originalPackage,
      'cloneName': cloneName,
      'clonePackage': clonePackage,
      'installPath': installPath,
      'dataPath': dataPath,
      'isInstalled': isInstalled,
    };
  }

  ClonedApp copyWith({
    String? cloneId,
    String? originalPackage,
    String? cloneName,
    String? clonePackage,
    String? installPath,
    String? dataPath,
    bool? isInstalled,
  }) {
    return ClonedApp(
      cloneId: cloneId ?? this.cloneId,
      originalPackage: originalPackage ?? this.originalPackage,
      cloneName: cloneName ?? this.cloneName,
      clonePackage: clonePackage ?? this.clonePackage,
      installPath: installPath ?? this.installPath,
      dataPath: dataPath ?? this.dataPath,
      isInstalled: isInstalled ?? this.isInstalled,
    );
  }
}
