#include "include/kids_math_generator/kids_math_generator_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "kids_math_generator_plugin.h"

void KidsMathGeneratorPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  kids_math_generator::KidsMathGeneratorPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
