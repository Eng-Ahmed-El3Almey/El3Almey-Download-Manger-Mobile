import 'package:flutter/services.dart';

class DownloadEngine {
  static const MethodChannel _methods =
      MethodChannel('com.el3almey.download/engine');
  static const EventChannel _events =
      EventChannel('com.el3almey.download/progress');

  static Stream<Map<String, dynamic>> get progress =>
      _events.receiveBroadcastStream().map(
            (event) => Map<String, dynamic>.from(event as Map),
          );

  static Future<void> initialize() async {
    await _methods.invokeMethod<void>('initialize');
  }

  static Future<Map<String, dynamic>> analyze(String url) async {
    final result = await _methods.invokeMapMethod<String, dynamic>(
      'analyze',
      {'url': url},
    );
    if (result == null) {
      throw PlatformException(
        code: 'EMPTY_ANALYSIS',
        message: 'The engine returned no media information.',
      );
    }
    return result;
  }

  static Future<String> download({
    required String url,
    required String mediaType,
    required String extension,
    String? formatId,
    String? customName,
    String audioQuality = "192K",
  }) async {
    final result = await _methods.invokeMapMethod<String, dynamic>(
      'download',
      {
        'url': url,
        'mediaType': mediaType,
        'extension': extension,
        'formatId': formatId,
        'customName': customName,
        'audioQuality': audioQuality,
      },
    );
    final processId = result?['processId'] as String?;
    if (processId == null) {
      throw PlatformException(
        code: 'DOWNLOAD_NOT_STARTED',
        message: 'The download process could not be started.',
      );
    }
    return processId;
  }

  static Future<bool> cancel(String processId) async {
    final result = await _methods.invokeMapMethod<String, dynamic>(
      'cancel',
      {'processId': processId},
    );
    return result?['canceled'] == true;
  }
}
