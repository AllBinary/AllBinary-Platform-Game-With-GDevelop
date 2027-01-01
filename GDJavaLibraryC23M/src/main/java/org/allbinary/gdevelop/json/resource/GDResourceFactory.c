// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDResourceFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDBitmapFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDJsonResource.h")
#include "org/allbinary/gdevelop/json/resource/GDJsonResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDVideoResource.h")
#include "org/allbinary/gdevelop/json/resource/GDVideoResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDFontResource.h")
#include "org/allbinary/gdevelop/json/resource/GDFontResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDAudioResource.h")
#include "org/allbinary/gdevelop/json/resource/GDAudioResource.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/resource/GDImageResource.h")
#include "org/allbinary/gdevelop/json/resource/GDImageResource.h"
#endif


static GDResourceFactory* GDResourceFactory_instance;
JAVA_REFS_OF(GDResourceFactory, nullptr, JAVA_FIELD_OFFSET(GDResourceFactory, logUtil), JAVA_FIELD_OFFSET(GDResourceFactory, KIND), JAVA_FIELD_OFFSET(GDResourceFactory, IMAGE), JAVA_FIELD_OFFSET(GDResourceFactory, AUDIO), JAVA_FIELD_OFFSET(GDResourceFactory, ATLAS), JAVA_FIELD_OFFSET(GDResourceFactory, SPINE), JAVA_FIELD_OFFSET(GDResourceFactory, MODEL_3D), JAVA_FIELD_OFFSET(GDResourceFactory, FONT), JAVA_FIELD_OFFSET(GDResourceFactory, VIDEO), JAVA_FIELD_OFFSET(GDResourceFactory, JSON), JAVA_FIELD_OFFSET(GDResourceFactory, BITMAP_FONT), JAVA_FIELD_OFFSET(GDResourceFactory, TILE_MAP), JAVA_FIELD_OFFSET(GDResourceFactory, TILE_SET), -1);





static void GDResourceFactory_staticInitBody(void) {
    J_S(J_SET(GDResourceFactory_instance, J_X(GDResourceFactory_new())));
}

void GDResourceFactory_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.resource.GDResourceFactory", GDResourceFactory_staticInitBody);
}

void GDResourceFactory_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDResourceFactory", nullptr);
    java_register_class_name("GDResourceFactory", "org.allbinary.gdevelop.json.resource.GDResourceFactory");
    java_register_method("GDResourceFactory", "<new>", (void*) GDResourceFactory_new);
    java_register_method("GDResourceFactory", "get", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "get(String|)", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "get@2", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "create", (void*) GDResourceFactory_create);
    java_register_method("GDResourceFactory", "create(JSONObject|)", (void*) GDResourceFactory_create);
    java_register_method("GDResourceFactory", "create@2", (void*) GDResourceFactory_create);
    registered = true;
}

static void GDResourceFactory_initFields(GDResourceFactory* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->KIND, "kind"));
    J_S(J_SET(this->IMAGE, "image"));
    J_S(J_SET(this->AUDIO, "audio"));
    J_S(J_SET(this->ATLAS, "atlas"));
    J_S(J_SET(this->SPINE, "spine"));
    J_S(J_SET(this->MODEL_3D, "model3D"));
    J_S(J_SET(this->FONT, "font"));
    J_S(J_SET(this->VIDEO, "video"));
    J_S(J_SET(this->JSON, "json"));
    J_S(J_SET(this->BITMAP_FONT, "bitmapFont"));
    J_S(J_SET(this->TILE_MAP, "tilemap"));
    J_S(J_SET(this->TILE_SET, "tileset"));
}

void GDResourceFactory_init(GDResourceFactory* this) {
    GDResourceFactory_register();
    GDResourceFactory_staticInit();
    GDResourceFactory_initFields(this);
}

GDResourceFactory* GDResourceFactory_new(void) {
    GDResourceFactory* this = JAVA_NEW(GDResourceFactory);
    GDResourceFactory_init(this);
    return this;
}


GDResourceFactory* GDResourceFactory_getInstance(void) {
    GDResourceFactory_staticInit();
        return J_X(J_LS(GDResourceFactory_staticInit(), GDResourceFactory_instance));
}


const char* GDResourceFactory_get(GDResourceFactory* this, const char* kind) {
        if (J_X(java_string_equals("atlas", kind))) {
            return "atlas";
        }
        if (J_X(java_string_equals("spine", kind))) {
            return "spine";
        }
        if (J_X(java_string_equals("model3D", kind))) {
            return "model3D";
        }
        if (J_X(J_X(java_string_compareTo(kind, "image")) == 0)) {
            return "image";
        } else if (J_X(J_X(java_string_compareTo(kind, "audio")) == 0)) {
            return "audio";
        } else if (J_X(J_X(java_string_compareTo(kind, "font")) == 0)) {
            return "font";
        } else if (J_X(J_X(java_string_compareTo(kind, "video")) == 0)) {
            return "video";
        } else if (J_X(J_X(java_string_compareTo(kind, "json")) == 0)) {
            return "json";
        } else if (J_X(J_X(java_string_compareTo(kind, "tilemap")) == 0)) {
            return "tilemap";
        } else if (J_X(J_X(java_string_compareTo(kind, "tileset")) == 0)) {
            return "tileset";
        } else if (J_X(J_X(java_string_compareTo(kind, "bitmapFont")) == 0)) {
            return "bitmapFont";
        } else {
            J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, kind, this, J_F(commonStrings->CONSTRUCTOR)); }));
            java_throw(J_X(java_exception_new("RuntimeException", kind)));
        }
}


GDResource* GDResourceFactory_create(GDResourceFactory* this, JSONObject* jsonObject) {
        J_VAR(const char*, kind, J_X(((typeof(&GDResourceFactory_get)) java_virtual_method(this, "get", "get(String|)", (void*) &GDResourceFactory_get))(this, J_X(({ void* c23_receiver = (void*) (jsonObject); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, "kind"); })))));
        if (kind == "atlas" || kind == "spine" || kind == "model3D") {
            return J_X(J_X(GDResource_new(kind, jsonObject)));
        }
        if (kind == "image") {
            return J_X(J_X(GDImageResource_new(kind, jsonObject)));
        } else if (kind == "audio") {
            return J_X(J_X(GDAudioResource_new(kind, jsonObject)));
        } else if (kind == "font") {
            return J_X(J_X(GDFontResource_new(kind, jsonObject)));
        } else if (kind == "video") {
            return J_X(J_X(GDVideoResource_new(kind, jsonObject)));
        } else if (kind == "json") {
            return J_X(J_X(GDJsonResource_new(kind, jsonObject)));
        } else if (kind == "tilemap") {
            return J_X(J_X(GDJsonResource_new(kind, jsonObject)));
        } else if (kind == "tileset") {
            return J_X(J_X(GDJsonResource_new(kind, jsonObject)));
        } else if (kind == "bitmapFont") {
            return J_X(J_X(GDBitmapFontResource_new(kind, jsonObject)));
        } else {
            java_throw(J_X(java_exception_new("RuntimeException", kind)));
        }
}

