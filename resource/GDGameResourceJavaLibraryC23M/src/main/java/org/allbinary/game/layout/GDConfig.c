// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDConfig.h"
#include "org/allbinary/AndroidUtil.h"
#include "org/allbinary/J2MEUtil.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/layer/SWTUtil.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"


static GDConfig* GDConfig_instance;
JAVA_REFS_OF(GDConfig, nullptr, JAVA_FIELD_OFFSET(GDConfig, fingerControls), JAVA_FIELD_OFFSET(GDConfig, exactText), -1);














static void GDConfig_staticInitBody(void) {
    J_S(J_SET(GDConfig_instance, J_X(GDConfig_new())));
}

void GDConfig_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDConfig", GDConfig_staticInitBody);
}

void GDConfig_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDConfig", nullptr);
    java_register_class_name("GDConfig", "org.allbinary.game.layout.GDConfig");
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
    java_register_method("GDConfig", "setFingerControls", (void*) GDConfig_setFingerControls);
    java_register_method("GDConfig", "setFingerControls(boolean|)", (void*) GDConfig_setFingerControls);
    java_register_method("GDConfig", "setFingerControls@2", (void*) GDConfig_setFingerControls);
    java_register_method("GDConfig", "isFingerControls", (void*) GDConfig_isFingerControls);
    java_register_method("GDConfig", "isFingerControls()", (void*) GDConfig_isFingerControls);
    java_register_method("GDConfig", "isFingerControls@1", (void*) GDConfig_isFingerControls);
    java_register_method("GDConfig", "setExactText", (void*) GDConfig_setExactText);
    java_register_method("GDConfig", "setExactText(boolean|)", (void*) GDConfig_setExactText);
    java_register_method("GDConfig", "setExactText@2", (void*) GDConfig_setExactText);
    java_register_method("GDConfig", "getTextScale", (void*) GDConfig_getTextScale);
    java_register_method("GDConfig", "getTextScale(float|)", (void*) GDConfig_getTextScale);
    java_register_method("GDConfig", "getTextScale@2", (void*) GDConfig_getTextScale);
    java_register_method("GDConfig", "getScaleThreed", (void*) GDConfig_getScaleThreed);
    java_register_method("GDConfig", "getScaleThreed(float|)", (void*) GDConfig_getScaleThreed);
    java_register_method("GDConfig", "getScaleThreed@2", (void*) GDConfig_getScaleThreed);
    registered = true;
}

static void GDConfig_initFields(GDConfig* this) {
    
    
}

void GDConfig_init(GDConfig* this) {
    GDConfig_register();
    GDConfig_staticInit();
    GDConfig_initFields(this);
}

GDConfig* GDConfig_new(void) {
    GDConfig* this = JAVA_NEW(GDConfig);
    GDConfig_init(this);
    return this;
}


GDConfig* GDConfig_getInstance(void) {
    GDConfig_staticInit();
        return J_X(J_LS(GDConfig_staticInit(), GDConfig_instance));
}


float GDConfig_getScale(GDConfig* this) {
        if (J_X(AndroidUtil_isAndroid())) {
            return 0.75f;
        } else {
            return 1.0f;
        }
}


float GDConfig_getScale2(GDConfig* this) {
        if (J_X(AndroidUtil_isAndroid())) {
            return 0.75f;
        } else {
            return 2.0f;
        }
}


float GDConfig_getInverseScale(GDConfig* this) {
        if (J_X(AndroidUtil_isAndroid())) {
            return 1.0f;
        } else {
            return 0.75f;
        }
}


int32_t GDConfig_getScaleHack(GDConfig* this) {
        if (J_X(J_LS(SWTUtil_staticInit(), SWTUtil_isSWT) || J_X(AndroidUtil_isAndroid()))) {
            return 2;
        } else {
            return 3;
        }
}


float GDConfig_getFontScale(GDConfig* this, float fontSize) {
        if (J_X(AndroidUtil_isAndroid())) {
            return fontSize;
        } else {
            return fontSize / 2.0f;
        }
}


float GDConfig_getGameScale(GDConfig* this, float androidScale, float htmlScale, float j2seScale) {
        if (J_X(AndroidUtil_isAndroid())) {
            return androidScale;
        } else {
            if (J_X(J2MEUtil_isHTML())) {
                return htmlScale;
            } else {
                return j2seScale;
            }
        }
}


void GDConfig_setFingerControls(GDConfig* this, bool fingerControls) {
        J_S(J_SET(this->fingerControls, fingerControls));
}


bool GDConfig_isFingerControls(GDConfig* this) {
        return J_X(J_F(this->fingerControls));
}


void GDConfig_setExactText(GDConfig* this, bool exactText) {
        J_S(J_SET(this->exactText, exactText));
}


float GDConfig_getTextScale(GDConfig* this, float layoutScale) {
        return J_X(J_X((J_F(this->exactText) ? 1.0f : J_X(((typeof(&GDConfig_getScaleThreed)) java_virtual_method(this, "getScaleThreed", "getScaleThreed(float|)", (void*) &GDConfig_getScaleThreed))(this, layoutScale)))));
}


float GDConfig_getScaleThreed(GDConfig* this, float layoutScale) {
        J_VAR(Features*, features, J_X(Features_getInstance()));
        J_VAR(OpenGLFeatureFactory*, openGLFeatureFactory, J_X(OpenGLFeatureFactory_getInstance()));
        bool isThreed = false;
        if (J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_2D_AND_3D)); })) || J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_3D)); })))) {
            isThreed = true;
        }
        if (J_X(J_X(AndroidUtil_isAndroid()) && isThreed)) {
            return layoutScale;
        } else {
            return 1.0f;
        }
}

