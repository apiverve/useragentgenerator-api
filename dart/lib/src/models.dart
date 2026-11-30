/// Response models for the User Agent Generator API.

/// API Response wrapper.
class UseragentgeneratorResponse {
  final String status;
  final dynamic error;
  final UseragentgeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UseragentgeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UseragentgeneratorResponse.fromJson(Map<String, dynamic> json) => UseragentgeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UseragentgeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the User Agent Generator API.

class UseragentgeneratorData {
  String? ua;
  UseragentgeneratorDataBrowser? browser;
  UseragentgeneratorDataEngine? engine;
  UseragentgeneratorDataOs? os;
  UseragentgeneratorDataDevice? device;
  UseragentgeneratorDataCpu? cpu;

  UseragentgeneratorData({
    this.ua,
    this.browser,
    this.engine,
    this.os,
    this.device,
    this.cpu,
  });

  factory UseragentgeneratorData.fromJson(Map<String, dynamic> json) => UseragentgeneratorData(
      ua: json['ua'],
      browser: json['browser'] != null ? UseragentgeneratorDataBrowser.fromJson(json['browser']) : null,
      engine: json['engine'] != null ? UseragentgeneratorDataEngine.fromJson(json['engine']) : null,
      os: json['os'] != null ? UseragentgeneratorDataOs.fromJson(json['os']) : null,
      device: json['device'] != null ? UseragentgeneratorDataDevice.fromJson(json['device']) : null,
      cpu: json['cpu'] != null ? UseragentgeneratorDataCpu.fromJson(json['cpu']) : null,
    );
}

class UseragentgeneratorDataBrowser {
  String? name;
  String? version;
  String? major;

  UseragentgeneratorDataBrowser({
    this.name,
    this.version,
    this.major,
  });

  factory UseragentgeneratorDataBrowser.fromJson(Map<String, dynamic> json) => UseragentgeneratorDataBrowser(
      name: json['name'],
      version: json['version'],
      major: json['major'],
    );
}

class UseragentgeneratorDataEngine {
  String? name;
  String? version;

  UseragentgeneratorDataEngine({
    this.name,
    this.version,
  });

  factory UseragentgeneratorDataEngine.fromJson(Map<String, dynamic> json) => UseragentgeneratorDataEngine(
      name: json['name'],
      version: json['version'],
    );
}

class UseragentgeneratorDataOs {
  String? name;
  String? version;

  UseragentgeneratorDataOs({
    this.name,
    this.version,
  });

  factory UseragentgeneratorDataOs.fromJson(Map<String, dynamic> json) => UseragentgeneratorDataOs(
      name: json['name'],
      version: json['version'],
    );
}

class UseragentgeneratorDataDevice {
  UseragentgeneratorDataDevice();

  factory UseragentgeneratorDataDevice.fromJson(Map<String, dynamic> json) => UseragentgeneratorDataDevice();
}

class UseragentgeneratorDataCpu {
  UseragentgeneratorDataCpu();

  factory UseragentgeneratorDataCpu.fromJson(Map<String, dynamic> json) => UseragentgeneratorDataCpu();
}

class UseragentgeneratorRequest {
  String? device;
  String? browser;
  String? os;

  UseragentgeneratorRequest({
    this.device,
    this.browser,
    this.os,
  });

  Map<String, dynamic> toJson() => {
      if (device != null) 'device': device,
      if (browser != null) 'browser': browser,
      if (os != null) 'os': os,
    };
}
