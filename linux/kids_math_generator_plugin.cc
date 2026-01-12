#include "include/kids_math_generator/kids_math_generator_plugin.h"

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>
#include <sys/utsname.h>

#include <cstring>

#include "kids_math_generator_plugin_private.h"

#define KIDS_MATH_GENERATOR_PLUGIN(obj) \
  (G_TYPE_CHECK_INSTANCE_CAST((obj), kids_math_generator_plugin_get_type(), \
                              KidsMathGeneratorPlugin))

struct _KidsMathGeneratorPlugin {
  GObject parent_instance;
};

G_DEFINE_TYPE(KidsMathGeneratorPlugin, kids_math_generator_plugin, g_object_get_type())

// Called when a method call is received from Flutter.
static void kids_math_generator_plugin_handle_method_call(
    KidsMathGeneratorPlugin* self,
    FlMethodCall* method_call) {
  g_autoptr(FlMethodResponse) response = nullptr;

  const gchar* method = fl_method_call_get_name(method_call);

  if (strcmp(method, "getPlatformVersion") == 0) {
    response = get_platform_version();
  } else {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  }

  fl_method_call_respond(method_call, response, nullptr);
}

FlMethodResponse* get_platform_version() {
  struct utsname uname_data = {};
  uname(&uname_data);
  g_autofree gchar *version = g_strdup_printf("Linux %s", uname_data.version);
  g_autoptr(FlValue) result = fl_value_new_string(version);
  return FL_METHOD_RESPONSE(fl_method_success_response_new(result));
}

static void kids_math_generator_plugin_dispose(GObject* object) {
  G_OBJECT_CLASS(kids_math_generator_plugin_parent_class)->dispose(object);
}

static void kids_math_generator_plugin_class_init(KidsMathGeneratorPluginClass* klass) {
  G_OBJECT_CLASS(klass)->dispose = kids_math_generator_plugin_dispose;
}

static void kids_math_generator_plugin_init(KidsMathGeneratorPlugin* self) {}

static void method_call_cb(FlMethodChannel* channel, FlMethodCall* method_call,
                           gpointer user_data) {
  KidsMathGeneratorPlugin* plugin = KIDS_MATH_GENERATOR_PLUGIN(user_data);
  kids_math_generator_plugin_handle_method_call(plugin, method_call);
}

void kids_math_generator_plugin_register_with_registrar(FlPluginRegistrar* registrar) {
  KidsMathGeneratorPlugin* plugin = KIDS_MATH_GENERATOR_PLUGIN(
      g_object_new(kids_math_generator_plugin_get_type(), nullptr));

  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  g_autoptr(FlMethodChannel) channel =
      fl_method_channel_new(fl_plugin_registrar_get_messenger(registrar),
                            "kids_math_generator",
                            FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(channel, method_call_cb,
                                            g_object_ref(plugin),
                                            g_object_unref);

  g_object_unref(plugin);
}
