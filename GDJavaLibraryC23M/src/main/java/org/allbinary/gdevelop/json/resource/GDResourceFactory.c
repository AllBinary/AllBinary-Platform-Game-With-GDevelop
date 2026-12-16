// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/resource/GDResourceFactory.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/json/JSONObject.h"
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
#if __has_include("org/allbinary/gdevelop/json/resource/GDResource.h")
#include "org/allbinary/gdevelop/json/resource/GDResource.h"
#endif


static GDResourceFactory* GDResourceFactory_instance;




void GDResourceFactory_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDResourceFactory_instance = GDResourceFactory_new();
}

void GDResourceFactory_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDResourceFactory", nullptr);
    java_register_method("GDResourceFactory", "<new>", (void*) GDResourceFactory_new);
    java_register_method("GDResourceFactory", "get", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "get(String|)", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "get@2", (void*) GDResourceFactory_get);
    java_register_method("GDResourceFactory", "create", (void*) GDResourceFactory_create);
    java_register_method("GDResourceFactory", "create(JSONObject|)", (void*) GDResourceFactory_create);
    java_register_method("GDResourceFactory", "create@2", (void*) GDResourceFactory_create);
}

static void GDResourceFactory_initFields(GDResourceFactory* this) {
    this->logUtil = LogUtil_getInstance();
    this->KIND = "kind";
    this->IMAGE = "image";
    this->AUDIO = "audio";
    this->FONT = "font";
    this->VIDEO = "video";
    this->JSON = "json";
    this->BITMAP_FONT = "bitmapFont";
    this->TILE_MAP = "tilemap";
    this->TILE_SET = "tileset";
}

void GDResourceFactory_init(GDResourceFactory* this) {
    GDResourceFactory_register();
    GDResourceFactory_staticInit();
    GDResourceFactory_initFields(this);
}

GDResourceFactory* GDResourceFactory_new(void) {
    GDResourceFactory* this = java_object_alloc(sizeof(GDResourceFactory), "GDResourceFactory");
    GDResourceFactory_init(this);
    return this;
}


GDResourceFactory* GDResourceFactory_getInstance(void) {
    GDResourceFactory_staticInit();
        return (GDResourceFactory_staticInit(), GDResourceFactory_instance);
}


const char* GDResourceFactory_get(GDResourceFactory* this, const char* kind) {
        if (strcmp(kind, this->IMAGE) == 0) {
            return this->IMAGE;
        } else if (strcmp(kind, this->AUDIO) == 0) {
            return this->AUDIO;
        } else if (strcmp(kind, this->FONT) == 0) {
            return this->FONT;
        } else if (strcmp(kind, this->VIDEO) == 0) {
            return this->VIDEO;
        } else if (strcmp(kind, this->JSON) == 0) {
            return this->JSON;
        } else if (strcmp(kind, this->TILE_MAP) == 0) {
            return this->TILE_MAP;
        } else if (strcmp(kind, this->TILE_SET) == 0) {
            return this->TILE_SET;
        } else if (strcmp(kind, this->BITMAP_FONT) == 0) {
            return this->BITMAP_FONT;
        } else {
            CommonStrings* commonStrings = CommonStrings_getInstance();
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, kind, this, commonStrings->CONSTRUCTOR); });
            java_throw(java_exception_new("RuntimeException", kind));
        }
}


GDResource* GDResourceFactory_create(GDResourceFactory* this, JSONObject* jsonObject) {
        const char* kind = ((typeof(&GDResourceFactory_get)) java_virtual_method(this, "get", "get(String|)", (void*) &GDResourceFactory_get))(this, JSONObject_getString(jsonObject, this->KIND));
        if (kind == this->IMAGE) {
            return GDImageResource_new(kind, jsonObject);
        } else if (kind == this->AUDIO) {
            return GDAudioResource_new(kind, jsonObject);
        } else if (kind == this->FONT) {
            return GDFontResource_new(kind, jsonObject);
        } else if (kind == this->VIDEO) {
            return GDVideoResource_new(kind, jsonObject);
        } else if (kind == this->JSON) {
            return GDJsonResource_new(kind, jsonObject);
        } else if (kind == this->TILE_MAP) {
            return GDJsonResource_new(kind, jsonObject);
        } else if (kind == this->TILE_SET) {
            return GDJsonResource_new(kind, jsonObject);
        } else if (kind == this->BITMAP_FONT) {
            return GDBitmapFontResource_new(kind, jsonObject);
        } else {
            java_throw(java_exception_new("RuntimeException", kind));
        }
}

