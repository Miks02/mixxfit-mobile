import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mixxfit/app/models/mobile_platform.dart';

class DeviceInfo {
  const DeviceInfo({required this.name, required this.platform});

  final String name;
  final MobilePlatform platform;
}

class DeviceInfoService {
  final _plugin = DeviceInfoPlugin();
  Future<DeviceInfo>? _cached;

  Future<DeviceInfo> get() => _cached ??= _load();

  Future<DeviceInfo> _load() async {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        final info = await _plugin.androidInfo;
        return DeviceInfo(
          name: '${info.manufacturer} ${info.model}',
          platform: MobilePlatform.android,
        );
      case TargetPlatform.iOS:
        final info = await _plugin.iosInfo;
        return DeviceInfo(
          name: info.utsname.machine,
          platform: MobilePlatform.ios,
        );
      default:
        throw UnsupportedError('Unsupported platform');
    }
  }
}

final deviceInfoServiceProvider = Provider<DeviceInfoService>(
  (ref) => DeviceInfoService(),
);
