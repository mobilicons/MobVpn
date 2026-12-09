class ConnectionStats {
  final int ping;
  final double downloadSpeed;
  final double uploadSpeed;
  final int downloadedBytes;
  final int uploadedBytes;

  const ConnectionStats({
    this.ping = 0,
    this.downloadSpeed = 0,
    this.uploadSpeed = 0,
    this.downloadedBytes = 0,
    this.uploadedBytes = 0,
  });

  String get formattedPing => '$ping ms';

  String get formattedDownload =>
      '${downloadSpeed.toStringAsFixed(2)} Mbps';

  String get formattedUpload =>
      '${uploadSpeed.toStringAsFixed(2)} Mbps';
}
