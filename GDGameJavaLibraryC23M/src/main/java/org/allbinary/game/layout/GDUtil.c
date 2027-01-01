// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/configuration/persistance/GDStructure.h"
#include "org/allbinary/game/rand/MyRandomFactory.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#if __has_include("org/allbinary/graphics/color/BasicColorFactory.h")
#include "org/allbinary/graphics/color/BasicColorFactory.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif


static GDUtil* GDUtil_instance;
JAVA_REFS_OF(GDUtil, nullptr, JAVA_FIELD_OFFSET(GDUtil, commonSeps), JAVA_FIELD_OFFSET(GDUtil, smallIntegerSingletonFactory), JAVA_FIELD_OFFSET(GDUtil, randomFactory), JAVA_FIELD_OFFSET(GDUtil, gameGlobalsFactory), JAVA_FIELD_OFFSET(GDUtil, gameTickDisplayInfoSingleton), JAVA_FIELD_OFFSET(GDUtil, globalsGameTickTimeDelayHelper), JAVA_FIELD_OFFSET(GDUtil, adaptResolution), JAVA_FIELD_OFFSET(GDUtil, resizeMode), JAVA_FIELD_OFFSET(GDUtil, resolutionWidth), JAVA_FIELD_OFFSET(GDUtil, resolutionHeight), JAVA_FIELD_OFFSET(GDUtil, currentSceneName), JAVA_FIELD_OFFSET(GDUtil, fStringMaker), -1);














































































































































static void GDUtil_staticInitBody(void) {
    J_S(J_SET(GDUtil_instance, J_X(GDUtil_new())));
}

void GDUtil_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDUtil", GDUtil_staticInitBody);
}

void GDUtil_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDUtil", nullptr);
    java_register_class_name("GDUtil", "org.allbinary.game.layout.GDUtil");
    java_register_method("GDUtil", "<new>", (void*) GDUtil_new);
    java_register_method("GDUtil", "TimeDelta", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "TimeDelta()", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "TimeDelta@1", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "setAdaptResolution", (void*) GDUtil_setAdaptResolution);
    java_register_method("GDUtil", "setAdaptResolution(boolean|int|int|)", (void*) GDUtil_setAdaptResolution);
    java_register_method("GDUtil", "setAdaptResolution@4", (void*) GDUtil_setAdaptResolution);
    java_register_method("GDUtil", "setResizeMode", (void*) GDUtil_setResizeMode);
    java_register_method("GDUtil", "setResizeMode(String|)", (void*) GDUtil_setResizeMode);
    java_register_method("GDUtil", "setResizeMode@2", (void*) GDUtil_setResizeMode);
    java_register_method("GDUtil", "mouseInsideCanvas", (void*) GDUtil_mouseInsideCanvas);
    java_register_method("GDUtil", "mouseInsideCanvas()", (void*) GDUtil_mouseInsideCanvas);
    java_register_method("GDUtil", "mouseInsideCanvas@1", (void*) GDUtil_mouseInsideCanvas);
    java_register_method("GDUtil", "setResolution", (void*) GDUtil_setResolution);
    java_register_method("GDUtil", "setResolution(int|int|)", (void*) GDUtil_setResolution);
    java_register_method("GDUtil", "setResolution@3", (void*) GDUtil_setResolution);
    java_register_method("GDUtil", "resetResolution", (void*) GDUtil_resetResolution);
    java_register_method("GDUtil", "resetResolution()", (void*) GDUtil_resetResolution);
    java_register_method("GDUtil", "resetResolution@1", (void*) GDUtil_resetResolution);
    java_register_method("GDUtil", "ScreenWidth", (void*) GDUtil_ScreenWidth);
    java_register_method("GDUtil", "ScreenWidth()", (void*) GDUtil_ScreenWidth);
    java_register_method("GDUtil", "ScreenWidth@1", (void*) GDUtil_ScreenWidth);
    java_register_method("GDUtil", "setCurrentSceneName", (void*) GDUtil_setCurrentSceneName);
    java_register_method("GDUtil", "setCurrentSceneName(String|)", (void*) GDUtil_setCurrentSceneName);
    java_register_method("GDUtil", "setCurrentSceneName@2", (void*) GDUtil_setCurrentSceneName);
    java_register_method("GDUtil", "CurrentSceneName", (void*) GDUtil_CurrentSceneName);
    java_register_method("GDUtil", "CurrentSceneName()", (void*) GDUtil_CurrentSceneName);
    java_register_method("GDUtil", "CurrentSceneName@1", (void*) GDUtil_CurrentSceneName);
    java_register_method("GDUtil", "SceneWindowWidth", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "SceneWindowWidth()", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "SceneWindowWidth@1", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "getWindowHeightScale", (void*) GDUtil_getWindowHeightScale);
    java_register_method("GDUtil", "getWindowHeightScale(int|)", (void*) GDUtil_getWindowHeightScale);
    java_register_method("GDUtil", "getWindowHeightScale@2", (void*) GDUtil_getWindowHeightScale);
    java_register_method("GDUtil", "SceneWindowHeight", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "SceneWindowHeight()", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "SceneWindowHeight@1", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "createTint", (void*) GDUtil_createTint);
    java_register_method("GDUtil", "createTint(int|)", (void*) GDUtil_createTint);
    java_register_method("GDUtil", "createTint@2", (void*) GDUtil_createTint);
    java_register_method("GDUtil", "RandomInRange", (void*) GDUtil_RandomInRange);
    java_register_method("GDUtil", "RandomInRange(int|int|)", (void*) GDUtil_RandomInRange);
    java_register_method("GDUtil", "RandomInRange@3", (void*) GDUtil_RandomInRange);
    java_register_method("GDUtil", "CameraBorderLeft", (void*) GDUtil_CameraBorderLeft1);
    java_register_method("GDUtil", "CameraBorderLeft()", (void*) GDUtil_CameraBorderLeft1);
    java_register_method("GDUtil", "CameraBorderLeft@1", (void*) GDUtil_CameraBorderLeft1);
    java_register_method("GDUtil", "CameraBorderLeft(String|)", (void*) GDUtil_CameraBorderLeft2);
    java_register_method("GDUtil", "CameraBorderLeft@2", (void*) GDUtil_CameraBorderLeft2);
    java_register_method("GDUtil", "CameraBorderTop", (void*) GDUtil_CameraBorderTop2);
    java_register_method("GDUtil", "CameraBorderTop(String|)", (void*) GDUtil_CameraBorderTop2);
    java_register_method("GDUtil", "CameraBorderTop@2", (void*) GDUtil_CameraBorderTop2);
    java_register_method("GDUtil", "CameraBorderBottom", (void*) GDUtil_CameraBorderBottom2);
    java_register_method("GDUtil", "CameraBorderBottom(String|)", (void*) GDUtil_CameraBorderBottom2);
    java_register_method("GDUtil", "CameraBorderBottom@2", (void*) GDUtil_CameraBorderBottom2);
    java_register_method("GDUtil", "CameraZoom", (void*) GDUtil_CameraZoom);
    java_register_method("GDUtil", "CameraZoom(String|int|)", (void*) GDUtil_CameraZoom);
    java_register_method("GDUtil", "CameraZoom@3", (void*) GDUtil_CameraZoom);
    java_register_method("GDUtil", "CameraBorderLeft(String|int|)", (void*) GDUtil_CameraBorderLeft3);
    java_register_method("GDUtil", "CameraBorderLeft@3", (void*) GDUtil_CameraBorderLeft3);
    java_register_method("GDUtil", "CameraBorderTop(String|int|)", (void*) GDUtil_CameraBorderTop3);
    java_register_method("GDUtil", "CameraBorderTop@3", (void*) GDUtil_CameraBorderTop3);
    java_register_method("GDUtil", "CameraBorderRight", (void*) GDUtil_CameraBorderRight3);
    java_register_method("GDUtil", "CameraBorderRight(String|int|)", (void*) GDUtil_CameraBorderRight3);
    java_register_method("GDUtil", "CameraBorderRight@3", (void*) GDUtil_CameraBorderRight3);
    java_register_method("GDUtil", "CameraBorderBottom(String|int|)", (void*) GDUtil_CameraBorderBottom3);
    java_register_method("GDUtil", "CameraBorderBottom@3", (void*) GDUtil_CameraBorderBottom3);
    java_register_method("GDUtil", "CameraBorderTop()", (void*) GDUtil_CameraBorderTop1);
    java_register_method("GDUtil", "CameraBorderTop@1", (void*) GDUtil_CameraBorderTop1);
    java_register_method("GDUtil", "CameraBorderRight()", (void*) GDUtil_CameraBorderRight1);
    java_register_method("GDUtil", "CameraBorderRight@1", (void*) GDUtil_CameraBorderRight1);
    java_register_method("GDUtil", "CameraBorderRight(String|)", (void*) GDUtil_CameraBorderRight2);
    java_register_method("GDUtil", "CameraBorderRight@2", (void*) GDUtil_CameraBorderRight2);
    java_register_method("GDUtil", "CameraBorderBottom()", (void*) GDUtil_CameraBorderBottom1);
    java_register_method("GDUtil", "CameraBorderBottom@1", (void*) GDUtil_CameraBorderBottom1);
    java_register_method("GDUtil", "CursorX", (void*) GDUtil_CursorX1);
    java_register_method("GDUtil", "CursorX()", (void*) GDUtil_CursorX1);
    java_register_method("GDUtil", "CursorX@1", (void*) GDUtil_CursorX1);
    java_register_method("GDUtil", "CursorY", (void*) GDUtil_CursorY1);
    java_register_method("GDUtil", "CursorY()", (void*) GDUtil_CursorY1);
    java_register_method("GDUtil", "CursorY@1", (void*) GDUtil_CursorY1);
    java_register_method("GDUtil", "CursorX(String|int|)", (void*) GDUtil_CursorX3);
    java_register_method("GDUtil", "CursorX@3", (void*) GDUtil_CursorX3);
    java_register_method("GDUtil", "CursorY(String|int|)", (void*) GDUtil_CursorY3);
    java_register_method("GDUtil", "CursorY@3", (void*) GDUtil_CursorY3);
    java_register_method("GDUtil", "Random", (void*) GDUtil_Random2_1);
    java_register_method("GDUtil", "Random(int|)", (void*) GDUtil_Random2_1);
    java_register_method("GDUtil", "Random@2_1", (void*) GDUtil_Random2_1);
    java_register_method("GDUtil", "DistanceBetweenPositions", (void*) GDUtil_DistanceBetweenPositions);
    java_register_method("GDUtil", "DistanceBetweenPositions(double|double|double|double|)", (void*) GDUtil_DistanceBetweenPositions);
    java_register_method("GDUtil", "DistanceBetweenPositions@5", (void*) GDUtil_DistanceBetweenPositions);
    java_register_method("GDUtil", "lerp", (void*) GDUtil_lerp);
    java_register_method("GDUtil", "lerp(int|int|double|)", (void*) GDUtil_lerp);
    java_register_method("GDUtil", "lerp@4", (void*) GDUtil_lerp);
    java_register_method("GDUtil", "RandomWithStep", (void*) GDUtil_RandomWithStep4_1);
    java_register_method("GDUtil", "RandomWithStep(double|double|double|)", (void*) GDUtil_RandomWithStep4_1);
    java_register_method("GDUtil", "RandomWithStep@4_1", (void*) GDUtil_RandomWithStep4_1);
    java_register_method("GDUtil", "RandomWithStep(int|int|int|)", (void*) GDUtil_RandomWithStep4_2);
    java_register_method("GDUtil", "RandomWithStep@4_2", (void*) GDUtil_RandomWithStep4_2);
    java_register_method("GDUtil", "RandomFloat", (void*) GDUtil_RandomFloat);
    java_register_method("GDUtil", "RandomFloat(double|)", (void*) GDUtil_RandomFloat);
    java_register_method("GDUtil", "RandomFloat@2", (void*) GDUtil_RandomFloat);
    java_register_method("GDUtil", "Random(double|)", (void*) GDUtil_Random2_2);
    java_register_method("GDUtil", "Random@2_2", (void*) GDUtil_Random2_2);
    java_register_method("GDUtil", "RandomFloatInRange", (void*) GDUtil_RandomFloatInRange3_1);
    java_register_method("GDUtil", "RandomFloatInRange(double|double|)", (void*) GDUtil_RandomFloatInRange3_1);
    java_register_method("GDUtil", "RandomFloatInRange@3_1", (void*) GDUtil_RandomFloatInRange3_1);
    java_register_method("GDUtil", "RandomFloatInRange(float|float|)", (void*) GDUtil_RandomFloatInRange3_2);
    java_register_method("GDUtil", "RandomFloatInRange@3_2", (void*) GDUtil_RandomFloatInRange3_2);
    java_register_method("GDUtil", "Variable", (void*) GDUtil_Variable2_1);
    java_register_method("GDUtil", "Variable(int|)", (void*) GDUtil_Variable2_1);
    java_register_method("GDUtil", "Variable@2_1", (void*) GDUtil_Variable2_1);
    java_register_method("GDUtil", "Variable(float|)", (void*) GDUtil_Variable2_2);
    java_register_method("GDUtil", "Variable@2_2", (void*) GDUtil_Variable2_2);
    java_register_method("GDUtil", "Variable(double|)", (void*) GDUtil_Variable2_3);
    java_register_method("GDUtil", "Variable@2_3", (void*) GDUtil_Variable2_3);
    java_register_method("GDUtil", "Variable(String|)", (void*) GDUtil_Variable2_4);
    java_register_method("GDUtil", "Variable@2_4", (void*) GDUtil_Variable2_4);
    java_register_method("GDUtil", "VariableString", (void*) GDUtil_VariableString2_1);
    java_register_method("GDUtil", "VariableString(String|)", (void*) GDUtil_VariableString2_1);
    java_register_method("GDUtil", "VariableString@2_1", (void*) GDUtil_VariableString2_1);
    java_register_method("GDUtil", "VariableString(Any|)", (void*) GDUtil_VariableString2_2);
    java_register_method("GDUtil", "VariableString@2_2", (void*) GDUtil_VariableString2_2);
    java_register_method("GDUtil", "VariableString(int|)", (void*) GDUtil_VariableString2_3);
    java_register_method("GDUtil", "VariableString@2_3", (void*) GDUtil_VariableString2_3);
    java_register_method("GDUtil", "VariableChildCount", (void*) GDUtil_VariableChildCount2_1);
    java_register_method("GDUtil", "VariableChildCount(String[]|)", (void*) GDUtil_VariableChildCount2_1);
    java_register_method("GDUtil", "VariableChildCount@2_1", (void*) GDUtil_VariableChildCount2_1);
    java_register_method("GDUtil", "VariableChildCount(int[]|)", (void*) GDUtil_VariableChildCount2_2);
    java_register_method("GDUtil", "VariableChildCount@2_2", (void*) GDUtil_VariableChildCount2_2);
    java_register_method("GDUtil", "GlobalVariable", (void*) GDUtil_GlobalVariable2_1);
    java_register_method("GDUtil", "GlobalVariable(String|)", (void*) GDUtil_GlobalVariable2_1);
    java_register_method("GDUtil", "GlobalVariable@2_1", (void*) GDUtil_GlobalVariable2_1);
    java_register_method("GDUtil", "GlobalVariable(float|)", (void*) GDUtil_GlobalVariable2_2);
    java_register_method("GDUtil", "GlobalVariable@2_2", (void*) GDUtil_GlobalVariable2_2);
    java_register_method("GDUtil", "GlobalVariable(long|)", (void*) GDUtil_GlobalVariable2_3);
    java_register_method("GDUtil", "GlobalVariable@2_3", (void*) GDUtil_GlobalVariable2_3);
    java_register_method("GDUtil", "GlobalVariable(int|)", (void*) GDUtil_GlobalVariable2_4);
    java_register_method("GDUtil", "GlobalVariable@2_4", (void*) GDUtil_GlobalVariable2_4);
    java_register_method("GDUtil", "GlobalVariableString", (void*) GDUtil_GlobalVariableString2_1);
    java_register_method("GDUtil", "GlobalVariableString(int|)", (void*) GDUtil_GlobalVariableString2_1);
    java_register_method("GDUtil", "GlobalVariableString@2_1", (void*) GDUtil_GlobalVariableString2_1);
    java_register_method("GDUtil", "GlobalVariableString(long|)", (void*) GDUtil_GlobalVariableString2_2);
    java_register_method("GDUtil", "GlobalVariableString@2_2", (void*) GDUtil_GlobalVariableString2_2);
    java_register_method("GDUtil", "GlobalVariableString(String|)", (void*) GDUtil_GlobalVariableString2_3);
    java_register_method("GDUtil", "GlobalVariableString@2_3", (void*) GDUtil_GlobalVariableString2_3);
    java_register_method("GDUtil", "GlobalVariableChildCount", (void*) GDUtil_GlobalVariableChildCount2_1);
    java_register_method("GDUtil", "GlobalVariableChildCount(String[]|)", (void*) GDUtil_GlobalVariableChildCount2_1);
    java_register_method("GDUtil", "GlobalVariableChildCount@2_1", (void*) GDUtil_GlobalVariableChildCount2_1);
    java_register_method("GDUtil", "GlobalVariableChildCount(int[]|)", (void*) GDUtil_GlobalVariableChildCount2_2);
    java_register_method("GDUtil", "GlobalVariableChildCount@2_2", (void*) GDUtil_GlobalVariableChildCount2_2);
    java_register_method("GDUtil", "GlobalVariableChildCount(long[]|)", (void*) GDUtil_GlobalVariableChildCount2_3);
    java_register_method("GDUtil", "GlobalVariableChildCount@2_3", (void*) GDUtil_GlobalVariableChildCount2_3);
    java_register_method("GDUtil", "GlobalVarToJSON", (void*) GDUtil_GlobalVarToJSON2_1);
    java_register_method("GDUtil", "GlobalVarToJSON(String|)", (void*) GDUtil_GlobalVarToJSON2_1);
    java_register_method("GDUtil", "GlobalVarToJSON@2_1", (void*) GDUtil_GlobalVarToJSON2_1);
    java_register_method("GDUtil", "GlobalVarToJSON(int|)", (void*) GDUtil_GlobalVarToJSON2_2);
    java_register_method("GDUtil", "GlobalVarToJSON@2_2", (void*) GDUtil_GlobalVarToJSON2_2);
    java_register_method("GDUtil", "GlobalVarToJSON(long|)", (void*) GDUtil_GlobalVarToJSON2_3);
    java_register_method("GDUtil", "GlobalVarToJSON@2_3", (void*) GDUtil_GlobalVarToJSON2_3);
    java_register_method("GDUtil", "ToJSONType", (void*) GDUtil_ToJSONType);
    java_register_method("GDUtil", "ToJSONType(GDStructure|)", (void*) GDUtil_ToJSONType);
    java_register_method("GDUtil", "ToJSONType@2", (void*) GDUtil_ToJSONType);
    java_register_method("GDUtil", "ToJSON", (void*) GDUtil_ToJSON2_1);
    java_register_method("GDUtil", "ToJSON(GDStructure|)", (void*) GDUtil_ToJSON2_1);
    java_register_method("GDUtil", "ToJSON@2_1", (void*) GDUtil_ToJSON2_1);
    java_register_method("GDUtil", "ToJSON(String|)", (void*) GDUtil_ToJSON2_2);
    java_register_method("GDUtil", "ToJSON@2_2", (void*) GDUtil_ToJSON2_2);
    java_register_method("GDUtil", "ToJSON(int|)", (void*) GDUtil_ToJSON2_3);
    java_register_method("GDUtil", "ToJSON@2_3", (void*) GDUtil_ToJSON2_3);
    java_register_method("GDUtil", "ToJSON(long|)", (void*) GDUtil_ToJSON2_4);
    java_register_method("GDUtil", "ToJSON@2_4", (void*) GDUtil_ToJSON2_4);
    java_register_method("GDUtil", "SceneInstancesCount", (void*) GDUtil_SceneInstancesCount);
    java_register_method("GDUtil", "SceneInstancesCount(int|)", (void*) GDUtil_SceneInstancesCount);
    java_register_method("GDUtil", "SceneInstancesCount@2", (void*) GDUtil_SceneInstancesCount);
    java_register_method("GDUtil", "MouseX", (void*) GDUtil_MouseX1);
    java_register_method("GDUtil", "MouseX()", (void*) GDUtil_MouseX1);
    java_register_method("GDUtil", "MouseX@1", (void*) GDUtil_MouseX1);
    java_register_method("GDUtil", "MouseY", (void*) GDUtil_MouseY1);
    java_register_method("GDUtil", "MouseY()", (void*) GDUtil_MouseY1);
    java_register_method("GDUtil", "MouseY@1", (void*) GDUtil_MouseY1);
    java_register_method("GDUtil", "MouseX(String|int|)", (void*) GDUtil_MouseX3);
    java_register_method("GDUtil", "MouseX@3", (void*) GDUtil_MouseX3);
    java_register_method("GDUtil", "MouseY(String|int|)", (void*) GDUtil_MouseY3);
    java_register_method("GDUtil", "MouseY@3", (void*) GDUtil_MouseY3);
    java_register_method("GDUtil", "CameraCenterX", (void*) GDUtil_CameraCenterX1);
    java_register_method("GDUtil", "CameraCenterX()", (void*) GDUtil_CameraCenterX1);
    java_register_method("GDUtil", "CameraCenterX@1", (void*) GDUtil_CameraCenterX1);
    java_register_method("GDUtil", "CameraCenterY", (void*) GDUtil_CameraCenterY1);
    java_register_method("GDUtil", "CameraCenterY()", (void*) GDUtil_CameraCenterY1);
    java_register_method("GDUtil", "CameraCenterY@1", (void*) GDUtil_CameraCenterY1);
    java_register_method("GDUtil", "CameraCenterX(String|)", (void*) GDUtil_CameraCenterX2);
    java_register_method("GDUtil", "CameraCenterX@2", (void*) GDUtil_CameraCenterX2);
    java_register_method("GDUtil", "CameraCenterY(String|)", (void*) GDUtil_CameraCenterY2);
    java_register_method("GDUtil", "CameraCenterY@2", (void*) GDUtil_CameraCenterY2);
    java_register_method("GDUtil", "CameraCenterX(String|int|)", (void*) GDUtil_CameraCenterX3);
    java_register_method("GDUtil", "CameraCenterX@3", (void*) GDUtil_CameraCenterX3);
    java_register_method("GDUtil", "CameraCenterY(String|int|)", (void*) GDUtil_CameraCenterY3);
    java_register_method("GDUtil", "CameraCenterY@3", (void*) GDUtil_CameraCenterY3);
    java_register_method("GDUtil", "CameraX", (void*) GDUtil_CameraX1);
    java_register_method("GDUtil", "CameraX()", (void*) GDUtil_CameraX1);
    java_register_method("GDUtil", "CameraX@1", (void*) GDUtil_CameraX1);
    java_register_method("GDUtil", "CameraX(String|int|)", (void*) GDUtil_CameraX3);
    java_register_method("GDUtil", "CameraX@3", (void*) GDUtil_CameraX3);
    java_register_method("GDUtil", "CameraY", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraY(String|int|)", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraY@3", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraWidth", (void*) GDUtil_CameraWidth1);
    java_register_method("GDUtil", "CameraWidth()", (void*) GDUtil_CameraWidth1);
    java_register_method("GDUtil", "CameraWidth@1", (void*) GDUtil_CameraWidth1);
    java_register_method("GDUtil", "CameraHeight", (void*) GDUtil_CameraHeight1);
    java_register_method("GDUtil", "CameraHeight()", (void*) GDUtil_CameraHeight1);
    java_register_method("GDUtil", "CameraHeight@1", (void*) GDUtil_CameraHeight1);
    java_register_method("GDUtil", "CameraWidth(String|int|)", (void*) GDUtil_CameraWidth3);
    java_register_method("GDUtil", "CameraWidth@3", (void*) GDUtil_CameraWidth3);
    java_register_method("GDUtil", "CameraHeight(String|int|)", (void*) GDUtil_CameraHeight3);
    java_register_method("GDUtil", "CameraHeight@3", (void*) GDUtil_CameraHeight3);
    java_register_method("GDUtil", "TimerElapsedTime", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "TimerElapsedTime(TimeDelayHelper|)", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "TimerElapsedTime@2", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "GetArgumentAsNumber", (void*) GDUtil_GetArgumentAsNumber);
    java_register_method("GDUtil", "GetArgumentAsNumber(int|)", (void*) GDUtil_GetArgumentAsNumber);
    java_register_method("GDUtil", "GetArgumentAsNumber@2", (void*) GDUtil_GetArgumentAsNumber);
    java_register_method("GDUtil", "trunc", (void*) GDUtil_trunc);
    java_register_method("GDUtil", "trunc(double|)", (void*) GDUtil_trunc);
    java_register_method("GDUtil", "trunc@2", (void*) GDUtil_trunc);
    java_register_method("GDUtil", "floor", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor(int|)", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor@2_1", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor(long|)", (void*) GDUtil_floor2_2);
    java_register_method("GDUtil", "floor@2_2", (void*) GDUtil_floor2_2);
    java_register_method("GDUtil", "floor(float|)", (void*) GDUtil_floor2_3);
    java_register_method("GDUtil", "floor@2_3", (void*) GDUtil_floor2_3);
    java_register_method("GDUtil", "floor(double|)", (void*) GDUtil_floor2_4);
    java_register_method("GDUtil", "floor@2_4", (void*) GDUtil_floor2_4);
    java_register_method("GDUtil", "mod", (void*) GDUtil_mod3_1);
    java_register_method("GDUtil", "mod(double|double|)", (void*) GDUtil_mod3_1);
    java_register_method("GDUtil", "mod@3_1", (void*) GDUtil_mod3_1);
    java_register_method("GDUtil", "mod(int|int|)", (void*) GDUtil_mod3_2);
    java_register_method("GDUtil", "mod@3_2", (void*) GDUtil_mod3_2);
    java_register_method("GDUtil", "XFromAngleAndDistance", (void*) GDUtil_XFromAngleAndDistance);
    java_register_method("GDUtil", "XFromAngleAndDistance(double|double|)", (void*) GDUtil_XFromAngleAndDistance);
    java_register_method("GDUtil", "XFromAngleAndDistance@3", (void*) GDUtil_XFromAngleAndDistance);
    java_register_method("GDUtil", "YFromAngleAndDistance", (void*) GDUtil_YFromAngleAndDistance);
    java_register_method("GDUtil", "YFromAngleAndDistance(double|double|)", (void*) GDUtil_YFromAngleAndDistance);
    java_register_method("GDUtil", "YFromAngleAndDistance@3", (void*) GDUtil_YFromAngleAndDistance);
    java_register_method("GDUtil", "AngleDifference", (void*) GDUtil_AngleDifference);
    java_register_method("GDUtil", "AngleDifference(double|double|)", (void*) GDUtil_AngleDifference);
    java_register_method("GDUtil", "AngleDifference@3", (void*) GDUtil_AngleDifference);
    java_register_method("GDUtil", "AngleBetweenPositions", (void*) GDUtil_AngleBetweenPositions);
    java_register_method("GDUtil", "AngleBetweenPositions(double|double|double|double|)", (void*) GDUtil_AngleBetweenPositions);
    java_register_method("GDUtil", "AngleBetweenPositions@5", (void*) GDUtil_AngleBetweenPositions);
    java_register_method("GDUtil", "clamp", (void*) GDUtil_clamp);
    java_register_method("GDUtil", "clamp(int|int|int|)", (void*) GDUtil_clamp);
    java_register_method("GDUtil", "clamp@4", (void*) GDUtil_clamp);
    java_register_method("GDUtil", "round", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round(int|)", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round@2_1", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round(long|)", (void*) GDUtil_round2_2);
    java_register_method("GDUtil", "round@2_2", (void*) GDUtil_round2_2);
    java_register_method("GDUtil", "round(double|)", (void*) GDUtil_round2_3);
    java_register_method("GDUtil", "round@2_3", (void*) GDUtil_round2_3);
    java_register_method("GDUtil", "round(float|)", (void*) GDUtil_round2_4);
    java_register_method("GDUtil", "round@2_4", (void*) GDUtil_round2_4);
    java_register_method("GDUtil", "abs", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs(int|)", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs@2_1", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs(double|)", (void*) GDUtil_abs2_2);
    java_register_method("GDUtil", "abs@2_2", (void*) GDUtil_abs2_2);
    java_register_method("GDUtil", "abs(float|)", (void*) GDUtil_abs2_3);
    java_register_method("GDUtil", "abs@2_3", (void*) GDUtil_abs2_3);
    java_register_method("GDUtil", "log2", (void*) GDUtil_log2);
    java_register_method("GDUtil", "log2(int|)", (void*) GDUtil_log2);
    java_register_method("GDUtil", "log2@2", (void*) GDUtil_log2);
    java_register_method("GDUtil", "sqrt", (void*) GDUtil_sqrt);
    java_register_method("GDUtil", "sqrt(double|)", (void*) GDUtil_sqrt);
    java_register_method("GDUtil", "sqrt@2", (void*) GDUtil_sqrt);
    java_register_method("GDUtil", "sin", (void*) GDUtil_sin);
    java_register_method("GDUtil", "sin(double|)", (void*) GDUtil_sin);
    java_register_method("GDUtil", "sin@2", (void*) GDUtil_sin);
    java_register_method("GDUtil", "cos", (void*) GDUtil_cos);
    java_register_method("GDUtil", "cos(double|)", (void*) GDUtil_cos);
    java_register_method("GDUtil", "cos@2", (void*) GDUtil_cos);
    java_register_method("GDUtil", "min", (void*) GDUtil_min3_1);
    java_register_method("GDUtil", "min(double|double|)", (void*) GDUtil_min3_1);
    java_register_method("GDUtil", "min@3_1", (void*) GDUtil_min3_1);
    java_register_method("GDUtil", "max", (void*) GDUtil_max3_1);
    java_register_method("GDUtil", "max(double|double|)", (void*) GDUtil_max3_1);
    java_register_method("GDUtil", "max@3_1", (void*) GDUtil_max3_1);
    java_register_method("GDUtil", "min(int|int|)", (void*) GDUtil_min3_2);
    java_register_method("GDUtil", "min@3_2", (void*) GDUtil_min3_2);
    java_register_method("GDUtil", "max(int|int|)", (void*) GDUtil_max3_2);
    java_register_method("GDUtil", "max@3_2", (void*) GDUtil_max3_2);
    java_register_method("GDUtil", "ceil", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ceil(double|)", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ceil@2", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ToRad", (void*) GDUtil_ToRad);
    java_register_method("GDUtil", "ToRad(double|)", (void*) GDUtil_ToRad);
    java_register_method("GDUtil", "ToRad@2", (void*) GDUtil_ToRad);
    java_register_method("GDUtil", "Time", (void*) GDUtil_Time);
    java_register_method("GDUtil", "Time(String|)", (void*) GDUtil_Time);
    java_register_method("GDUtil", "Time@2", (void*) GDUtil_Time);
    java_register_method("GDUtil", "TimeFromStart", (void*) GDUtil_TimeFromStart);
    java_register_method("GDUtil", "TimeFromStart()", (void*) GDUtil_TimeFromStart);
    java_register_method("GDUtil", "TimeFromStart@1", (void*) GDUtil_TimeFromStart);
    java_register_method("GDUtil", "NewLine", (void*) GDUtil_NewLine);
    java_register_method("GDUtil", "NewLine()", (void*) GDUtil_NewLine);
    java_register_method("GDUtil", "NewLine@1", (void*) GDUtil_NewLine);
    java_register_method("GDUtil", "LastTouchId", (void*) GDUtil_LastTouchId);
    java_register_method("GDUtil", "LastTouchId()", (void*) GDUtil_LastTouchId);
    java_register_method("GDUtil", "LastTouchId@1", (void*) GDUtil_LastTouchId);
    java_register_method("GDUtil", "LastEndedTouchId", (void*) GDUtil_LastEndedTouchId);
    java_register_method("GDUtil", "LastEndedTouchId()", (void*) GDUtil_LastEndedTouchId);
    java_register_method("GDUtil", "LastEndedTouchId@1", (void*) GDUtil_LastEndedTouchId);
    java_register_method("GDUtil", "StartedTouchCount", (void*) GDUtil_StartedTouchCount);
    java_register_method("GDUtil", "StartedTouchCount()", (void*) GDUtil_StartedTouchCount);
    java_register_method("GDUtil", "StartedTouchCount@1", (void*) GDUtil_StartedTouchCount);
    java_register_method("GDUtil", "StartedTouchId", (void*) GDUtil_StartedTouchId);
    java_register_method("GDUtil", "StartedTouchId(int|)", (void*) GDUtil_StartedTouchId);
    java_register_method("GDUtil", "StartedTouchId@2", (void*) GDUtil_StartedTouchId);
    java_register_method("GDUtil", "TouchX", (void*) GDUtil_TouchX2);
    java_register_method("GDUtil", "TouchX(int|)", (void*) GDUtil_TouchX2);
    java_register_method("GDUtil", "TouchX@2", (void*) GDUtil_TouchX2);
    java_register_method("GDUtil", "TouchY", (void*) GDUtil_TouchY2);
    java_register_method("GDUtil", "TouchY(int|)", (void*) GDUtil_TouchY2);
    java_register_method("GDUtil", "TouchY@2", (void*) GDUtil_TouchY2);
    java_register_method("GDUtil", "TouchX(int|String|int|)", (void*) GDUtil_TouchX4);
    java_register_method("GDUtil", "TouchX@4", (void*) GDUtil_TouchX4);
    java_register_method("GDUtil", "TouchY(int|String|int|)", (void*) GDUtil_TouchY4);
    java_register_method("GDUtil", "TouchY@4", (void*) GDUtil_TouchY4);
    java_register_method("GDUtil", "ToNumber", (void*) GDUtil_ToNumber);
    java_register_method("GDUtil", "ToNumber(String|)", (void*) GDUtil_ToNumber);
    java_register_method("GDUtil", "ToNumber@2", (void*) GDUtil_ToNumber);
    java_register_method("GDUtil", "StrLength", (void*) GDUtil_StrLength);
    java_register_method("GDUtil", "StrLength(String|)", (void*) GDUtil_StrLength);
    java_register_method("GDUtil", "StrLength@2", (void*) GDUtil_StrLength);
    java_register_method("GDUtil", "StrFind", (void*) GDUtil_StrFind);
    java_register_method("GDUtil", "StrFind(String|String|)", (void*) GDUtil_StrFind);
    java_register_method("GDUtil", "StrFind@3", (void*) GDUtil_StrFind);
    java_register_method("GDUtil", "StrReplaceAll", (void*) GDUtil_StrReplaceAll);
    java_register_method("GDUtil", "StrReplaceAll(String|String|String|)", (void*) GDUtil_StrReplaceAll);
    java_register_method("GDUtil", "StrReplaceAll@4", (void*) GDUtil_StrReplaceAll);
    java_register_method("GDUtil", "SubStr", (void*) GDUtil_SubStr);
    java_register_method("GDUtil", "SubStr(String|int|int|)", (void*) GDUtil_SubStr);
    java_register_method("GDUtil", "SubStr@4", (void*) GDUtil_SubStr);
    java_register_method("GDUtil", "ToString", (void*) GDUtil_ToString2_1);
    java_register_method("GDUtil", "ToString(String|)", (void*) GDUtil_ToString2_1);
    java_register_method("GDUtil", "ToString@2_1", (void*) GDUtil_ToString2_1);
    java_register_method("GDUtil", "ToString(int|)", (void*) GDUtil_ToString2_2);
    java_register_method("GDUtil", "ToString@2_2", (void*) GDUtil_ToString2_2);
    java_register_method("GDUtil", "ToString(long|)", (void*) GDUtil_ToString2_3);
    java_register_method("GDUtil", "ToString@2_3", (void*) GDUtil_ToString2_3);
    java_register_method("GDUtil", "LargeNumberToString", (void*) GDUtil_LargeNumberToString2_1);
    java_register_method("GDUtil", "LargeNumberToString(long|)", (void*) GDUtil_LargeNumberToString2_1);
    java_register_method("GDUtil", "LargeNumberToString@2_1", (void*) GDUtil_LargeNumberToString2_1);
    java_register_method("GDUtil", "LargeNumberToString(float|)", (void*) GDUtil_LargeNumberToString2_2);
    java_register_method("GDUtil", "LargeNumberToString@2_2", (void*) GDUtil_LargeNumberToString2_2);
    java_register_method("GDUtil", "ToString(float|)", (void*) GDUtil_ToString2_4);
    java_register_method("GDUtil", "ToString@2_4", (void*) GDUtil_ToString2_4);
    java_register_method("GDUtil", "ToNotString", (void*) GDUtil_ToNotString);
    java_register_method("GDUtil", "ToNotString(int|)", (void*) GDUtil_ToNotString);
    java_register_method("GDUtil", "ToNotString@2", (void*) GDUtil_ToNotString);
    registered = true;
}

static void GDUtil_initFields(GDUtil* this) {
    J_S(J_SET(this->commonSeps, J_X(CommonSeps_getInstance())));
    J_S(J_SET(this->smallIntegerSingletonFactory, J_X(SmallIntegerSingletonFactory_getInstance())));
    J_S(J_SET(this->randomFactory, J_X(MyRandomFactory_getInstance())));
    J_S(J_SET(this->gameGlobalsFactory, J_X(GameGlobalsFactory_getInstance())));
    J_S(J_SET(this->gameTickDisplayInfoSingleton, J_X(GameTickDisplayInfoSingleton_getInstance())));
    J_S(J_SET(this->globalsGameTickTimeDelayHelper, J_X(({ GameTickTimeDelayHelper_staticInit(); GameTickTimeDelayHelper_new(J_X(java_current_time_millis())); }))));
    
    J_S(J_SET(this->resizeMode, ""));
    
    
    J_S(J_SET(this->currentSceneName, ""));
    J_S(J_SET(this->fStringMaker, J_X(StringMaker_new())));
}

void GDUtil_init(GDUtil* this) {
    GDUtil_register();
    GDUtil_staticInit();
    GDUtil_initFields(this);
}

GDUtil* GDUtil_new(void) {
    GDUtil* this = JAVA_NEW(GDUtil);
    GDUtil_init(this);
    return this;
}


GDUtil* GDUtil_getInstance(void) {
    GDUtil_staticInit();
        return J_X(J_LS(GDUtil_staticInit(), GDUtil_instance));
}


double GDUtil_TimeDelta(GDUtil* this) {
        return J_X(J_X(((double) J_L(J_F(this->globalsGameTickTimeDelayHelper)->timeDelta)) * .001));
}


void GDUtil_setAdaptResolution(GDUtil* this, bool enabled, int32_t projectWidth, int32_t projectHeight) {
        if (J_X(enabled && J_X(J_F(this->resolutionWidth) == 0))) {
            J_S(((typeof(&GDUtil_setResolution)) java_virtual_method(this, "setResolution", "setResolution(int|int|)", (void*) &GDUtil_setResolution))(this, projectWidth, projectHeight));
        }
        J_S(J_SET(this->adaptResolution, enabled));
}


void GDUtil_setResizeMode(GDUtil* this, const char* mode) {
        J_S(J_SET(this->resizeMode, mode));
}


bool GDUtil_mouseInsideCanvas(GDUtil* this) {
        int32_t x = J_X(J_X(((typeof(&GDUtil_MouseX1)) java_virtual_method(this, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(this)));
        int32_t y = J_X(J_X(((typeof(&GDUtil_MouseY1)) java_virtual_method(this, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(this)));
        return J_X(J_X(J_X(x >= 0 && y >= 0 && J_X(x < J_X(((typeof(&GDUtil_ScreenWidth)) java_virtual_method(this, "ScreenWidth", "ScreenWidth()", (void*) &GDUtil_ScreenWidth))(this)))) && J_X(y < J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); })))));
}


void GDUtil_setResolution(GDUtil* this, int32_t width, int32_t height) {
        if (width > 0 && height > 0) {
            J_S(J_SET(this->resolutionWidth, width));
            J_S(J_SET(this->resolutionHeight, height));
        }
}


void GDUtil_resetResolution(GDUtil* this) {
        J_S(J_SET(this->adaptResolution, false));
        J_S(J_SET(this->resizeMode, ""));
        J_S(J_SET(this->resolutionWidth, 0));
        J_S(J_SET(this->resolutionHeight, 0));
}


int32_t GDUtil_ScreenWidth(GDUtil* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); })));
}


void GDUtil_setCurrentSceneName(GDUtil* this, const char* name) {
        J_S(J_SET(this->currentSceneName, name));
}


const char* GDUtil_CurrentSceneName(GDUtil* this) {
        return J_X(J_F(this->currentSceneName));
}


int32_t GDUtil_SceneWindowWidth(GDUtil* this) {
        int32_t physical = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); })));
        int32_t other = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); })));
        if (J_X(J_X(J_X(J_X(J_F(this->adaptResolution) && J_X(J_F(this->resolutionHeight) > 0)) && physical > 0) && other > 0) && (J_X(J_X(java_string_equals("adaptWidth", J_F(this->resizeMode))) || (J_X(J_X(java_string_equals("scaleOuter", J_F(this->resizeMode))) && J_X(J_X(((int64_t) physical) * ((int64_t) J_F(this->resolutionHeight))) > J_X(((int64_t) other) * ((int64_t) J_F(this->resolutionWidth)))))))))) {
            return J_X(J_X(((int32_t) (J_X(java_int64_divide(J_X(J_X(((int64_t) J_F(this->resolutionHeight))) * ((int64_t) physical)), ((int64_t) other)))))));
        }
        return J_X(J_X((J_X(J_F(this->resolutionWidth) > 0) ? J_F(this->resolutionWidth) : physical)));
}


float GDUtil_getWindowHeightScale(GDUtil* this, int32_t designHeight) {
        int32_t height = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); })));
        return (height > 0 ? (((float) height)) / ((float) designHeight) : 1.0f);
}


int32_t GDUtil_SceneWindowHeight(GDUtil* this) {
        int32_t physical = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); })));
        int32_t other = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameTickDisplayInfoSingleton)); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); })));
        if (J_X(J_X(J_X(J_X(J_F(this->adaptResolution) && J_X(J_F(this->resolutionWidth) > 0)) && physical > 0) && other > 0) && (J_X(J_X(java_string_equals("adaptHeight", J_F(this->resizeMode))) || (J_X(J_X(java_string_equals("scaleOuter", J_F(this->resizeMode))) && J_X(J_X(((int64_t) physical) * ((int64_t) J_F(this->resolutionWidth))) > J_X(((int64_t) other) * ((int64_t) J_F(this->resolutionHeight)))))))))) {
            return J_X(J_X(((int32_t) (J_X(java_int64_divide(J_X(J_X(((int64_t) J_F(this->resolutionWidth))) * ((int64_t) physical)), ((int64_t) other)))))));
        }
        return J_X(J_X((J_X(J_F(this->resolutionHeight) > 0) ? J_F(this->resolutionHeight) : physical)));
}


BasicColor* GDUtil_createTint(GDUtil* this, int32_t argb) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_X(BasicColorFactory_getInstance())); ((typeof(&BasicColorFactory_createInstanceA)) java_virtual_method(c23_receiver, "createInstanceA", "createInstanceA(int|int|)", (void*) &BasicColorFactory_createInstanceA))(c23_receiver, argb & ((int32_t) 0xff000000u), argb & 0xffffff); })));
}


int32_t GDUtil_RandomInRange(GDUtil* this, int32_t a, int32_t b) {
        return J_X(J_X(J_X(JAVA_MIN(a, b)) + J_X(GDUtil_Random(this, J_X(JAVA_ABS(b - a))))));
}


int32_t GDUtil_CameraBorderLeft1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, "", 0))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)) / 2); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderLeft2(GDUtil* this, const char* layer) {
        return J_X(J_X(((typeof(&GDUtil_CameraBorderLeft3)) java_virtual_method(this, "CameraBorderLeft@3", "CameraBorderLeft(String|int|)", (void*) &GDUtil_CameraBorderLeft3))(this, layer, 0)));
}


int32_t GDUtil_CameraBorderTop2(GDUtil* this, const char* layer) {
        return J_X(J_X(((typeof(&GDUtil_CameraBorderTop3)) java_virtual_method(this, "CameraBorderTop@3", "CameraBorderTop(String|int|)", (void*) &GDUtil_CameraBorderTop3))(this, layer, 0)));
}


int32_t GDUtil_CameraBorderBottom2(GDUtil* this, const char* layer) {
        return J_X(J_X(((typeof(&GDUtil_CameraBorderBottom3)) java_virtual_method(this, "CameraBorderBottom@3", "CameraBorderBottom(String|int|)", (void*) &GDUtil_CameraBorderBottom3))(this, layer, 0)));
}


double GDUtil_CameraZoom(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X((J_X(GDSceneGlobals_hasCurrent()) ? J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, layer); })) : 1.0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderLeft3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, layer, camera))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)) / 2); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderTop3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, layer, camera))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)) / 2); })));
}


int32_t GDUtil_CameraBorderRight3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraBorderLeft3)) java_virtual_method(this, "CameraBorderLeft@3", "CameraBorderLeft(String|int|)", (void*) &GDUtil_CameraBorderLeft3))(this, layer, camera))); jo1 + J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderBottom3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraBorderTop3)) java_virtual_method(this, "CameraBorderTop@3", "CameraBorderTop(String|int|)", (void*) &GDUtil_CameraBorderTop3))(this, layer, camera))); jo1 + J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderTop1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, "", 0))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)) / 2); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderRight1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraBorderLeft1)) java_virtual_method(this, "CameraBorderLeft@1", "CameraBorderLeft()", (void*) &GDUtil_CameraBorderLeft1))(this))); jo1 + J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderRight2(GDUtil* this, const char* layer) {
        int32_t width = J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)));
        return J_X(J_X(J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, layer, 0)) - width / 2) + width));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraBorderBottom1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_CameraBorderTop1)) java_virtual_method(this, "CameraBorderTop@1", "CameraBorderTop()", (void*) &GDUtil_CameraBorderTop1))(this))); jo1 + J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)); })));
}


int32_t GDUtil_CursorX1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseX1)) java_virtual_method(this, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(this))); jo1 + J_X(((typeof(&GDUtil_CameraBorderLeft1)) java_virtual_method(this, "CameraBorderLeft@1", "CameraBorderLeft()", (void*) &GDUtil_CameraBorderLeft1))(this)); })));
}


int32_t GDUtil_CursorY1(GDUtil* this) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseY1)) java_virtual_method(this, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(this))); jo1 + J_X(((typeof(&GDUtil_CameraBorderTop1)) java_virtual_method(this, "CameraBorderTop@1", "CameraBorderTop()", (void*) &GDUtil_CameraBorderTop1))(this)); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CursorX3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseX1)) java_virtual_method(this, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(this))); jo1 + J_X(((typeof(&GDUtil_CameraBorderLeft3)) java_virtual_method(this, "CameraBorderLeft@3", "CameraBorderLeft(String|int|)", (void*) &GDUtil_CameraBorderLeft3))(this, layer, camera)); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CursorY3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseY1)) java_virtual_method(this, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(this))); jo1 + J_X(((typeof(&GDUtil_CameraBorderTop3)) java_virtual_method(this, "CameraBorderTop@3", "CameraBorderTop(String|int|)", (void*) &GDUtil_CameraBorderTop3))(this, layer, camera)); })));
}


int32_t GDUtil_Random2_1(GDUtil* this, int32_t range) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->randomFactory)); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, range + 1); })));
}


double GDUtil_DistanceBetweenPositions(GDUtil* this, double x, double y, double otherX, double otherY) {
        double dx = otherX - x;
        double dy = otherY - y;
        return J_X(J_X(sqrt(dx * dx + dy * dy)));
}


int32_t GDUtil_lerp(GDUtil* this, int32_t start, int32_t end, double fraction) {
        return J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) start) + (((double) end) - ((double) start)) * fraction)))));
}


double GDUtil_RandomWithStep4_1(GDUtil* this, double min, double max, double step) {
        if (max <= min || step <= 0.0) {
            return min;
        }
        double intervals = (max - min) / step;
        double choices = J_X(J_X(J_X(floor(J_X(intervals + J_X(java_math_ulp(intervals))))) + 1.0));
        return J_X(J_X(JAVA_MIN(max, J_X(min + J_X(J_X(floor(J_X(J_X(((double) rand() / RAND_MAX)) * choices))) * step)))));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_RandomWithStep4_2(GDUtil* this, int32_t min, int32_t max, int32_t step) {
        if (max <= min) {
            return min;
        }
        int64_t stride = J_X(J_X(JAVA_MAX(1, step)));
        int64_t choices = J_X(J_X(J_X(java_int64_divide((((int64_t) max) - ((int64_t) min)), stride)) + 1LL));
        if (J_X(choices <= ((int64_t) J_X((Integer_staticInit(), Integer_MAX_VALUE))))) {
            return J_X(J_X(JAVA_TO_INT32((J_X(min + J_X(J_X(GDUtil_Random(this, ((int32_t) choices) - 1)) * stride))))));
        }
        return J_X(J_X(((int32_t) (J_X(((int64_t) min) + J_X(J_X(java_double_to_int64((J_X(J_X(((double) rand() / RAND_MAX)) * ((double) choices))))) * stride))))));
}


float GDUtil_RandomFloat(GDUtil* this, double range) {
        if (range <= 0.0) {
            return 0.0f;
        }
        return J_X(J_X(GDUtil_Random(this, range)));
}


// Java overloaded method: C needs a different name
float GDUtil_Random2_2(GDUtil* this, double range) {
        return J_X(J_X((J_X(((float) J_X(({ void* c23_receiver = (void*) (J_F(this->randomFactory)); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, J_X(java_double_to_int32((range * 1000.0)))); }))))) / 1000.0f));
}


float GDUtil_RandomFloatInRange3_1(GDUtil* this, double min, double max) {
        double next = (max - min);
        float nextF = ((float) next) * 1000.0f;
        int32_t nextI = J_X(J_X(JAVA_ROUND(nextF)));
        int32_t random = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->randomFactory)); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, nextI); })));
        float randomF = ((float) random);
        float result = ((float) min) + (randomF / 1000.0f);
        return result;
}


// Java overloaded method: C needs a different name
float GDUtil_RandomFloatInRange3_2(GDUtil* this, float min, float max) {
        float nextF = (max - min) * 1000.0f;
        int32_t nextI = J_X(J_X(JAVA_ROUND(nextF)));
        int32_t random = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->randomFactory)); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, nextI); })));
        float randomF = ((float) random);
        float result = min + (randomF / 1000.0f);
        return result;
}


int32_t GDUtil_Variable2_1(GDUtil* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
float GDUtil_Variable2_2(GDUtil* this, float value) {
        return value;
}


// Java overloaded method: C needs a different name
double GDUtil_Variable2_3(GDUtil* this, double value) {
        return value;
}


// Java overloaded method: C needs a different name
const char* GDUtil_Variable2_4(GDUtil* this, const char* value) {
        return J_X(value);
}


const char* GDUtil_VariableString2_1(GDUtil* this, const char* string) {
        return J_X(string);
}


// Java overloaded method: C needs a different name
const char* GDUtil_VariableString2_2(GDUtil* this, void* anyType) {
        return J_X(J_X(java_to_string(anyType)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_VariableString2_3(GDUtil* this, int32_t value) {
        return value;
}


int32_t GDUtil_VariableChildCount2_1(GDUtil* this, const char** array) {
        return J_X(J_X(java_array_length(array)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_VariableChildCount2_2(GDUtil* this, int32_t* array) {
        return J_X(J_X(java_array_length(array)));
}


const char* GDUtil_GlobalVariable2_1(GDUtil* this, const char* value) {
        return J_X(value);
}


// Java overloaded method: C needs a different name
float GDUtil_GlobalVariable2_2(GDUtil* this, float value) {
        return value;
}


// Java overloaded method: C needs a different name
int64_t GDUtil_GlobalVariable2_3(GDUtil* this, int64_t value) {
        return value;
}


// Java overloaded method: C needs a different name
int32_t GDUtil_GlobalVariable2_4(GDUtil* this, int32_t value) {
        return value;
}


const char* GDUtil_GlobalVariableString2_1(GDUtil* this, int32_t value) {
        return J_X(J_X(java_string_of(value)));
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVariableString2_2(GDUtil* this, int64_t value) {
        return J_X(J_X(java_string_of(value)));
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVariableString2_3(GDUtil* this, const char* value) {
        return J_X(value);
}


int32_t GDUtil_GlobalVariableChildCount2_1(GDUtil* this, const char** array) {
        return J_X(J_X(java_array_length(array)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_GlobalVariableChildCount2_2(GDUtil* this, int32_t* array) {
        return J_X(J_X(java_array_length(array)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_GlobalVariableChildCount2_3(GDUtil* this, int64_t* array) {
        return J_X(J_X(java_array_length(array)));
}


const char* GDUtil_GlobalVarToJSON2_1(GDUtil* this, const char* value) {
        return J_X(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVarToJSON2_2(GDUtil* this, int32_t value) {
        return J_X(J_X(java_string_of(value)));
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVarToJSON2_3(GDUtil* this, int64_t value) {
        return J_X(J_X(java_string_of(value)));
}


int32_t GDUtil_ToJSONType(GDUtil* this, GDStructure* value) {
        return J_X(J_X(({ void* c23_receiver = (void*) (value); ((typeof(&GDStructure_getJSONType)) java_virtual_method(c23_receiver, "getJSONType", "getJSONType()", (void*) &GDStructure_getJSONType))(c23_receiver); })));
}


const char* GDUtil_ToJSON2_1(GDUtil* this, GDStructure* value) {
        return J_X(J_X(({ void* c23_receiver = (void*) (value); ((typeof(&GDStructure_toJSONAsString)) java_virtual_method(c23_receiver, "toJSONAsString", "toJSONAsString()", (void*) &GDStructure_toJSONAsString))(c23_receiver); })));
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_2(GDUtil* this, const char* value) {
        return J_X(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_3(GDUtil* this, int32_t value) {
        return J_X(J_X(java_string_of(value)));
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_4(GDUtil* this, int64_t value) {
        return J_X(J_X(java_string_of(value)));
}


int32_t GDUtil_SceneInstancesCount(GDUtil* this, int32_t size) {
        return size;
}


int32_t GDUtil_MouseX1(GDUtil* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->gameGlobalsFactory)->point)); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); })));
}


int32_t GDUtil_MouseY1(GDUtil* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->gameGlobalsFactory)->point)); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_MouseX3(GDUtil* this, const char* layer, int32_t camera) {
        double zoom = J_X(J_X((J_X(GDSceneGlobals_hasCurrent()) ? J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, layer); })) : 1.0)));
        int32_t offset = J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseX1)) java_virtual_method(this, "MouseX@1", "MouseX()", (void*) &GDUtil_MouseX1))(this))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)) / 2); })));
        return J_X(J_X(({ auto jo2 = J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, layer, camera))); jo2 + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) offset) / zoom)))); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_MouseY3(GDUtil* this, const char* layer, int32_t camera) {
        double zoom = J_X(J_X((J_X(GDSceneGlobals_hasCurrent()) ? J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraZoom)) java_virtual_method(c23_receiver, "cameraZoom", "cameraZoom(String|)", (void*) &GDInstructionState_cameraZoom))(c23_receiver, layer); })) : 1.0)));
        int32_t offset = J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_MouseY1)) java_virtual_method(this, "MouseY@1", "MouseY()", (void*) &GDUtil_MouseY1))(this))); jo1 - J_X(J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)) / 2); })));
        return J_X(J_X(({ auto jo2 = J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, layer, camera))); jo2 + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) offset) / zoom)))); })));
}


int32_t GDUtil_CameraCenterX1(GDUtil* this) {
        return J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, "", 0)));
}


int32_t GDUtil_CameraCenterY1(GDUtil* this) {
        return J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, "", 0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraCenterX2(GDUtil* this, const char* layer) {
        return J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, layer, 0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraCenterY2(GDUtil* this, const char* layer) {
        return J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, layer, 0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraCenterX3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, layer, camera)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraCenterY3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(((typeof(&GDUtil_CameraY)) java_virtual_method(this, "CameraY", "CameraY(String|int|)", (void*) &GDUtil_CameraY))(this, layer, camera)));
}


int32_t GDUtil_CameraX1(GDUtil* this) {
        return J_X(J_X(((typeof(&GDUtil_CameraX3)) java_virtual_method(this, "CameraX@3", "CameraX(String|int|)", (void*) &GDUtil_CameraX3))(this, "", 0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraX3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X((J_X((J_X(GDSceneGlobals_hasCurrent()) ? J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, layer); })) : 0)))); jo1 + J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)) / 2); })));
}


int32_t GDUtil_CameraY(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(({ auto jo1 = J_X((J_X((J_X(GDSceneGlobals_hasCurrent()) ? J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, layer); })) : 0)))); jo1 + J_X(J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)) / 2); })));
}


int32_t GDUtil_CameraWidth1(GDUtil* this) {
        return J_X(J_X(((typeof(&GDUtil_CameraWidth3)) java_virtual_method(this, "CameraWidth@3", "CameraWidth(String|int|)", (void*) &GDUtil_CameraWidth3))(this, "", 0)));
}


int32_t GDUtil_CameraHeight1(GDUtil* this) {
        return J_X(J_X(((typeof(&GDUtil_CameraHeight3)) java_virtual_method(this, "CameraHeight@3", "CameraHeight(String|int|)", (void*) &GDUtil_CameraHeight3))(this, "", 0)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraWidth3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(((typeof(&GDUtil_SceneWindowWidth)) java_virtual_method(this, "SceneWindowWidth", "SceneWindowWidth()", (void*) &GDUtil_SceneWindowWidth))(this)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_CameraHeight3(GDUtil* this, const char* layer, int32_t camera) {
        return J_X(J_X(((typeof(&GDUtil_SceneWindowHeight)) java_virtual_method(this, "SceneWindowHeight", "SceneWindowHeight()", (void*) &GDUtil_SceneWindowHeight))(this)));
}


int64_t GDUtil_TimerElapsedTime(GDUtil* this, TimeDelayHelper* timeDelayHelper) {
        return J_X(J_X(J_X(({ void* c23_receiver = (void*) (timeDelayHelper); ((typeof(&TimeDelayHelper_getElapsed)) java_virtual_method(c23_receiver, "getElapsed", "getElapsed(long|)", (void*) &TimeDelayHelper_getElapsed))(c23_receiver, J_L(J_F(this->globalsGameTickTimeDelayHelper)->lastStartTime)); })) / 1000LL));
}


int32_t GDUtil_GetArgumentAsNumber(GDUtil* this, int32_t value) {
        return value;
}


int32_t GDUtil_trunc(GDUtil* this, double value) {
        return J_X(J_X(java_double_to_int32(value)));
}


int32_t GDUtil_floor2_1(GDUtil* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
float GDUtil_floor2_2(GDUtil* this, int64_t value) {
        return ((float) value);
}


// Java overloaded method: C needs a different name
float GDUtil_floor2_3(GDUtil* this, float value) {
        return J_X(J_X(((float) J_X(floor(((double) value))))));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_floor2_4(GDUtil* this, double value) {
        return J_X(J_X(java_double_to_int32(J_X(floor(value)))));
}


float GDUtil_mod3_1(GDUtil* this, double value, double mod) {
        return ((float) (__builtin_fmod(value, mod)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_mod3_2(GDUtil* this, int32_t value, int32_t mod) {
        return J_X(J_X(java_int32_remainder(value, mod)));
}


double GDUtil_XFromAngleAndDistance(GDUtil* this, double degrees, double distance) {
        return J_X(J_X(distance * J_X(cos(J_X(((degrees) * 3.14159265358979323846 / 180.0))))));
}


double GDUtil_YFromAngleAndDistance(GDUtil* this, double degrees, double distance) {
        return J_X(J_X(distance * J_X(sin(J_X(((degrees) * 3.14159265358979323846 / 180.0))))));
}


double GDUtil_AngleDifference(GDUtil* this, double first, double second) {
        return J_X(J_X(java_math_IEEEremainder(first - second, 360.0)));
}


double GDUtil_AngleBetweenPositions(GDUtil* this, double x1, double y1, double x2, double y2) {
        return J_X(J_X(((J_X(atan2(y2 - y1, x2 - x1))) * 180.0 / 3.14159265358979323846)));
}


int32_t GDUtil_clamp(GDUtil* this, int32_t value, int32_t minimum, int32_t maximum) {
        return J_X(J_X(JAVA_MIN(maximum, J_X(JAVA_MAX(minimum, value)))));
}


int32_t GDUtil_round2_1(GDUtil* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
int64_t GDUtil_round2_2(GDUtil* this, int64_t value) {
        return value;
}


// Java overloaded method: C needs a different name
int64_t GDUtil_round2_3(GDUtil* this, double value) {
        return J_X(J_X(JAVA_ROUND(value)));
}


// Java overloaded method: C needs a different name
float GDUtil_round2_4(GDUtil* this, float value) {
        return J_X(J_X(((float) J_X(JAVA_ROUND(value)))));
}


int32_t GDUtil_abs2_1(GDUtil* this, int32_t value) {
        return J_X(J_X(JAVA_ABS(value)));
}


// Java overloaded method: C needs a different name
double GDUtil_abs2_2(GDUtil* this, double value) {
        return J_X(J_X(JAVA_ABS(value)));
}


// Java overloaded method: C needs a different name
float GDUtil_abs2_3(GDUtil* this, float value) {
        return J_X(J_X(JAVA_ABS(value)));
}


double GDUtil_log2(GDUtil* this, int32_t value) {
        return J_X(J_X(log(((double) value))));
}


double GDUtil_sqrt(GDUtil* this, double value) {
        return J_X(J_X(sqrt(value)));
}


double GDUtil_sin(GDUtil* this, double angle) {
        return J_X(J_X(sin(angle)));
}


double GDUtil_cos(GDUtil* this, double angle) {
        return J_X(J_X(cos(angle)));
}


double GDUtil_min3_1(GDUtil* this, double first, double second) {
        return J_X(J_X(JAVA_MIN(first, second)));
}


double GDUtil_max3_1(GDUtil* this, double first, double second) {
        return J_X(J_X(JAVA_MAX(first, second)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_min3_2(GDUtil* this, int32_t min, int32_t max) {
        return J_X(J_X(JAVA_MIN(min, max)));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_max3_2(GDUtil* this, int32_t min, int32_t max) {
        return J_X(J_X(JAVA_MAX(min, max)));
}


int32_t GDUtil_ceil(GDUtil* this, double value) {
        return J_X(J_X(java_double_to_int32(J_X(ceil(value)))));
}


double GDUtil_ToRad(GDUtil* this, double angdeg) {
        return angdeg;
}


int64_t GDUtil_Time(GDUtil* this, const char* field) {
        J_VAR(Date*, now, J_X(Date_new()));
        {
            J_VAR(const char*, c23Text1, field);
            switch (J_X((J_X(java_string_equals(c23Text1, "timestamp")) ? 0 : J_X((J_X(java_string_equals(c23Text1, "hour")) ? 1 : J_X((J_X(java_string_equals(c23Text1, "min")) ? 2 : J_X((J_X(java_string_equals(c23Text1, "sec")) ? 3 : J_X((J_X(java_string_equals(c23Text1, "mday")) ? 4 : J_X((J_X(java_string_equals(c23Text1, "mon")) ? 5 : J_X((J_X(java_string_equals(c23Text1, "year")) ? 6 : J_X((J_X(java_string_equals(c23Text1, "wday")) ? 7 : J_X((J_X(java_string_equals(c23Text1, "yday")) ? 8 : -1))))))))))))))))))) {
                case 0:
                    return J_X(J_X(Date_getTime(now)));
                case 1:
                    return J_X(((int64_t) J_X(Date_getHours(now))));
                case 2:
                    return J_X(((int64_t) J_X(Date_getMinutes(now))));
                case 3:
                    return J_X(((int64_t) J_X(Date_getSeconds(now))));
                case 4:
                    return J_X(((int64_t) J_X(Date_getDate(now))));
                case 5:
                    return J_X(((int64_t) J_X(Date_getMonth(now))));
                case 6:
                    return J_X(((int64_t) J_X(Date_getYear(now))));
                case 7:
                    return J_X(((int64_t) J_X(Date_getDay(now))));
                case 8:
                    return J_X(J_X((J_X(({ auto jo1 = J_X(J_X(Date_getTime(now))); jo1 - J_X(Date_getTime(J_X(Date_new(J_X(Date_getYear(now)), 0, 0)))); }))) / 86400000LL));
                default:
                    return 0LL;
            }
        }
}


int64_t GDUtil_TimeFromStart(GDUtil* this) {
        return J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->globalsGameTickTimeDelayHelper)); ((typeof(&GameTickTimeDelayHelper_getTimeFromStart)) java_virtual_method(c23_receiver, "getTimeFromStart", "getTimeFromStart()", (void*) &GameTickTimeDelayHelper_getTimeFromStart))(c23_receiver); })) / 100LL));
}


const char* GDUtil_NewLine(GDUtil* this) {
        return J_X(J_L(J_F(this->commonSeps)->NEW_LINE));
}


int32_t GDUtil_LastTouchId(GDUtil* this) {
        return 0;
}


int32_t GDUtil_LastEndedTouchId(GDUtil* this) {
        return 0;
}


int32_t GDUtil_StartedTouchCount(GDUtil* this) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_startedTouches)) java_virtual_method(c23_receiver, "startedTouches", "startedTouches()", (void*) &GDInstructionState_startedTouches))(c23_receiver); })));
}


int32_t GDUtil_StartedTouchId(GDUtil* this, int32_t index) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_startedId)) java_virtual_method(c23_receiver, "startedId", "startedId(int|)", (void*) &GDInstructionState_startedId))(c23_receiver, index); })));
}


int32_t GDUtil_TouchX2(GDUtil* this, int32_t touchId) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_touchCoordinate)) java_virtual_method(c23_receiver, "touchCoordinate", "touchCoordinate(int|boolean|)", (void*) &GDInstructionState_touchCoordinate))(c23_receiver, touchId, true); })));
}


int32_t GDUtil_TouchY2(GDUtil* this, int32_t touchId) {
        return J_X(J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_touchCoordinate)) java_virtual_method(c23_receiver, "touchCoordinate", "touchCoordinate(int|boolean|)", (void*) &GDInstructionState_touchCoordinate))(c23_receiver, touchId, false); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_TouchX4(GDUtil* this, int32_t touchId, const char* name, int32_t unknown) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_TouchX2)) java_virtual_method(this, "TouchX@2", "TouchX(int|)", (void*) &GDUtil_TouchX2))(this, touchId))); jo1 + J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraLeft)) java_virtual_method(c23_receiver, "cameraLeft", "cameraLeft(String|)", (void*) &GDInstructionState_cameraLeft))(c23_receiver, name); })); })));
}


// Java overloaded method: C needs a different name
int32_t GDUtil_TouchY4(GDUtil* this, int32_t touchId, const char* name, int32_t unknown) {
        return J_X(J_X(({ auto jo1 = J_X(J_X(((typeof(&GDUtil_TouchY2)) java_virtual_method(this, "TouchY@2", "TouchY(int|)", (void*) &GDUtil_TouchY2))(this, touchId))); jo1 + J_X(({ void* c23_receiver = (void*) (J_L(J_X(GDSceneGlobals_current())->instructions)); ((typeof(&GDInstructionState_cameraTop)) java_virtual_method(c23_receiver, "cameraTop", "cameraTop(String|)", (void*) &GDInstructionState_cameraTop))(c23_receiver, name); })); })));
}


float GDUtil_ToNumber(GDUtil* this, const char* string) {
        return J_X(J_X(java_parse_float(string)));
}


int32_t GDUtil_StrLength(GDUtil* this, const char* string) {
        return J_X(J_X(((int32_t) strlen(string))));
}


int32_t GDUtil_StrFind(GDUtil* this, const char* string, const char* key) {
        return J_X(J_X(java_string_indexOf(string, key)));
}


const char* GDUtil_StrReplaceAll(GDUtil* this, const char* string, const char* find, const char* replace) {
        return J_X(J_X(java_string_replace(string, find, replace)));
}


const char* GDUtil_SubStr(GDUtil* this, const char* string, int32_t startIndex, int32_t endIndex) {
        return J_X(J_X(java_substring(string, startIndex, endIndex)));
}


const char* GDUtil_ToString2_1(GDUtil* this, const char* value) {
        return J_X(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_2(GDUtil* this, int32_t value) {
        if (J_X(J_X(GDUtil_abs(this, value)) > 499)) {
            return J_X(J_X(java_string_of(value)));
        } else {
            return J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->smallIntegerSingletonFactory)); ((typeof(&SmallIntegerSingletonFactory_getString)) java_virtual_method(c23_receiver, "getString", "getString(int|)", (void*) &SmallIntegerSingletonFactory_getString))(c23_receiver, value); })));
        }
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_3(GDUtil* this, int64_t value) {
        return J_X(J_X(java_string_of(value)));
}


const char* GDUtil_LargeNumberToString2_1(GDUtil* this, int64_t value) {
        return J_X(J_X(java_string_of(value)));
}


// Java overloaded method: C needs a different name
const char* GDUtil_LargeNumberToString2_2(GDUtil* this, float value) {
        return J_X(J_X(java_string_of(J_X(java_double_to_int64(value)))));
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_4(GDUtil* this, float value) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->fStringMaker)); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, J_X(({ void* c23_receiver = (void*) (J_F(this->fStringMaker)); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); }))); }));
        return J_X(J_X(java_to_string(J_X(({ void* c23_receiver = (void*) (J_F(this->fStringMaker)); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, value); })))));
}


int32_t GDUtil_ToNotString(GDUtil* this, int32_t value) {
        return value;
}

