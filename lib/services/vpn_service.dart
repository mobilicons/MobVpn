import 'package:flutter/services.dart';

class VpnService {
  static const MethodChannel _channel =
      MethodChannel('com.mobvpn.app/vpn');

  Future<bool> connect(String engine) async {
    try {
      final result = await _channel.invokeMethod<bool>(
        'connect',
        {'engine': engine},
      );
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<bool> disconnect() async {
    try {
      final result =
          await _channel.invokeMethod<bool>('disconnect');
      return result ?? false;
    } on PlatformException {
      return false;
    }
  }

  Future<String> getStatus() async {
    try {
      final result =
          await _channel.invokeMethod<String>('getStatus');
      return result ?? 'disconnected';
    } on PlatformException {
      return 'error';
    }
  }
}
