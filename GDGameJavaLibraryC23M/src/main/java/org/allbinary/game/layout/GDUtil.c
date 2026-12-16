// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDUtil.h"
#include "org/allbinary/canvas/GameGlobalsFactory.h"
#include "org/allbinary/game/configuration/persistance/GDStructure.h"
#include "org/allbinary/game/rand/MyRandomFactory.h"
#include "org/allbinary/graphics/displayable/GameTickDisplayInfoSingleton.h"
#include "org/allbinary/logic/math/SmallIntegerSingletonFactory.h"
#include "org/allbinary/logic/string/StringMaker.h"
#include "org/allbinary/string/CommonSeps.h"
#include "org/allbinary/time/GameTickTimeDelayHelper.h"
#include "org/allbinary/time/TimeDelayHelper.h"
#if __has_include("org/allbinary/logic/string/StringMaker.h")
#include "org/allbinary/logic/string/StringMaker.h"
#endif


static GDUtil* GDUtil_instance;













































































void GDUtil_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
    GDUtil_instance = GDUtil_new();
}

void GDUtil_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDUtil", nullptr);
    java_register_method("GDUtil", "<new>", (void*) GDUtil_new);
    java_register_method("GDUtil", "TimeDelta", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "TimeDelta()", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "TimeDelta@1", (void*) GDUtil_TimeDelta);
    java_register_method("GDUtil", "SceneWindowWidth", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "SceneWindowWidth()", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "SceneWindowWidth@1", (void*) GDUtil_SceneWindowWidth);
    java_register_method("GDUtil", "SceneWindowHeight", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "SceneWindowHeight()", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "SceneWindowHeight@1", (void*) GDUtil_SceneWindowHeight);
    java_register_method("GDUtil", "Random", (void*) GDUtil_Random2_1);
    java_register_method("GDUtil", "Random(int|)", (void*) GDUtil_Random2_1);
    java_register_method("GDUtil", "Random@2_1", (void*) GDUtil_Random2_1);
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
    java_register_method("GDUtil", "GlobalVariableString", (void*) GDUtil_GlobalVariableString);
    java_register_method("GDUtil", "GlobalVariableString(String|)", (void*) GDUtil_GlobalVariableString);
    java_register_method("GDUtil", "GlobalVariableString@2", (void*) GDUtil_GlobalVariableString);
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
    java_register_method("GDUtil", "CameraX", (void*) GDUtil_CameraX);
    java_register_method("GDUtil", "CameraX(String|int|)", (void*) GDUtil_CameraX);
    java_register_method("GDUtil", "CameraX@3", (void*) GDUtil_CameraX);
    java_register_method("GDUtil", "CameraY", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraY(String|int|)", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraY@3", (void*) GDUtil_CameraY);
    java_register_method("GDUtil", "CameraWidth", (void*) GDUtil_CameraWidth);
    java_register_method("GDUtil", "CameraWidth(String|int|)", (void*) GDUtil_CameraWidth);
    java_register_method("GDUtil", "CameraWidth@3", (void*) GDUtil_CameraWidth);
    java_register_method("GDUtil", "TimerElapsedTime", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "TimerElapsedTime(TimeDelayHelper|)", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "TimerElapsedTime@2", (void*) GDUtil_TimerElapsedTime);
    java_register_method("GDUtil", "floor", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor(int|)", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor@2_1", (void*) GDUtil_floor2_1);
    java_register_method("GDUtil", "floor(long|)", (void*) GDUtil_floor2_2);
    java_register_method("GDUtil", "floor@2_2", (void*) GDUtil_floor2_2);
    java_register_method("GDUtil", "floor(float|)", (void*) GDUtil_floor2_3);
    java_register_method("GDUtil", "floor@2_3", (void*) GDUtil_floor2_3);
    java_register_method("GDUtil", "mod", (void*) GDUtil_mod);
    java_register_method("GDUtil", "mod(int|int|)", (void*) GDUtil_mod);
    java_register_method("GDUtil", "mod@3", (void*) GDUtil_mod);
    java_register_method("GDUtil", "round", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round(int|)", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round@2_1", (void*) GDUtil_round2_1);
    java_register_method("GDUtil", "round(long|)", (void*) GDUtil_round2_2);
    java_register_method("GDUtil", "round@2_2", (void*) GDUtil_round2_2);
    java_register_method("GDUtil", "round(float|)", (void*) GDUtil_round2_3);
    java_register_method("GDUtil", "round@2_3", (void*) GDUtil_round2_3);
    java_register_method("GDUtil", "abs", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs(int|)", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs@2_1", (void*) GDUtil_abs2_1);
    java_register_method("GDUtil", "abs(float|)", (void*) GDUtil_abs2_2);
    java_register_method("GDUtil", "abs@2_2", (void*) GDUtil_abs2_2);
    java_register_method("GDUtil", "log2", (void*) GDUtil_log2);
    java_register_method("GDUtil", "log2(int|)", (void*) GDUtil_log2);
    java_register_method("GDUtil", "log2@2", (void*) GDUtil_log2);
    java_register_method("GDUtil", "sin", (void*) GDUtil_sin);
    java_register_method("GDUtil", "sin(double|)", (void*) GDUtil_sin);
    java_register_method("GDUtil", "sin@2", (void*) GDUtil_sin);
    java_register_method("GDUtil", "cos", (void*) GDUtil_cos);
    java_register_method("GDUtil", "cos(double|)", (void*) GDUtil_cos);
    java_register_method("GDUtil", "cos@2", (void*) GDUtil_cos);
    java_register_method("GDUtil", "min", (void*) GDUtil_min);
    java_register_method("GDUtil", "min(int|int|)", (void*) GDUtil_min);
    java_register_method("GDUtil", "min@3", (void*) GDUtil_min);
    java_register_method("GDUtil", "max", (void*) GDUtil_max);
    java_register_method("GDUtil", "max(int|int|)", (void*) GDUtil_max);
    java_register_method("GDUtil", "max@3", (void*) GDUtil_max);
    java_register_method("GDUtil", "ceil", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ceil(double|)", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ceil@2", (void*) GDUtil_ceil);
    java_register_method("GDUtil", "ToRad", (void*) GDUtil_ToRad);
    java_register_method("GDUtil", "ToRad(double|)", (void*) GDUtil_ToRad);
    java_register_method("GDUtil", "ToRad@2", (void*) GDUtil_ToRad);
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
    java_register_method("GDUtil", "TouchX", (void*) GDUtil_TouchX);
    java_register_method("GDUtil", "TouchX(int|String|int|)", (void*) GDUtil_TouchX);
    java_register_method("GDUtil", "TouchX@4", (void*) GDUtil_TouchX);
    java_register_method("GDUtil", "TouchY", (void*) GDUtil_TouchY);
    java_register_method("GDUtil", "TouchY(int|String|int|)", (void*) GDUtil_TouchY);
    java_register_method("GDUtil", "TouchY@4", (void*) GDUtil_TouchY);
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
}

static void GDUtil_initFields(GDUtil* this) {
    this->commonSeps = CommonSeps_getInstance();
    this->smallIntegerSingletonFactory = SmallIntegerSingletonFactory_getInstance();
    this->randomFactory = MyRandomFactory_getInstance();
    this->gameGlobalsFactory = GameGlobalsFactory_getInstance();
    this->gameTickDisplayInfoSingleton = GameTickDisplayInfoSingleton_getInstance();
    this->globalsGameTickTimeDelayHelper = GameTickTimeDelayHelper_new(java_current_time_millis());
    this->fStringMaker = StringMaker_new();
}

void GDUtil_init(GDUtil* this) {
    GDUtil_register();
    GDUtil_staticInit();
    GDUtil_initFields(this);
}

GDUtil* GDUtil_new(void) {
    GDUtil* this = java_object_alloc(sizeof(GDUtil), "GDUtil");
    GDUtil_init(this);
    return this;
}


GDUtil* GDUtil_getInstance(void) {
    GDUtil_staticInit();
        return (GDUtil_staticInit(), GDUtil_instance);
}


double GDUtil_TimeDelta(GDUtil* this) {
        return ((double) this->globalsGameTickTimeDelayHelper->timeDelta) * .001;
}


int32_t GDUtil_SceneWindowWidth(GDUtil* this) {
        return ({ void* c23_receiver = (void*) (this->gameTickDisplayInfoSingleton); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); });
}


int32_t GDUtil_SceneWindowHeight(GDUtil* this) {
        return ({ void* c23_receiver = (void*) (this->gameTickDisplayInfoSingleton); ((typeof(&GameTickDisplayInfoSingleton_getLastHeight)) java_virtual_method(c23_receiver, "getLastHeight", "getLastHeight()", (void*) &GameTickDisplayInfoSingleton_getLastHeight))(c23_receiver); });
}


int32_t GDUtil_Random2_1(GDUtil* this, int32_t range) {
        return ({ void* c23_receiver = (void*) (this->randomFactory); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, range + 1); });
}


// Java overloaded method: C needs a different name
float GDUtil_Random2_2(GDUtil* this, double range) {
        return (((float) ({ void* c23_receiver = (void*) (this->randomFactory); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, ((int32_t) (range * 1000.0))); }))) / 1000.0f;
}


float GDUtil_RandomFloatInRange3_1(GDUtil* this, double min, double max) {
        double next = (max - min);
        float nextF = ((float) next) * 1000.0f;
        int32_t nextI = ((int64_t) llround(nextF));
        int32_t random = ({ void* c23_receiver = (void*) (this->randomFactory); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, nextI); });
        float randomF = ((float) random);
        float result = ((float) min) + (randomF / 1000.0f);
        return result;
}


// Java overloaded method: C needs a different name
float GDUtil_RandomFloatInRange3_2(GDUtil* this, float min, float max) {
        float nextF = (max - min) * 1000.0f;
        int32_t nextI = ((int64_t) llround(nextF));
        int32_t random = ({ void* c23_receiver = (void*) (this->randomFactory); ((typeof(&MyRandomFactory_getAbsoluteNextInt)) java_virtual_method(c23_receiver, "getAbsoluteNextInt", "getAbsoluteNextInt(int|)", (void*) &MyRandomFactory_getAbsoluteNextInt))(c23_receiver, nextI); });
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
        return value;
}


const char* GDUtil_VariableString2_1(GDUtil* this, const char* string) {
        return string;
}


// Java overloaded method: C needs a different name
const char* GDUtil_VariableString2_2(GDUtil* this, void* anyType) {
        return java_string_of_object(anyType);
}


// Java overloaded method: C needs a different name
int32_t GDUtil_VariableString2_3(GDUtil* this, int32_t value) {
        return value;
}


int32_t GDUtil_VariableChildCount2_1(GDUtil* this, const char** array) {
        return java_array_length(array);
}


// Java overloaded method: C needs a different name
int32_t GDUtil_VariableChildCount2_2(GDUtil* this, int32_t* array) {
        return java_array_length(array);
}


const char* GDUtil_GlobalVariable2_1(GDUtil* this, const char* value) {
        return value;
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


const char* GDUtil_GlobalVariableString(GDUtil* this, const char* value) {
        return value;
}


int32_t GDUtil_GlobalVariableChildCount2_1(GDUtil* this, const char** array) {
        return java_array_length(array);
}


// Java overloaded method: C needs a different name
int32_t GDUtil_GlobalVariableChildCount2_2(GDUtil* this, int32_t* array) {
        return java_array_length(array);
}


// Java overloaded method: C needs a different name
int32_t GDUtil_GlobalVariableChildCount2_3(GDUtil* this, int64_t* array) {
        return java_array_length(array);
}


const char* GDUtil_GlobalVarToJSON2_1(GDUtil* this, const char* value) {
        return value;
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVarToJSON2_2(GDUtil* this, int32_t value) {
        return java_string_of(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_GlobalVarToJSON2_3(GDUtil* this, int64_t value) {
        return java_string_of(value);
}


int32_t GDUtil_ToJSONType(GDUtil* this, GDStructure* value) {
        return ({ void* c23_receiver = (void*) (value); ((typeof(&GDStructure_getJSONType)) java_virtual_method(c23_receiver, "getJSONType", "getJSONType()", (void*) &GDStructure_getJSONType))(c23_receiver); });
}


const char* GDUtil_ToJSON2_1(GDUtil* this, GDStructure* value) {
        return ({ void* c23_receiver = (void*) (value); ((typeof(&GDStructure_toJSONAsString)) java_virtual_method(c23_receiver, "toJSONAsString", "toJSONAsString()", (void*) &GDStructure_toJSONAsString))(c23_receiver); });
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_2(GDUtil* this, const char* value) {
        return value;
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_3(GDUtil* this, int32_t value) {
        return java_string_of(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToJSON2_4(GDUtil* this, int64_t value) {
        return java_string_of(value);
}


int32_t GDUtil_SceneInstancesCount(GDUtil* this, int32_t size) {
        return size;
}


int32_t GDUtil_MouseX1(GDUtil* this) {
        return ({ void* c23_receiver = (void*) (this->gameGlobalsFactory->point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
}


int32_t GDUtil_MouseY1(GDUtil* this) {
        return ({ void* c23_receiver = (void*) (this->gameGlobalsFactory->point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
}


// Java overloaded method: C needs a different name
int32_t GDUtil_MouseX3(GDUtil* this, const char* string, int32_t value) {
        return ({ void* c23_receiver = (void*) (this->gameGlobalsFactory->point); ((typeof(&GPoint_getX)) java_virtual_method(c23_receiver, "getX", "getX()", (void*) &GPoint_getX))(c23_receiver); });
}


// Java overloaded method: C needs a different name
int32_t GDUtil_MouseY3(GDUtil* this, const char* string, int32_t value) {
        return ({ void* c23_receiver = (void*) (this->gameGlobalsFactory->point); ((typeof(&GPoint_getY)) java_virtual_method(c23_receiver, "getY", "getY()", (void*) &GPoint_getY))(c23_receiver); });
}


int32_t GDUtil_CameraX(GDUtil* this, const char* string, int32_t value) {
        return 0;
}


int32_t GDUtil_CameraY(GDUtil* this, const char* string, int32_t value) {
        return 0;
}


int32_t GDUtil_CameraWidth(GDUtil* this, const char* string, int32_t value) {
        return ({ void* c23_receiver = (void*) (this->gameTickDisplayInfoSingleton); ((typeof(&GameTickDisplayInfoSingleton_getLastWidth)) java_virtual_method(c23_receiver, "getLastWidth", "getLastWidth()", (void*) &GameTickDisplayInfoSingleton_getLastWidth))(c23_receiver); });
}


int64_t GDUtil_TimerElapsedTime(GDUtil* this, TimeDelayHelper* timeDelayHelper) {
        return ({ void* c23_receiver = (void*) (timeDelayHelper); ((typeof(&TimeDelayHelper_getElapsed)) java_virtual_method(c23_receiver, "getElapsed", "getElapsed(long|)", (void*) &TimeDelayHelper_getElapsed))(c23_receiver, this->globalsGameTickTimeDelayHelper->lastStartTime); }) / 1000LL;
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
        return ((float) floor(((double) value)));
}


int32_t GDUtil_mod(GDUtil* this, int32_t value, int32_t mod) {
        return value % mod;
}


int32_t GDUtil_round2_1(GDUtil* this, int32_t value) {
        return value;
}


// Java overloaded method: C needs a different name
int64_t GDUtil_round2_2(GDUtil* this, int64_t value) {
        return value;
}


// Java overloaded method: C needs a different name
float GDUtil_round2_3(GDUtil* this, float value) {
        return ((float) ((int64_t) llround(value)));
}


int32_t GDUtil_abs2_1(GDUtil* this, int32_t value) {
        return ((value) < 0 ? -(value) : (value));
}


// Java overloaded method: C needs a different name
float GDUtil_abs2_2(GDUtil* this, float value) {
        return ((value) < 0 ? -(value) : (value));
}


double GDUtil_log2(GDUtil* this, int32_t value) {
        return log(((double) value));
}


double GDUtil_sin(GDUtil* this, double angle) {
        return sin(angle);
}


double GDUtil_cos(GDUtil* this, double angle) {
        return cos(angle);
}


int32_t GDUtil_min(GDUtil* this, int32_t min, int32_t max) {
        return ((min) < (max) ? (min) : (max));
}


int32_t GDUtil_max(GDUtil* this, int32_t min, int32_t max) {
        return ((min) > (max) ? (min) : (max));
}


int32_t GDUtil_ceil(GDUtil* this, double value) {
        return ((int32_t) ceil(value));
}


double GDUtil_ToRad(GDUtil* this, double angdeg) {
        return angdeg;
}


int64_t GDUtil_TimeFromStart(GDUtil* this) {
        return ({ void* c23_receiver = (void*) (this->globalsGameTickTimeDelayHelper); ((typeof(&GameTickTimeDelayHelper_getTimeFromStart)) java_virtual_method(c23_receiver, "getTimeFromStart", "getTimeFromStart()", (void*) &GameTickTimeDelayHelper_getTimeFromStart))(c23_receiver); }) / 100LL;
}


const char* GDUtil_NewLine(GDUtil* this) {
        return this->commonSeps->NEW_LINE;
}


int32_t GDUtil_LastTouchId(GDUtil* this) {
        return 0;
}


int32_t GDUtil_LastEndedTouchId(GDUtil* this) {
        return 0;
}


int32_t GDUtil_TouchX(GDUtil* this, int32_t touchId, const char* name, int32_t unknown) {
        return 0;
}


int32_t GDUtil_TouchY(GDUtil* this, int32_t touchId, const char* name, int32_t unknown) {
        return 0;
}


float GDUtil_ToNumber(GDUtil* this, const char* string) {
        return strtof(string, nullptr);
}


int32_t GDUtil_StrLength(GDUtil* this, const char* string) {
        return ((int32_t) strlen(string));
}


int32_t GDUtil_StrFind(GDUtil* this, const char* string, const char* key) {
        return java_string_indexOf(string, key);
}


const char* GDUtil_StrReplaceAll(GDUtil* this, const char* string, const char* find, const char* replace) {
        return java_string_replace(string, find, replace);
}


const char* GDUtil_SubStr(GDUtil* this, const char* string, int32_t startIndex, int32_t endIndex) {
        return java_substring(string, startIndex, endIndex);
}


const char* GDUtil_ToString2_1(GDUtil* this, const char* value) {
        return value;
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_2(GDUtil* this, int32_t value) {
        if (GDUtil_abs(this, value) > 499) {
            return java_string_of(value);
        } else {
            return ({ void* c23_receiver = (void*) (this->smallIntegerSingletonFactory); ((typeof(&SmallIntegerSingletonFactory_getString)) java_virtual_method(c23_receiver, "getString", "getString(int|)", (void*) &SmallIntegerSingletonFactory_getString))(c23_receiver, value); });
        }
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_3(GDUtil* this, int64_t value) {
        return java_string_of(value);
}


const char* GDUtil_LargeNumberToString2_1(GDUtil* this, int64_t value) {
        return java_string_of(value);
}


// Java overloaded method: C needs a different name
const char* GDUtil_LargeNumberToString2_2(GDUtil* this, float value) {
        return java_string_of(((int64_t) value));
}


// Java overloaded method: C needs a different name
const char* GDUtil_ToString2_4(GDUtil* this, float value) {
        ({ void* c23_receiver = (void*) (this->fStringMaker); ((typeof(&StringMaker_delete)) java_virtual_method(c23_receiver, "delete", "delete(int|int|)", (void*) &StringMaker_delete))(c23_receiver, 0, ({ void* c23_receiver = (void*) (this->fStringMaker); ((typeof(&StringMaker_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &StringMaker_length))(c23_receiver); })); });
        return java_string_of(({ void* c23_receiver = (void*) (this->fStringMaker); ((typeof(&StringMaker_appendfloat)) java_virtual_method(c23_receiver, "appendfloat", "appendfloat(float|)", (void*) &StringMaker_appendfloat))(c23_receiver, value); }));
}


int32_t GDUtil_ToNotString(GDUtil* this, int32_t value) {
        return value;
}

