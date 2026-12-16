// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObject.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/behavior/GDBehavior.h"
#include "org/allbinary/game/layer/behavior/GDBehaviorUtil.h"
#include "org/allbinary/graphics/GPoint.h"
#include "org/allbinary/graphics/GraphicsStrings.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/graphics/opengles/OpenGLFeatureFactory.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/math/NoDecimalTrigTable.h"
#include "org/allbinary/math/PositionStrings.h"
#include "org/allbinary/string/CommonLabels.h"
#if __has_include("org/allbinary/game/layout/GDInitialVariables.h")
#include "org/allbinary/game/layout/GDInitialVariables.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseOffsetBehavior.h")
#include "org/allbinary/game/layout/BaseOffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/OffsetBehavior.h")
#include "org/allbinary/game/layout/OffsetBehavior.h"
#endif
#if __has_include("org/allbinary/game/layout/GDConfig.h")
#include "org/allbinary/game/layout/GDConfig.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObjectStrings.h")
#include "org/allbinary/game/layout/GDObjectStrings.h"
#endif
#if __has_include("org/allbinary/game/layer/behavior/GDBehaviorUtil.h")
#include "org/allbinary/game/layer/behavior/GDBehaviorUtil.h"
#endif
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif
#if __has_include("org/allbinary/string/CommonSeps.h")
#include "org/allbinary/string/CommonSeps.h"
#endif




































void GDObject_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDObject_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDObject", nullptr);
    java_register_method("GDObject", "set", (void*) GDObject_set);
    java_register_method("GDObject", "set(String|int|int|int|)", (void*) GDObject_set);
    java_register_method("GDObject", "set@5", (void*) GDObject_set);
    java_register_method("GDObject", "updateScale", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateScale(float|float|)", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateScale@3", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateSize", (void*) GDObject_updateSize);
    java_register_method("GDObject", "updateSize(int|int|)", (void*) GDObject_updateSize);
    java_register_method("GDObject", "updateSize@3", (void*) GDObject_updateSize);
    java_register_method("GDObject", "ForceAngle", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "ForceAngle()", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "ForceAngle@1", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "getAnimationFromIndex", (void*) GDObject_getAnimationFromIndex);
    java_register_method("GDObject", "getAnimationFromIndex(int|)", (void*) GDObject_getAnimationFromIndex);
    java_register_method("GDObject", "getAnimationFromIndex@2", (void*) GDObject_getAnimationFromIndex);
    java_register_method("GDObject", "getAnimation", (void*) GDObject_getAnimation);
    java_register_method("GDObject", "getAnimation(String|)", (void*) GDObject_getAnimation);
    java_register_method("GDObject", "getAnimation@2", (void*) GDObject_getAnimation);
    java_register_method("GDObject", "setAnimation", (void*) GDObject_setAnimation);
    java_register_method("GDObject", "setAnimation(String|)", (void*) GDObject_setAnimation);
    java_register_method("GDObject", "setAnimation@2", (void*) GDObject_setAnimation);
    java_register_method("GDObject", "Width", (void*) GDObject_Width);
    java_register_method("GDObject", "Width(Graphics|)", (void*) GDObject_Width);
    java_register_method("GDObject", "Width@2", (void*) GDObject_Width);
    java_register_method("GDObject", "Height", (void*) GDObject_Height);
    java_register_method("GDObject", "Height(Graphics|)", (void*) GDObject_Height);
    java_register_method("GDObject", "Height@2", (void*) GDObject_Height);
    java_register_method("GDObject", "setX", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX(double|)", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX@2_1", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX(int|)", (void*) GDObject_setX2_2);
    java_register_method("GDObject", "setX@2_2", (void*) GDObject_setX2_2);
    java_register_method("GDObject", "setY", (void*) GDObject_setY2_1);
    java_register_method("GDObject", "setY(double|)", (void*) GDObject_setY2_1);
    java_register_method("GDObject", "setY@2_1", (void*) GDObject_setY2_1);
    java_register_method("GDObject", "setY(int|)", (void*) GDObject_setY2_2);
    java_register_method("GDObject", "setY@2_2", (void*) GDObject_setY2_2);
    java_register_method("GDObject", "X", (void*) GDObject_X);
    java_register_method("GDObject", "X()", (void*) GDObject_X);
    java_register_method("GDObject", "X@1", (void*) GDObject_X);
    java_register_method("GDObject", "Y", (void*) GDObject_Y);
    java_register_method("GDObject", "Y()", (void*) GDObject_Y);
    java_register_method("GDObject", "Y@1", (void*) GDObject_Y);
    java_register_method("GDObject", "X2", (void*) GDObject_X2);
    java_register_method("GDObject", "X2()", (void*) GDObject_X2);
    java_register_method("GDObject", "X2@1", (void*) GDObject_X2);
    java_register_method("GDObject", "Y2", (void*) GDObject_Y2);
    java_register_method("GDObject", "Y2()", (void*) GDObject_Y2);
    java_register_method("GDObject", "Y2@1", (void*) GDObject_Y2);
    java_register_method("GDObject", "PointX", (void*) GDObject_PointX);
    java_register_method("GDObject", "PointX(GPoint|)", (void*) GDObject_PointX);
    java_register_method("GDObject", "PointX@2", (void*) GDObject_PointX);
    java_register_method("GDObject", "PointY", (void*) GDObject_PointY);
    java_register_method("GDObject", "PointY(GPoint|)", (void*) GDObject_PointY);
    java_register_method("GDObject", "PointY@2", (void*) GDObject_PointY);
    java_register_method("GDObject", "setAngle", (void*) GDObject_setAngle2);
    java_register_method("GDObject", "setAngle(short|)", (void*) GDObject_setAngle2);
    java_register_method("GDObject", "setAngle@2", (void*) GDObject_setAngle2);
    java_register_method("GDObject", "setAngle(short|GDGameLayer|)", (void*) GDObject_setAngle3);
    java_register_method("GDObject", "setAngle@3", (void*) GDObject_setAngle3);
    java_register_method("GDObject", "Angle", (void*) GDObject_Angle2);
    java_register_method("GDObject", "Angle(GDGameLayer|)", (void*) GDObject_Angle2);
    java_register_method("GDObject", "Angle@2", (void*) GDObject_Angle2);
    java_register_method("GDObject", "Angle()", (void*) GDObject_Angle1);
    java_register_method("GDObject", "Angle@1", (void*) GDObject_Angle1);
    java_register_method("GDObject", "Variable", (void*) GDObject_Variable2_1);
    java_register_method("GDObject", "Variable(int|)", (void*) GDObject_Variable2_1);
    java_register_method("GDObject", "Variable@2_1", (void*) GDObject_Variable2_1);
    java_register_method("GDObject", "Variable(float|)", (void*) GDObject_Variable2_2);
    java_register_method("GDObject", "Variable@2_2", (void*) GDObject_Variable2_2);
    java_register_method("GDObject", "VariableChildCount", (void*) GDObject_VariableChildCount2_1);
    java_register_method("GDObject", "VariableChildCount(int[]|)", (void*) GDObject_VariableChildCount2_1);
    java_register_method("GDObject", "VariableChildCount@2_1", (void*) GDObject_VariableChildCount2_1);
    java_register_method("GDObject", "VariableChildCount(String[]|)", (void*) GDObject_VariableChildCount2_2);
    java_register_method("GDObject", "VariableChildCount@2_2", (void*) GDObject_VariableChildCount2_2);
    java_register_method("GDObject", "ObjectName", (void*) GDObject_ObjectName);
    java_register_method("GDObject", "ObjectName()", (void*) GDObject_ObjectName);
    java_register_method("GDObject", "ObjectName@1", (void*) GDObject_ObjectName);
    java_register_method("GDObject", "reset", (void*) GDObject_reset);
    java_register_method("GDObject", "reset()", (void*) GDObject_reset);
    java_register_method("GDObject", "reset@1", (void*) GDObject_reset);
    java_register_method("GDObject", "getBehavior", (void*) GDObject_getBehavior);
    java_register_method("GDObject", "getBehavior(int|)", (void*) GDObject_getBehavior);
    java_register_method("GDObject", "getBehavior@2", (void*) GDObject_getBehavior);
    java_register_method("GDObject", "toShortString", (void*) GDObject_toShortString);
    java_register_method("GDObject", "toShortString()", (void*) GDObject_toShortString);
    java_register_method("GDObject", "toShortString@1", (void*) GDObject_toShortString);
    java_register_method("GDObject", "toString", (void*) GDObject_toString);
    java_register_method("GDObject", "toString()", (void*) GDObject_toString);
    java_register_method("GDObject", "toString@1", (void*) GDObject_toString);
}

static void GDObject_initFields(GDObject* this) {
    this->logUtil = LogUtil_getInstance();
    this->noDecimalTrigTable = NoDecimalTrigTable_getInstance();
    this->initialVariables = GDInitialVariables_getInstance();
    
    
    this->behaviorArray = ((GDBehavior**) java_array_new(sizeof(GDBehavior*), GDBehaviorUtil_getInstance()->MAX));
    this->isBehaviorEnabledArray = ((bool*) java_array_new(sizeof(bool), 10));
    this->hasBehaviorArray = ((bool*) java_array_new(sizeof(bool), 10));
    
    
    
    
    
    
    
    
    this->scaleX = 1.0f;
    this->scaleY = 1.0f;
    this->initScaleX = 1.0f;
    this->initScaleY = 1.0f;
    this->customScale = 1.0f;
    
    this->timeScale = 1.0f;
    this->opacity = 255.0f;
    this->basicColor = BasicColorFactory_getInstance()->NULL_COLOR;
    
    
    
    
    
    
    
    this->forceAngle = 0;
    this->offsetX = ({ void* c23_receiver = (void*) (GDConfig_getInstance()); ((typeof(&GDConfig_getInverseScale)) java_virtual_method(c23_receiver, "getInverseScale", "getInverseScale()", (void*) &GDConfig_getInverseScale))(c23_receiver); });
    this->offsetY = 1.00f;
}


void GDObject_init(GDObject* this, int32_t width, int32_t height, const char* name, const char* type) {
    GDObject_register();
    GDObject_staticInit();
    GDObject_initFields(this);
        this->name = name;
        this->type = type;
        ((typeof(&GDObject_updateSize)) java_virtual_method(this, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(this, width, height);
        Features* features = Features_getInstance();
        OpenGLFeatureFactory* openGLFeatureFactory = OpenGLFeatureFactory_getInstance();
        if (({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_2D_AND_3D); }) || ({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, openGLFeatureFactory->OPENGL_3D); })) {
            this->offsetBehavior = BaseOffsetBehavior_getInstance();
        } else {
            this->offsetBehavior = OffsetBehavior_getInstance();
        }
}

GDObject* GDObject_new(int32_t width, int32_t height, const char* name, const char* type) {
    GDObject* this = java_object_alloc(sizeof(GDObject), "GDObject");
    GDObject_init(this, width, height, name, type);
    return this;
}


void GDObject_set(GDObject* this, const char* unknown, int32_t x, int32_t y, int32_t zOrder) {
        this->xP = x;
        this->yP = y;
        this->zOrder = zOrder;
}


void GDObject_updateScale(GDObject* this, float scaleX, float scaleY) {
        this->initScaleX = scaleX;
        this->initScaleY = scaleY;
        ((typeof(&GDObject_updateSize)) java_virtual_method(this, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(this, ((int32_t) (((float) this->width) * scaleX)), ((int32_t) (((float) this->height) * scaleY)));
}


void GDObject_updateSize(GDObject* this, int32_t width, int32_t height) {
        this->width = width;
        this->height = height;
        this->halfWidth = width / 2;
        this->halfHeight = height / 2;
}


int32_t GDObject_ForceAngle(GDObject* this) {
        return this->forceAngle;
}


const char* GDObject_getAnimationFromIndex(GDObject* this, int32_t index) {
        return StringUtil_getInstance()->EMPTY_STRING;
}


const char* GDObject_getAnimation(GDObject* this, const char* animationName) {
        java_throw(java_exception_new("RuntimeException", ""));
}


bool GDObject_setAnimation(GDObject* this, const char* animationName) {
        return false;
}


int32_t GDObject_Width(GDObject* this, Graphics* graphicsCanBeNull) {
        return this->width;
}


int32_t GDObject_Height(GDObject* this, Graphics* graphicsCanBeNull) {
        return this->height;
}


void GDObject_setX2_1(GDObject* this, double x) {
        GDObject_setX(this, ((int32_t) x));
}


// Java overloaded method: C needs a different name
void GDObject_setX2_2(GDObject* this, int32_t x) {
        this->xP = x;
}


void GDObject_setY2_1(GDObject* this, double y) {
        GDObject_setY(this, ((int32_t) y));
}


// Java overloaded method: C needs a different name
void GDObject_setY2_2(GDObject* this, int32_t y) {
        this->yP = y;
}


int32_t GDObject_X(GDObject* this) {
        return this->xP;
}


int32_t GDObject_Y(GDObject* this) {
        return this->yP;
}


int32_t GDObject_X2(GDObject* this) {
        return this->xP + this->width;
}


int32_t GDObject_Y2(GDObject* this) {
        return this->yP + this->height;
}


int32_t GDObject_PointX(GDObject* this, GPoint* point) {
        int32_t adjustedAngle = ((int32_t) this->angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        int32_t x = ((int32_t) (({ void* c23_receiver = (void*) (this->noDecimalTrigTable); ((typeof(&NoDecimalTrigTable_cos)) java_virtual_method(c23_receiver, "cos", "cos(int|)", (void*) &NoDecimalTrigTable_cos))(c23_receiver, adjustedAngle); }) * ((int64_t) (({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) - this->halfWidth - (this->halfWidth / 2))))) / this->noDecimalTrigTable->SCALE;
        return ((int32_t) (((float) this->xP) + (((float) x) * this->offsetX) + ({ void* c23_receiver = (void*) (this->offsetBehavior); ((typeof(&BaseOffsetBehavior_PointX)) java_virtual_method(c23_receiver, "PointX", "PointX(int|)", (void*) &BaseOffsetBehavior_PointX))(c23_receiver, this->halfWidth); })));
}


int32_t GDObject_PointY(GDObject* this, GPoint* point) {
        int32_t adjustedAngle = ((int32_t) this->angleP);
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }) > this->halfWidth) {
            int32_t y = ((int32_t) (({ void* c23_receiver = (void*) (this->noDecimalTrigTable); ((typeof(&NoDecimalTrigTable_sin)) java_virtual_method(c23_receiver, "sin", "sin(int|)", (void*) &NoDecimalTrigTable_sin))(c23_receiver, adjustedAngle); }) * ((int64_t) (({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) - (this->halfHeight / 2))))) / this->noDecimalTrigTable->SCALE;
            return ((int32_t) (((float) this->yP) + (((float) y) * this->offsetY) + ({ void* c23_receiver = (void*) (this->offsetBehavior); ((typeof(&BaseOffsetBehavior_PointY)) java_virtual_method(c23_receiver, "PointY", "PointY(int|)", (void*) &BaseOffsetBehavior_PointY))(c23_receiver, this->halfHeight); })));
        } else {
            int32_t y = ((int32_t) (({ void* c23_receiver = (void*) (this->noDecimalTrigTable); ((typeof(&NoDecimalTrigTable_sin)) java_virtual_method(c23_receiver, "sin", "sin(int|)", (void*) &NoDecimalTrigTable_sin))(c23_receiver, adjustedAngle); }) * ((int64_t) (-(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }) - (this->halfHeight / 2)))))) / this->noDecimalTrigTable->SCALE;
            return ((int32_t) (((float) this->yP) + (((float) y) * this->offsetY) + ({ void* c23_receiver = (void*) (this->offsetBehavior); ((typeof(&BaseOffsetBehavior_PointY)) java_virtual_method(c23_receiver, "PointY", "PointY(int|)", (void*) &BaseOffsetBehavior_PointY))(c23_receiver, this->halfHeight); })));
        }
}


void GDObject_setAngle2(GDObject* this, int16_t angle) {
        this->angleP = angle;
}


// Java overloaded method: C needs a different name
void GDObject_setAngle3(GDObject* this, int16_t angle, GDGameLayer* gameLayer) {
        this->updateSinceSetAngle = false;
        int16_t adjustedAngle = angle;
        while (((int32_t) adjustedAngle) > 359) {
            adjustedAngle = ((int16_t) (adjustedAngle - 360));
        }
        while (((int32_t) adjustedAngle) < 0) {
            adjustedAngle = ((int16_t) (adjustedAngle + 360));
        }
        this->angleP = adjustedAngle;
        ({ void* c23_receiver = (void*) (gameLayer); ((typeof(&GDGameLayer_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(short|)", (void*) &GDGameLayer_setRotation))(c23_receiver, adjustedAngle); });
}


int16_t GDObject_Angle2(GDObject* this, GDGameLayer* gameLayer) {
        return this->angleP;
}


// Java overloaded method: C needs a different name
int16_t GDObject_Angle1(GDObject* this) {
        return this->angleP;
}


int32_t GDObject_Variable2_1(GDObject* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
float GDObject_Variable2_2(GDObject* this, float value) {
        return value;
}


int32_t GDObject_VariableChildCount2_1(GDObject* this, int32_t* array) {
        return java_array_length(array);
}


// Java overloaded method: C needs a different name
int32_t GDObject_VariableChildCount2_2(GDObject* this, const char** array) {
        return java_array_length(array);
}


const char* GDObject_ObjectName(GDObject* this) {
        return this->name;
}


void GDObject_reset(GDObject* this) {
}


GDBehavior* GDObject_getBehavior(GDObject* this, int32_t index) {
        return ((GDBehavior*) this->behaviorArray[index]);
}


const char* GDObject_toShortString(GDObject* this) {
        CommonSeps* commonSeps = CommonSeps_getInstance();
        GDObjectStrings* gdObjectStrings = GDObjectStrings_getInstance();
        PositionStrings* positionStrings = PositionStrings_getInstance();
        CommonLabels* commonLabels = CommonLabels_getInstance();
        StringMaker* stringBuilder = StringMaker_new();
        return java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, gdObjectStrings->GDOBJECT); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->COLON); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->name); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, positionStrings->X_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->xP); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, positionStrings->Y_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->yP); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->WIDTH_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->width); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->HEIGHT_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->height); }));
}


const char* GDObject_toString(GDObject* this) {
        CommonSeps* commonSeps = CommonSeps_getInstance();
        GraphicsStrings* graphicsStrings = GraphicsStrings_getInstance();
        PositionStrings* positionStrings = PositionStrings_getInstance();
        CommonLabels* commonLabels = CommonLabels_getInstance();
        GDObjectStrings* gdObjectStrings = GDObjectStrings_getInstance();
        StringMaker* stringBuilder = StringMaker_new();
        return java_string_of(({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, gdObjectStrings->GDOBJECT); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, CommonSeps_getInstance()->COLON); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, this->name); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, java_object_hashCode(this)); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, positionStrings->X_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->xP); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, positionStrings->Y_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->yP); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, positionStrings->Z_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->zOrder); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->WIDTH_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->width); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->HEIGHT_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->height); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->WIDTH_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->halfWidth); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonLabels->HEIGHT_LABEL); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->halfHeight); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, graphicsStrings->ANIMATION); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->animation); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, graphicsStrings->ANGLE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((int32_t) this->angleP)); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, graphicsStrings->MOVEMENT_ANGLE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); })); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, this->movement_angle); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, graphicsStrings->ROTATION); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); })); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, this->rotationP); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->SPACE); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, graphicsStrings->OPACITY); })); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, commonSeps->COLON); })); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, this->opacity); }));
}

