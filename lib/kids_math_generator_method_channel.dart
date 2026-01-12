import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'kids_math_generator_platform_interface.dart';

/// An implementation of [KidsMathGeneratorPlatform] that uses method channels.
class MethodChannelKidsMathGenerator extends KidsMathGeneratorPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('kids_math_generator');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
