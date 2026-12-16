// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDConfig.h"
#include "org/allbinary/AndroidUtil.h"
#include "org/allbinary/J2MEUtil.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/layer/SWTUtil.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"


static GDConfig* GDConfig_instance;









void GDConfig_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDConfig_instance = GDConfig_new();
}

void GDConfig_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDConfig", nullptr);
    java_register_method("GDConfig", "<new>", (void*) GDConfig_new);
    java_register_method("GDConfig", "getScale", (void*) GDConfig_getScale);
    java_register_method("GDConfig", "getScale()", (void*) GDConfig_getScale);
    java_register_method("GDConfig", "getScale@1", (void*) GDConfig_getScale);
    java_register_method("GDConfig", "getScale2", (void*) GDConfig_getScale2);
    java_register_method("GDConfig", "getScale2()", (void*) GDConfig_getScale2);
    java_register_method("GDConfig", "getScale2@1", (void*) GDConfig_getScale2);
    java_register_method("GDConfig", "getInverseScale", (void*) GDConfig_getInverseScale);
    java_register_method("GDConfig", "getInverseScale()", (void*) GDConfig_getInverseScale);
    java_register_method("GDConfig", "getInverseScale@1", (void*) GDConfig_getInverseScale);
    java_register_method("GDConfig", "getScaleHack", (void*) GDConfig_getScaleHack);
    java_register_method("GDConfig", "getScaleHack()", (void*) GDConfig_getScaleHack);
    java_register_method("GDConfig", "getScaleHack@1", (void*) GDConfig_getScaleHack);
    java_register_method("GDConfig", "getFontScale", (void*) GDConfig_getFontScale);
    java_register_method("GDConfig", "getFontScale(float|)", (void*) GDConfig_getFontScale);
    java_register_method("GDConfig", "getFontScale@2", (void*) GDConfig_getFontScale);
    java_register_method("GDConfig", "getGameScale", (void*) GDConfig_getGameScale);
    java_register_method("GDConfig", "getGameScale(float|float|float|)", (void*) GDConfig_getGameScale);
    java_register_method("GDConfig", "getGameScale@4", (void*) GDConfig_getGameScale);
    java_register_method("GDConfig", "getScaleThreed", (void*) GDConfig_getScaleThreed);
    java_register_method("GDConfig", "getScaleThreed(float|)", (void*) GDConfig_getScaleThreed);
    java_register_method("GDConfig", "getScaleThreed@2", (void*) GDConfig_getScaleThreed);
}

void GDConfig_init(GDConfig* this) {
    GDConfig_register();
    GDConfig_staticInit();
}

GDConfig* GDConfig_new(void) {
    GDConfig* this = java_object_alloc(sizeof(GDConfig), "GDConfig");
    GDConfig_init(this);
    return this;
}


GDConfig* GDConfig_getInstance(void) {
    GDConfig_staticInit();
        return (GDConfig_staticInit(), GDConfig_instance);
}


float GDConfig_getScale(GDConfig* this) {
        if (AndroidUtil_isAndroid()) {
            return 0.75f;
        } else {
            return 1.0f;
        }
}


float GDConfig_getScale2(GDConfig* this) {
        if (AndroidUtil_isAndroid()) {
            return 0.75f;
        } else {
            return 2.0f;
        }
}


float GDConfig_getInverseScale(GDConfig* this) {
        if (AndroidUtil_isAndroid()) {
            return 1.0f;
        } else {
            return 0.75f;
        }
}


int32_t GDConfig_getScaleHack(GDConfig* this) {
        if ((SWTUtil_staticInit(), SWTUtil_isSWT) || AndroidUtil_isAndroid()) {
            return 2;
        } else {
            return 3;
        }
}


float GDConfig_getFontScale(GDConfig* this, float fontSize) {
        if (AndroidUtil_isAndroid()) {
            return fontSize;
        } else {
            return fontSize / 2.0f;
        }
}


float GDConfig_getGameScale(GDConfig* this, float androidScale, float htmlScale, float j2seScale) {
        if (AndroidUtil_isAndroid()) {
            return androidScale;
        } else {
            if (J2MEUtil_isHTML()) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
}


float GDConfig_getScaleThreed(GDConfig* this, float layoutScale) {
        Features* features = Features_getInstance();
        OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        bool isThreed = false;
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_2D_AND_3D); }) || ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_3D); })) {
            isThreed = true;
        }
        if (AndroidUtil_isAndroid() && isThreed) {
            return layoutScale;
        } else {
            return 1.0f;
        }
}

