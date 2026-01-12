import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'kids_math_generator_method_channel.dart';

abstract class KidsMathGeneratorPlatform extends PlatformInterface {
  /// Constructs a KidsMathGeneratorPlatform.
  KidsMathGeneratorPlatform() : super(token: _token);

  static final Object _token = Object();

  static KidsMathGeneratorPlatform _instance = MethodChannelKidsMathGenerator();

  /// The default instance of [KidsMathGeneratorPlatform] to use.
  ///
  /// Defaults to [MethodChannelKidsMathGenerator].
  static KidsMathGeneratorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [KidsMathGeneratorPlatform] when
  /// they register themselves.
  static set instance(KidsMathGeneratorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
