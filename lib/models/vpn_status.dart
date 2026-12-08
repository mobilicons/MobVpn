enum VpnStatus {
  disconnected,
  connecting,
  connected,
  disconnecting,
  reconnecting,
  error,
}

extension VpnStatusInfo on VpnStatus {
  String get title {
    switch (this) {
      case VpnStatus.disconnected:
        return 'متصل نیست';
      case VpnStatus.connecting:
        return 'در حال اتصال';
      case VpnStatus.connected:
        return 'متصل';
      case VpnStatus.disconnecting:
        return 'در حال قطع اتصال';
      case VpnStatus.reconnecting:
        return 'در حال اتصال مجدد';
      case VpnStatus.error:
        return 'خطا در اتصال';
    }
  }
}
