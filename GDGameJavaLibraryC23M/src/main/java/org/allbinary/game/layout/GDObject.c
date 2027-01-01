// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDObject.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/game/configuration/feature/Features.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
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
#if __has_include("org/allbinary/game/layout/GDVideoTimeline.h")
#include "org/allbinary/game/layout/GDVideoTimeline.h"
#endif
#if __has_include("org/allbinary/game/layout/GDTurret.h")
#include "org/allbinary/game/layout/GDTurret.h"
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


GDWorldImage** GDObject_NO_SHARED_FRAME;
static GDTurret** GDObject_NO_TURRETS;
static double** GDObject_NO_PARTS;
static double*** GDObject_NO_ANIMATION_PARTS;
JAVA_REFS_OF(GDObject, nullptr, JAVA_FIELD_OFFSET(GDObject, logUtil), JAVA_FIELD_OFFSET(GDObject, noDecimalTrigTable), JAVA_FIELD_OFFSET(GDObject, initialVariables), JAVA_FIELD_OFFSET(GDObject, name), JAVA_FIELD_OFFSET(GDObject, type), JAVA_FIELD_OFFSET(GDObject, behaviorArray), JAVA_FIELD_OFFSET(GDObject, isBehaviorEnabledArray), JAVA_FIELD_OFFSET(GDObject, hasBehaviorArray), JAVA_FIELD_OFFSET(GDObject, offsetBehavior), JAVA_FIELD_OFFSET(GDObject, xP), JAVA_FIELD_OFFSET(GDObject, yP), JAVA_FIELD_OFFSET(GDObject, zOrder), JAVA_FIELD_OFFSET(GDObject, placementDepthBase), JAVA_FIELD_OFFSET(GDObject, gdLayerName), JAVA_FIELD_OFFSET(GDObject, sharedFrame), JAVA_FIELD_OFFSET(GDObject, rotationP), JAVA_FIELD_OFFSET(GDObject, rotationZP), JAVA_FIELD_OFFSET(GDObject, angleP), JAVA_FIELD_OFFSET(GDObject, movement_angle), JAVA_FIELD_OFFSET(GDObject, scaleX), JAVA_FIELD_OFFSET(GDObject, scaleY), JAVA_FIELD_OFFSET(GDObject, initScaleX), JAVA_FIELD_OFFSET(GDObject, initScaleY), JAVA_FIELD_OFFSET(GDObject, customScale), JAVA_FIELD_OFFSET(GDObject, maskAnchorX), JAVA_FIELD_OFFSET(GDObject, maskAnchorY), JAVA_FIELD_OFFSET(GDObject, animation), JAVA_FIELD_OFFSET(GDObject, video), JAVA_FIELD_OFFSET(GDObject, turrets), JAVA_FIELD_OFFSET(GDObject, timeScale), JAVA_FIELD_OFFSET(GDObject, animationMixingDuration), JAVA_FIELD_OFFSET(GDObject, opacity), JAVA_FIELD_OFFSET(GDObject, basicColor), JAVA_FIELD_OFFSET(GDObject, widthAtInitialScale), JAVA_FIELD_OFFSET(GDObject, heightAtInitialScale), JAVA_FIELD_OFFSET(GDObject, width), JAVA_FIELD_OFFSET(GDObject, height), JAVA_FIELD_OFFSET(GDObject, halfWidth), JAVA_FIELD_OFFSET(GDObject, halfHeight), JAVA_FIELD_OFFSET(GDObject, updateSinceSetAngle), JAVA_FIELD_OFFSET(GDObject, forceAngle), JAVA_FIELD_OFFSET(GDObject, remainderX), JAVA_FIELD_OFFSET(GDObject, remainderY), JAVA_FIELD_OFFSET(GDObject, centeredParts), JAVA_FIELD_OFFSET(GDObject, animationParts), JAVA_FIELD_OFFSET(GDObject, orbitSurface), JAVA_FIELD_OFFSET(GDObject, boxOriginX), JAVA_FIELD_OFFSET(GDObject, boxOriginY), JAVA_FIELD_OFFSET(GDObject, centerAtOrigin), JAVA_FIELD_OFFSET(GDObject, offsetX), JAVA_FIELD_OFFSET(GDObject, offsetY), -1);

































































static void GDObject_staticInitBody(void) {
    J_S(J_SET(GDObject_NO_SHARED_FRAME, J_X(JAVA_ARRAY_NEW(GDWorldImage*, 0))));
    J_S(J_SET(GDObject_NO_TURRETS, J_X(JAVA_ARRAY_NEW(GDTurret*, 0))));
    J_S(J_SET(GDObject_NO_PARTS, J_X(JAVA_ARRAY_NEW(double*, 0))));
    J_S(J_SET(GDObject_NO_ANIMATION_PARTS, J_X(JAVA_ARRAY_NEW(double**, 0))));
}

void GDObject_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDObject", GDObject_staticInitBody);
}

void GDObject_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDObject", nullptr);
    java_register_class_name("GDObject", "org.allbinary.game.layout.GDObject");
    java_register_method("GDObject", "configureTurret", (void*) GDObject_configureTurret);
    java_register_method("GDObject", "configureTurret(String|double|double|double|double|double|boolean|)", (void*) GDObject_configureTurret);
    java_register_method("GDObject", "configureTurret@8", (void*) GDObject_configureTurret);
    java_register_method("GDObject", "turret", (void*) GDObject_turret);
    java_register_method("GDObject", "turret(String|)", (void*) GDObject_turret);
    java_register_method("GDObject", "turret@2", (void*) GDObject_turret);
    java_register_method("GDObject", "configureClip", (void*) GDObject_configureClip);
    java_register_method("GDObject", "configureClip(int|int|double|boolean|double|)", (void*) GDObject_configureClip);
    java_register_method("GDObject", "configureClip@6", (void*) GDObject_configureClip);
    java_register_method("GDObject", "set", (void*) GDObject_set5_1);
    java_register_method("GDObject", "set(String|double|double|int|)", (void*) GDObject_set5_1);
    java_register_method("GDObject", "set@5_1", (void*) GDObject_set5_1);
    java_register_method("GDObject", "set(String|int|int|int|)", (void*) GDObject_set5_2);
    java_register_method("GDObject", "set@5_2", (void*) GDObject_set5_2);
    java_register_method("GDObject", "updateScale", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateScale(float|float|)", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateScale@3", (void*) GDObject_updateScale);
    java_register_method("GDObject", "updateSize", (void*) GDObject_updateSize);
    java_register_method("GDObject", "updateSize(int|int|)", (void*) GDObject_updateSize);
    java_register_method("GDObject", "updateSize@3", (void*) GDObject_updateSize);
    java_register_method("GDObject", "hasEffect", (void*) GDObject_hasEffect);
    java_register_method("GDObject", "hasEffect(String|)", (void*) GDObject_hasEffect);
    java_register_method("GDObject", "hasEffect@2", (void*) GDObject_hasEffect);
    java_register_method("GDObject", "usesMultipleDirections", (void*) GDObject_usesMultipleDirections);
    java_register_method("GDObject", "usesMultipleDirections()", (void*) GDObject_usesMultipleDirections);
    java_register_method("GDObject", "usesMultipleDirections@1", (void*) GDObject_usesMultipleDirections);
    java_register_method("GDObject", "Direction", (void*) GDObject_Direction);
    java_register_method("GDObject", "Direction()", (void*) GDObject_Direction);
    java_register_method("GDObject", "Direction@1", (void*) GDObject_Direction);
    java_register_method("GDObject", "Animation", (void*) GDObject_Animation);
    java_register_method("GDObject", "Animation()", (void*) GDObject_Animation);
    java_register_method("GDObject", "Animation@1", (void*) GDObject_Animation);
    java_register_method("GDObject", "directionOrAngle", (void*) GDObject_directionOrAngle);
    java_register_method("GDObject", "directionOrAngle()", (void*) GDObject_directionOrAngle);
    java_register_method("GDObject", "directionOrAngle@1", (void*) GDObject_directionOrAngle);
    java_register_method("GDObject", "ForceAngle", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "ForceAngle()", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "ForceAngle@1", (void*) GDObject_ForceAngle);
    java_register_method("GDObject", "animationFrameCount", (void*) GDObject_animationFrameCount);
    java_register_method("GDObject", "animationFrameCount()", (void*) GDObject_animationFrameCount);
    java_register_method("GDObject", "animationFrameCount@1", (void*) GDObject_animationFrameCount);
    java_register_method("GDObject", "setAnimationByIndex", (void*) GDObject_setAnimationByIndex);
    java_register_method("GDObject", "setAnimationByIndex(int|)", (void*) GDObject_setAnimationByIndex);
    java_register_method("GDObject", "setAnimationByIndex@2", (void*) GDObject_setAnimationByIndex);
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
    java_register_method("GDObject", "addX", (void*) GDObject_addX);
    java_register_method("GDObject", "addX(double|)", (void*) GDObject_addX);
    java_register_method("GDObject", "addX@2", (void*) GDObject_addX);
    java_register_method("GDObject", "setX", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX(double|)", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX@2_1", (void*) GDObject_setX2_1);
    java_register_method("GDObject", "setX(int|)", (void*) GDObject_setX2_2);
    java_register_method("GDObject", "setX@2_2", (void*) GDObject_setX2_2);
    java_register_method("GDObject", "addY", (void*) GDObject_addY);
    java_register_method("GDObject", "addY(double|)", (void*) GDObject_addY);
    java_register_method("GDObject", "addY@2", (void*) GDObject_addY);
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
    java_register_method("GDObject", "AngleToObject", (void*) GDObject_AngleToObject);
    java_register_method("GDObject", "AngleToObject(GDObject|)", (void*) GDObject_AngleToObject);
    java_register_method("GDObject", "AngleToObject@2", (void*) GDObject_AngleToObject);
    java_register_method("GDObject", "AngleToPosition", (void*) GDObject_AngleToPosition);
    java_register_method("GDObject", "AngleToPosition(int|int|)", (void*) GDObject_AngleToPosition);
    java_register_method("GDObject", "AngleToPosition@3", (void*) GDObject_AngleToPosition);
    java_register_method("GDObject", "BoundingBoxLeft", (void*) GDObject_BoundingBoxLeft);
    java_register_method("GDObject", "BoundingBoxLeft()", (void*) GDObject_BoundingBoxLeft);
    java_register_method("GDObject", "BoundingBoxLeft@1", (void*) GDObject_BoundingBoxLeft);
    java_register_method("GDObject", "BoundingBoxBottom", (void*) GDObject_BoundingBoxBottom);
    java_register_method("GDObject", "BoundingBoxBottom()", (void*) GDObject_BoundingBoxBottom);
    java_register_method("GDObject", "BoundingBoxBottom@1", (void*) GDObject_BoundingBoxBottom);
    java_register_method("GDObject", "BoundingBoxTop", (void*) GDObject_BoundingBoxTop);
    java_register_method("GDObject", "BoundingBoxTop()", (void*) GDObject_BoundingBoxTop);
    java_register_method("GDObject", "BoundingBoxTop@1", (void*) GDObject_BoundingBoxTop);
    java_register_method("GDObject", "XFromAngleAndDistance", (void*) GDObject_XFromAngleAndDistance);
    java_register_method("GDObject", "XFromAngleAndDistance(double|double|)", (void*) GDObject_XFromAngleAndDistance);
    java_register_method("GDObject", "XFromAngleAndDistance@3", (void*) GDObject_XFromAngleAndDistance);
    java_register_method("GDObject", "YFromAngleAndDistance", (void*) GDObject_YFromAngleAndDistance);
    java_register_method("GDObject", "YFromAngleAndDistance(double|double|)", (void*) GDObject_YFromAngleAndDistance);
    java_register_method("GDObject", "YFromAngleAndDistance@3", (void*) GDObject_YFromAngleAndDistance);
    java_register_method("GDObject", "BoundingBoxCenterX", (void*) GDObject_BoundingBoxCenterX);
    java_register_method("GDObject", "BoundingBoxCenterX()", (void*) GDObject_BoundingBoxCenterX);
    java_register_method("GDObject", "BoundingBoxCenterX@1", (void*) GDObject_BoundingBoxCenterX);
    java_register_method("GDObject", "BoundingBoxCenterY", (void*) GDObject_BoundingBoxCenterY);
    java_register_method("GDObject", "BoundingBoxCenterY()", (void*) GDObject_BoundingBoxCenterY);
    java_register_method("GDObject", "BoundingBoxCenterY@1", (void*) GDObject_BoundingBoxCenterY);
    java_register_method("GDObject", "BoundingBoxRight", (void*) GDObject_BoundingBoxRight);
    java_register_method("GDObject", "BoundingBoxRight()", (void*) GDObject_BoundingBoxRight);
    java_register_method("GDObject", "BoundingBoxRight@1", (void*) GDObject_BoundingBoxRight);
    java_register_method("GDObject", "ScaleX", (void*) GDObject_ScaleX);
    java_register_method("GDObject", "ScaleX()", (void*) GDObject_ScaleX);
    java_register_method("GDObject", "ScaleX@1", (void*) GDObject_ScaleX);
    java_register_method("GDObject", "ScaleY", (void*) GDObject_ScaleY);
    java_register_method("GDObject", "ScaleY()", (void*) GDObject_ScaleY);
    java_register_method("GDObject", "ScaleY@1", (void*) GDObject_ScaleY);
    java_register_method("GDObject", "collisionParts", (void*) GDObject_collisionParts);
    java_register_method("GDObject", "collisionParts()", (void*) GDObject_collisionParts);
    java_register_method("GDObject", "collisionParts@1", (void*) GDObject_collisionParts);
    java_register_method("GDObject", "intersectsCenteredParts", (void*) GDObject_intersectsCenteredParts);
    java_register_method("GDObject", "intersectsCenteredParts(GDObject|)", (void*) GDObject_intersectsCenteredParts);
    java_register_method("GDObject", "intersectsCenteredParts@2", (void*) GDObject_intersectsCenteredParts);
    java_register_method("GDObject", "rotateAboutOrigin", (void*) GDObject_rotateAboutOrigin);
    java_register_method("GDObject", "rotateAboutOrigin(double|double|)", (void*) GDObject_rotateAboutOrigin);
    java_register_method("GDObject", "rotateAboutOrigin@3", (void*) GDObject_rotateAboutOrigin);
    java_register_method("GDObject", "CenterX", (void*) GDObject_CenterX);
    java_register_method("GDObject", "CenterX()", (void*) GDObject_CenterX);
    java_register_method("GDObject", "CenterX@1", (void*) GDObject_CenterX);
    java_register_method("GDObject", "CenterY", (void*) GDObject_CenterY);
    java_register_method("GDObject", "CenterY()", (void*) GDObject_CenterY);
    java_register_method("GDObject", "CenterY@1", (void*) GDObject_CenterY);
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
    registered = true;
}

static void GDObject_initFields(GDObject* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->noDecimalTrigTable, J_X(NoDecimalTrigTable_getInstance())));
    J_S(J_SET(this->initialVariables, J_X(GDInitialVariables_getInstance())));
    
    
    J_S(J_SET(this->behaviorArray, J_X(JAVA_ARRAY_NEW(GDBehavior*, J_L(J_X(GDBehaviorUtil_getInstance())->MAX)))));
    J_S(J_SET(this->isBehaviorEnabledArray, J_X(JAVA_ARRAY_NEW(bool, 10))));
    J_S(J_SET(this->hasBehaviorArray, J_X(JAVA_ARRAY_NEW(bool, 10))));
    
    
    
    
    
    J_S(J_SET(this->gdLayerName, ""));
    J_S(J_SET(this->sharedFrame, J_LS(GDObject_staticInit(), GDObject_NO_SHARED_FRAME)));
    
    
    
    
    J_S(J_SET(this->scaleX, 1.0f));
    J_S(J_SET(this->scaleY, 1.0f));
    J_S(J_SET(this->initScaleX, 1.0f));
    J_S(J_SET(this->initScaleY, 1.0f));
    J_S(J_SET(this->customScale, 1.0f));
    
    
    
    J_S(J_SET(this->video, J_LS(GDVideoTimeline_staticInit(), GDVideoTimeline_EMPTY)));
    J_S(J_SET(this->turrets, J_LS(GDObject_staticInit(), GDObject_NO_TURRETS)));
    J_S(J_SET(this->timeScale, 1.0f));
    
    J_S(J_SET(this->opacity, 255.0f));
    J_S(J_SET(this->basicColor, J_L(J_X(BasicColorFactory_getInstance())->NULL_COLOR)));
    
    
    
    
    
    
    
    J_S(J_SET(this->forceAngle, 0));
    
    
    J_S(J_SET(this->centeredParts, J_LS(GDObject_staticInit(), GDObject_NO_PARTS)));
    J_S(J_SET(this->animationParts, J_LS(GDObject_staticInit(), GDObject_NO_ANIMATION_PARTS)));
    
    
    
    
    J_S(J_SET(this->offsetX, J_X(({ void* c23_receiver = (void*) (J_X(GDConfig_getInstance())); ((typeof(&GDConfig_getInverseScale)) java_virtual_method(c23_receiver, "getInverseScale", "getInverseScale()", (void*) &GDConfig_getInverseScale))(c23_receiver); }))));
    J_S(J_SET(this->offsetY, 1.00f));
}


void GDObject_configureTurret(GDObject* this, const char* name, double minimum, double maximum, double speedMax, double acceleration, double deceleration, bool rotate) {
        J_VAR(GDTurret**, configured, J_X(JAVA_ARRAY_NEW(GDTurret*, J_X(J_X(java_array_length(J_F(this->turrets))) + 1))));
        J_S(java_array_copy(J_F(this->turrets), 0, configured, 0, J_X(java_array_length(J_F(this->turrets)))));
        J_S(({ auto jo1 = J_X(J_X(java_array_length(J_F(this->turrets)))); J_SET((*JAVA_AT(configured, jo1)), J_X(GDTurret_new(name, minimum, maximum, speedMax, acceleration, deceleration, rotate))); }));
        J_S(J_SET(this->turrets, configured));
}


GDTurret* GDObject_turret(GDObject* this, const char* name) {
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->turrets)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDTurret*, turret, java_iterator_7 == nullptr ? J_F(((GDTurret**) java_iterable_7)[java_index_7]) : (GDTurret*) java_iterator_next(java_iterator_7));
            if (J_X(java_object_equals(J_F(turret->name), JAVA_BOX(name)))) {
                return J_X(turret);
            }
            }
        }
        java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unknown turret ", name)))));
}


void GDObject_configureClip(GDObject* this, int32_t frames, int32_t strip, double rate, bool loop, double volume) {
        J_S(J_SET(this->video, J_X(GDVideoTimeline_new(frames, strip, rate, loop, volume))));
}


void GDObject_init(GDObject* this, int32_t width, int32_t height, const char* name, const char* type) {
    GDObject_register();
    GDObject_staticInit();
    GDObject_initFields(this);
        J_S(J_SET(this->name, name));
        J_S(J_SET(this->type, type));
        J_S(((typeof(&GDObject_updateSize)) java_virtual_method(this, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(this, width, height));
        J_VAR(Features*, features, J_X(Features_getInstance()));
        J_VAR(OpenGLFeatureFactory*, openGLFeatureFactory, J_X(OpenGLFeatureFactory_getInstance()));
        if (J_X(J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_2D_AND_3D)); })) || J_X(({ void* c23_receiver = (void*) (features); ((typeof(&Features_isFeature)) java_virtual_method(c23_receiver, "isFeature", "isFeature(Feature|)", (void*) &Features_isFeature))(c23_receiver, J_F(openGLFeatureFactory->OPENGL_3D)); })))) {
            J_S(J_SET(this->offsetBehavior, J_X(BaseOffsetBehavior_getInstance())));
        } else {
            J_S(J_SET(this->offsetBehavior, J_X(OffsetBehavior_getInstance())));
        }
}

GDObject* GDObject_new(int32_t width, int32_t height, const char* name, const char* type) {
    GDObject* this = JAVA_NEW(GDObject);
    GDObject_init(this, width, height, name, type);
    return this;
}


void GDObject_set5_1(GDObject* this, const char* unknown, double x, double y, int32_t zOrder) {
        J_S(GDObject_set(this, unknown, J_X(java_double_to_int32(x)), J_X(java_double_to_int32(y)), zOrder));
}


// Java overloaded method: C needs a different name
void GDObject_set5_2(GDObject* this, const char* unknown, int32_t x, int32_t y, int32_t zOrder) {
        J_S(J_SET(this->xP, x));
        J_S(J_SET(this->yP, y));
        J_S(J_SET(this->remainderX, 0.0));
        J_S(J_SET(this->remainderY, 0.0));
        J_S(J_SET(this->zOrder, zOrder));
        J_S(J_SET(this->placementDepthBase, 0));
}


void GDObject_updateScale(GDObject* this, float scaleX, float scaleY) {
        J_S(J_SET(this->initScaleX, scaleX));
        J_S(J_SET(this->initScaleY, scaleY));
        J_S(((typeof(&GDObject_updateSize)) java_virtual_method(this, "updateSize", "updateSize(int|int|)", (void*) &GDObject_updateSize))(this, J_X(java_double_to_int32((J_X(((float) J_F(this->width)) * scaleX)))), J_X(java_double_to_int32((J_X(((float) J_F(this->height)) * scaleY))))));
}


void GDObject_updateSize(GDObject* this, int32_t width, int32_t height) {
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->halfWidth, width / 2));
        J_S(J_SET(this->halfHeight, height / 2));
}


bool GDObject_hasEffect(GDObject* this, const char* name) {
        return false;
}


bool GDObject_usesMultipleDirections(GDObject* this) {
        return false;
}


int32_t GDObject_Direction(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_directionOrAngle)) java_virtual_method(this, "directionOrAngle", "directionOrAngle()", (void*) &GDObject_directionOrAngle))(this)));
}


int32_t GDObject_Animation(GDObject* this) {
        return J_X(J_F(this->animation));
}


int32_t GDObject_directionOrAngle(GDObject* this) {
        int32_t angle = J_X(((int32_t) J_X(((typeof(&GDObject_Angle1)) java_virtual_method(this, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(this))));
        if (J_X(((typeof(&GDObject_usesMultipleDirections)) java_virtual_method(this, "usesMultipleDirections", "usesMultipleDirections()", (void*) &GDObject_usesMultipleDirections))(this))) {
            int32_t normalized = ((angle % 360) + 360) % 360;
            return ((normalized + 22) / 45) % 8;
        }
        return angle;
}


int32_t GDObject_ForceAngle(GDObject* this) {
        return J_X(J_F(this->forceAngle));
}


int32_t GDObject_animationFrameCount(GDObject* this) {
        return 0;
}


bool GDObject_setAnimationByIndex(GDObject* this, int32_t index) {
        return J_X(J_X(((typeof(&GDObject_setAnimation)) java_virtual_method(this, "setAnimation", "setAnimation(String|)", (void*) &GDObject_setAnimation))(this, J_X(((typeof(&GDObject_getAnimationFromIndex)) java_virtual_method(this, "getAnimationFromIndex", "getAnimationFromIndex(int|)", (void*) &GDObject_getAnimationFromIndex))(this, index)))));
}


const char* GDObject_getAnimationFromIndex(GDObject* this, int32_t index) {
        return J_X(J_L(J_X(StringUtil_getInstance())->EMPTY_STRING));
}


const char* GDObject_getAnimation(GDObject* this, const char* animationName) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


bool GDObject_setAnimation(GDObject* this, const char* animationName) {
        return false;
}


int32_t GDObject_Width(GDObject* this, Graphics* graphicsCanBeNull) {
        return J_X(J_F(this->width));
}


int32_t GDObject_Height(GDObject* this, Graphics* graphicsCanBeNull) {
        return J_X(J_F(this->height));
}


void GDObject_addX(GDObject* this, double change) {
        this->remainderX += change;
        int32_t delta = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->remainderX))))));
        this->remainderX -= delta;
        this->xP += delta;
}


void GDObject_setX2_1(GDObject* this, double x) {
        J_S(GDObject_setX(this, J_X(java_double_to_int32(x))));
}


// Java overloaded method: C needs a different name
void GDObject_setX2_2(GDObject* this, int32_t x) {
        J_S(J_SET(this->xP, x));
}


void GDObject_addY(GDObject* this, double change) {
        this->remainderY += change;
        int32_t delta = J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_F(this->remainderY))))));
        this->remainderY -= delta;
        this->yP += delta;
}


void GDObject_setY2_1(GDObject* this, double y) {
        J_S(GDObject_setY(this, J_X(java_double_to_int32(y))));
}


// Java overloaded method: C needs a different name
void GDObject_setY2_2(GDObject* this, int32_t y) {
        J_S(J_SET(this->yP, y));
}


int32_t GDObject_X(GDObject* this) {
        return J_X(J_F(this->xP));
}


int32_t GDObject_Y(GDObject* this) {
        return J_X(J_F(this->yP));
}


int32_t GDObject_AngleToObject(GDObject* this, GDObject* other) {
        return J_X(J_X(((typeof(&GDObject_AngleToPosition)) java_virtual_method(this, "AngleToPosition", "AngleToPosition(int|int|)", (void*) &GDObject_AngleToPosition))(this, J_X(({ void* c23_receiver = (void*) (other); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })), J_X(({ void* c23_receiver = (void*) (other); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })))));
}


int32_t GDObject_AngleToPosition(GDObject* this, int32_t x, int32_t y) {
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((J_X(atan2(J_X(y - J_X(((typeof(&GDObject_CenterY)) java_virtual_method(this, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(this))), J_X(x - J_X(((typeof(&GDObject_CenterX)) java_virtual_method(this, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(this)))))) * 180.0 / 3.14159265358979323846)))))));
}


int32_t GDObject_BoundingBoxLeft(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_X)) java_virtual_method(this, "X", "X()", (void*) &GDObject_X))(this)));
}


int32_t GDObject_BoundingBoxBottom(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_Y2)) java_virtual_method(this, "Y2", "Y2()", (void*) &GDObject_Y2))(this)));
}


int32_t GDObject_BoundingBoxTop(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_Y)) java_virtual_method(this, "Y", "Y()", (void*) &GDObject_Y))(this)));
}


double GDObject_XFromAngleAndDistance(GDObject* this, double degrees, double distance) {
        return J_X(J_X(((double) J_X(((typeof(&GDObject_CenterX)) java_virtual_method(this, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(this))) + J_X(distance * J_X(cos(J_X(((degrees) * 3.14159265358979323846 / 180.0)))))));
}


double GDObject_YFromAngleAndDistance(GDObject* this, double degrees, double distance) {
        return J_X(J_X(((double) J_X(((typeof(&GDObject_CenterY)) java_virtual_method(this, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(this))) + J_X(distance * J_X(sin(J_X(((degrees) * 3.14159265358979323846 / 180.0)))))));
}


int32_t GDObject_BoundingBoxCenterX(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_CenterX)) java_virtual_method(this, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(this)));
}


int32_t GDObject_BoundingBoxCenterY(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_CenterY)) java_virtual_method(this, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(this)));
}


int32_t GDObject_BoundingBoxRight(GDObject* this) {
        return J_X(J_X(((typeof(&GDObject_X2)) java_virtual_method(this, "X2", "X2()", (void*) &GDObject_X2))(this)));
}


float GDObject_ScaleX(GDObject* this) {
        return J_X(J_F(this->scaleX));
}


float GDObject_ScaleY(GDObject* this) {
        return J_X(J_F(this->scaleY));
}


double** GDObject_collisionParts(GDObject* this) {
        return J_X(J_X((J_X(J_X(J_F(this->animation) >= 0) && J_X(J_F(this->animation) < J_X(java_array_length(J_F(this->animationParts))))) ? J_L((*JAVA_AT(J_F(this->animationParts), J_F(this->animation)))) : J_F(this->centeredParts))));
}


bool GDObject_intersectsCenteredParts(GDObject* this, GDObject* box) {
        if (J_X(J_X(J_F(this->scaleX) == 0.0f) || J_X(J_F(this->scaleY) == 0.0f))) {
            return false;
        }
        double cx = J_X(J_X((J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_X(J_F(box->width) * 0.5)) - J_X(J_F(box->boxOriginX) * J_X(JAVA_ABS(J_F(box->scaleX))))) - J_X(((typeof(&GDObject_X)) java_virtual_method(this, "X", "X()", (void*) &GDObject_X))(this)))) / J_F(this->scaleX)));
        double cy = J_X(J_X((J_X(J_X(J_X(J_X(({ void* c23_receiver = (void*) (box); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_X(J_F(box->height) * 0.5)) - J_X(J_F(box->boxOriginY) * J_X(JAVA_ABS(J_F(box->scaleY))))) - J_X(((typeof(&GDObject_Y)) java_virtual_method(this, "Y", "Y()", (void*) &GDObject_Y))(this)))) / J_F(this->scaleY)));
        double halfWidth = J_X(J_X(JAVA_ABS(J_X(J_X(J_F(box->width) * 0.5) / J_F(this->scaleX)))));
        double halfHeight = J_X(J_X(JAVA_ABS(J_X(J_X(J_F(box->height) * 0.5) / J_F(this->scaleY)))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(((typeof(&GDObject_collisionParts)) java_virtual_method(this, "collisionParts", "collisionParts()", (void*) &GDObject_collisionParts))(this))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(double*, vertices, java_iterator_7 == nullptr ? J_F(((double**) java_iterable_7)[java_index_7]) : (double*) java_iterator_next(java_iterator_7));
            bool separated = false;
            for (int32_t edge = -4; J_X(edge < J_X(java_array_length(vertices))); edge += 2) {
                int32_t next = J_X(J_X((J_X(edge + 2 == J_X(java_array_length(vertices))) ? 0 : edge + 2)));
                double nx = J_X(J_X((edge < 0 ? ((edge == -4 ? 1 : 0)) : J_X(J_F((*JAVA_AT(vertices, next + 1))) - J_F((*JAVA_AT(vertices, edge + 1)))))));
                double ny = J_X(J_X((edge < 0 ? ((edge == -2 ? 1 : 0)) : J_X(J_F((*JAVA_AT(vertices, edge))) - J_F((*JAVA_AT(vertices, next)))))));
                if (nx == 0.0 && ny == 0.0) {
                    continue;
                }
                double radius = J_X(J_X(J_X(halfWidth * J_X(JAVA_ABS(nx))) + J_X(halfHeight * J_X(JAVA_ABS(ny)))));
                double min = J_X(J_X((Double_staticInit(), Double_POSITIVE_INFINITY)));
                double max = J_X(J_X((Double_staticInit(), Double_NEGATIVE_INFINITY)));
                for (int32_t point = 0; J_X(point < J_X(java_array_length(vertices))); point += 2) {
                    double distance = J_X(J_X(J_X((J_X(J_F((*JAVA_AT(vertices, point))) - cx)) * nx) + J_X((J_X(J_F((*JAVA_AT(vertices, point + 1))) - cy)) * ny)));
                    J_S(min = J_X(JAVA_MIN(min, distance)));
                    J_S(max = J_X(JAVA_MAX(max, distance)));
                }
                if (min > radius || max < -radius) {
                    separated = true;
                    break;
                }
            }
            if (!separated) {
                return true;
            }
            }
        }
        return false;
}


void GDObject_rotateAboutOrigin(GDObject* this, double originX, double originY) {
        J_S(J_SET(this->centerAtOrigin, true));
        double radians = J_X(J_X(((J_X(((typeof(&GDObject_Angle1)) java_virtual_method(this, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(this))) * 3.14159265358979323846 / 180.0)));
        double cosine = J_X(J_X(cos(radians)));
        double sine = J_X(J_X(sin(radians)));
        double x = J_X(J_X(J_X(((double) J_F(this->width)) * 0.5) - originX));
        double y = J_X(J_X(J_X(((double) J_F(this->height)) * 0.5) - originY));
        J_S(J_SET(this->boxOriginX, J_X(J_X(((double) J_F(this->width)) * 0.5) - (x * cosine - y * sine))));
        J_S(J_SET(this->boxOriginY, J_X(J_X(((double) J_F(this->height)) * 0.5) - (x * sine + y * cosine))));
}


int32_t GDObject_CenterX(GDObject* this) {
        return J_X(J_X((J_F(this->centerAtOrigin) ? J_X(((typeof(&GDObject_X)) java_virtual_method(this, "X", "X()", (void*) &GDObject_X))(this)) : J_X(J_X(J_X(((typeof(&GDObject_X)) java_virtual_method(this, "X", "X()", (void*) &GDObject_X))(this)) + J_X(J_F(this->width) / 2)) - J_X(java_double_to_int32((J_X(((double) J_F(this->width)) * J_F(this->maskAnchorX)))))))));
}


int32_t GDObject_CenterY(GDObject* this) {
        return J_X(J_X((J_F(this->centerAtOrigin) ? J_X(((typeof(&GDObject_Y)) java_virtual_method(this, "Y", "Y()", (void*) &GDObject_Y))(this)) : J_X(J_X(J_X(((typeof(&GDObject_Y)) java_virtual_method(this, "Y", "Y()", (void*) &GDObject_Y))(this)) + J_X(J_F(this->height) / 2)) - J_X(java_double_to_int32((J_X(((double) J_F(this->height)) * J_F(this->maskAnchorY)))))))));
}


int32_t GDObject_X2(GDObject* this) {
        return J_X(J_X(J_F(this->xP) + J_F(this->width)));
}


int32_t GDObject_Y2(GDObject* this) {
        return J_X(J_X(J_F(this->yP) + J_F(this->height)));
}


int32_t GDObject_PointX(GDObject* this, GPoint* point) {
        int32_t adjustedAngle = J_X(((int32_t) J_F(this->angleP)));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        int32_t x = J_X(J_X(java_int32_divide(J_X(JAVA_TO_INT32((J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->noDecimalTrigTable)); ((typeof(&NoDecimalTrigTable_cos)) java_virtual_method(c23_receiver, "cos", "cos(int|)", (void*) &NoDecimalTrigTable_cos))(c23_receiver, adjustedAngle); }))); jo1 * (J_X(({ auto jo2 = J_X(J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); jo3 - J_F(this->halfWidth); }))); jo2 - (J_X(J_F(this->halfWidth) / 2)); }))); }))))), J_L(J_F(this->noDecimalTrigTable)->SCALE))));
        return J_X(J_X(JAVA_TO_INT32((J_X(({ auto jo4 = J_X(J_X(((float) J_F(this->xP)) + (J_X(((float) x) * J_F(this->offsetX))))); jo4 + J_X(({ void* c23_receiver = (void*) (J_F(this->offsetBehavior)); ((typeof(&BaseOffsetBehavior_PointX)) java_virtual_method(c23_receiver, "PointX", "PointX(int|)", (void*) &BaseOffsetBehavior_PointX))(c23_receiver, J_F(this->halfWidth)); })); }))))));
}


int32_t GDObject_PointY(GDObject* this, GPoint* point) {
        int32_t adjustedAngle = J_X(((int32_t) J_F(this->angleP)));
        while (adjustedAngle > 359) {
            adjustedAngle -= 360;
        }
        while (adjustedAngle < 0) {
            adjustedAngle += 360;
        }
        if (J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); }))); (bool) (jo1 > J_F(this->halfWidth)); }))) {
            int32_t y = J_X(J_X(java_int32_divide(J_X(JAVA_TO_INT32((J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->noDecimalTrigTable)); ((typeof(&NoDecimalTrigTable_sin)) java_virtual_method(c23_receiver, "sin", "sin(int|)", (void*) &NoDecimalTrigTable_sin))(c23_receiver, adjustedAngle); }))); jo5 * (J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo6 - (J_X(J_F(this->halfHeight) / 2)); }))); }))))), J_L(J_F(this->noDecimalTrigTable)->SCALE))));
            return J_X(J_X(JAVA_TO_INT32((J_X(({ auto jo7 = J_X(J_X(((float) J_F(this->yP)) + (((float) y) * 1.0f))); jo7 + J_X(({ void* c23_receiver = (void*) (J_F(this->offsetBehavior)); ((typeof(&BaseOffsetBehavior_PointY)) java_virtual_method(c23_receiver, "PointY", "PointY(int|)", (void*) &BaseOffsetBehavior_PointY))(c23_receiver, J_F(this->halfHeight)); })); }))))));
        } else {
            int32_t y = J_X(J_X(java_int32_divide(J_X(JAVA_TO_INT32((J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->noDecimalTrigTable)); ((typeof(&NoDecimalTrigTable_sin)) java_virtual_method(c23_receiver, "sin", "sin(int|)", (void*) &NoDecimalTrigTable_sin))(c23_receiver, adjustedAngle); }))); jo2 * J_X(-(J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); }))); jo3 - (J_X(J_F(this->halfHeight) / 2)); })))); }))))), J_L(J_F(this->noDecimalTrigTable)->SCALE))));
            return J_X(J_X(JAVA_TO_INT32((J_X(({ auto jo4 = J_X(J_X(((float) J_F(this->yP)) + (((float) y) * 1.0f))); jo4 + J_X(({ void* c23_receiver = (void*) (J_F(this->offsetBehavior)); ((typeof(&BaseOffsetBehavior_PointY)) java_virtual_method(c23_receiver, "PointY", "PointY(int|)", (void*) &BaseOffsetBehavior_PointY))(c23_receiver, J_F(this->halfHeight)); })); }))))));
        }
}


void GDObject_setAngle2(GDObject* this, int16_t angle) {
        J_S(J_SET(this->angleP, angle));
}


// Java overloaded method: C needs a different name
void GDObject_setAngle3(GDObject* this, int16_t angle, GDGameLayer* gameLayer) {
        J_S(J_SET(this->updateSinceSetAngle, false));
        int16_t adjustedAngle = angle;
        while (((int32_t) adjustedAngle) > 359) {
            adjustedAngle -= 360;
        }
        while (((int32_t) adjustedAngle) < 0) {
            adjustedAngle += 360;
        }
        int16_t change = J_X(J_X(((int16_t) (J_X(adjustedAngle - J_F(this->angleP))))));
        J_S(J_SET(this->angleP, adjustedAngle));
        J_S(({ void* c23_receiver = (void*) (gameLayer); ((typeof(&GDGameLayer_setRotation)) java_virtual_method(c23_receiver, "setRotation", "setRotation(short|)", (void*) &GDGameLayer_setRotation))(c23_receiver, change); }));
}


int16_t GDObject_Angle2(GDObject* this, GDGameLayer* gameLayer) {
        return J_X(J_F(this->angleP));
}


// Java overloaded method: C needs a different name
int16_t GDObject_Angle1(GDObject* this) {
        return J_X(J_F(this->angleP));
}


int32_t GDObject_Variable2_1(GDObject* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
float GDObject_Variable2_2(GDObject* this, float value) {
        return value;
}


int32_t GDObject_VariableChildCount2_1(GDObject* this, int32_t* array) {
        return J_X(J_X(java_array_length(array)));
}


// Java overloaded method: C needs a different name
int32_t GDObject_VariableChildCount2_2(GDObject* this, const char** array) {
        return J_X(J_X(java_array_length(array)));
}


const char* GDObject_ObjectName(GDObject* this) {
        return J_X(J_F(this->name));
}


void GDObject_reset(GDObject* this) {
}


GDBehavior* GDObject_getBehavior(GDObject* this, int32_t index) {
        return J_X(J_X(((GDBehavior*) J_L((*JAVA_AT(J_F(this->behaviorArray), index))))));
}


const char* GDObject_toShortString(GDObject* this) {
        J_VAR(CommonSeps*, commonSeps, J_X(CommonSeps_getInstance()));
        J_VAR(GDObjectStrings*, gdObjectStrings, J_X(GDObjectStrings_getInstance()));
        J_VAR(PositionStrings*, positionStrings, J_X(PositionStrings_getInstance()));
        J_VAR(CommonLabels*, commonLabels, J_X(CommonLabels_getInstance()));
        J_VAR(StringMaker*, stringBuilder, J_X(StringMaker_new()));
        return J_X(J_X(java_to_string(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(gdObjectStrings->GDOBJECT)); }))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->COLON)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(this->name)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(positionStrings->X_LABEL)); }))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->xP)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(positionStrings->Y_LABEL)); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->yP)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->WIDTH_LABEL)); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->width)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->HEIGHT_LABEL)); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->height)); }); })))));
}


const char* GDObject_toString(GDObject* this) {
        J_VAR(CommonSeps*, commonSeps, J_X(CommonSeps_getInstance()));
        J_VAR(GraphicsStrings*, graphicsStrings, J_X(GraphicsStrings_getInstance()));
        J_VAR(PositionStrings*, positionStrings, J_X(PositionStrings_getInstance()));
        J_VAR(CommonLabels*, commonLabels, J_X(CommonLabels_getInstance()));
        J_VAR(GDObjectStrings*, gdObjectStrings, J_X(GDObjectStrings_getInstance()));
        J_VAR(StringMaker*, stringBuilder, J_X(StringMaker_new()));
        return J_X(J_X(java_to_string(J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo4 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo5 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo7 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo8 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo9 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo10 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo11 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo12 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo13 = J_X(J_X(({ void* c23_receiver = (void*) (J_X(({ auto jo14 = J_X(J_X(({ void* c23_receiver = (void*) (stringBuilder); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(gdObjectStrings->GDOBJECT)); }))); ({ void* c23_receiver = (void*) (jo14); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_L(J_X(CommonSeps_getInstance())->COLON)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(this->name)); }))); ({ void* c23_receiver = (void*) (jo13); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_X(java_any_hashCode(this))); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(positionStrings->X_LABEL)); }))); ({ void* c23_receiver = (void*) (jo12); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->xP)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(positionStrings->Y_LABEL)); }))); ({ void* c23_receiver = (void*) (jo11); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->yP)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(positionStrings->Z_LABEL)); }))); ({ void* c23_receiver = (void*) (jo10); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->zOrder)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->WIDTH_LABEL)); }))); ({ void* c23_receiver = (void*) (jo9); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->width)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->HEIGHT_LABEL)); }))); ({ void* c23_receiver = (void*) (jo8); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->height)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->WIDTH_LABEL)); }))); ({ void* c23_receiver = (void*) (jo7); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->halfWidth)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonLabels->HEIGHT_LABEL)); }))); ({ void* c23_receiver = (void*) (jo6); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->halfHeight)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(graphicsStrings->ANIMATION)); }))); ({ void* c23_receiver = (void*) (jo5); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->animation)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(graphicsStrings->ANGLE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }))); ({ void* c23_receiver = (void*) (jo4); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, ((int32_t) J_F(this->angleP))); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(graphicsStrings->MOVEMENT_ANGLE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }))); ({ void* c23_receiver = (void*) (jo3); ((typeof(&StringMaker_appendint)) java_virtual_method(c23_receiver, "appendint", "appendint(int|)", (void*) &StringMaker_appendint))(c23_receiver, J_F(this->movement_angle)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(graphicsStrings->ROTATION)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }))); ({ void* c23_receiver = (void*) (jo2); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, J_F(this->rotationP)); }); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->SPACE)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(graphicsStrings->OPACITY)); }))); ((typeof(&StringMaker_append)) java_virtual_method(c23_receiver, "append", "append(String|)", (void*) &StringMaker_append))(c23_receiver, J_F(commonSeps->COLON)); }))); ({ void* c23_receiver = (void*) (jo1); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, J_F(this->opacity)); }); })))));
}

