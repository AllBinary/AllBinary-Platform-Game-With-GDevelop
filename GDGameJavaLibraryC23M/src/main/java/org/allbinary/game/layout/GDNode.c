// Generated Code Do Not Modify
#include "org/allbinary/game/layout/GDNode.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/input/motion/gesture/MotionGestureInput.h"
#include "org/allbinary/input/motion/gesture/observer/MotionGestureEvent.h"
#include "org/allbinary/logic/NullUtil.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/thread/NullRunnable.h"
#if __has_include("org/allbinary/game/layout/GDNodeStatsFactory.h")
#include "org/allbinary/game/layout/GDNodeStatsFactory.h"
#endif
#if __has_include("org/allbinary/game/layout/BaseGDNodeStats.h")
#include "org/allbinary/game/layout/BaseGDNodeStats.h"
#endif
#if __has_include("org/allbinary/game/layout/GDObject.h")
#include "org/allbinary/game/layout/GDObject.h"
#endif
#if __has_include("org/allbinary/logic/NullUtil.h")
#include "org/allbinary/logic/NullUtil.h"
#endif


JAVA_REFS_OF(GDNode, nullptr, JAVA_FIELD_OFFSET(GDNode, logUtil), JAVA_FIELD_OFFSET(GDNode, commonStrings), JAVA_FIELD_OFFSET(GDNode, nodeStatsFactory), JAVA_FIELD_OFFSET(GDNode, currentRunnable), JAVA_FIELD_OFFSET(GDNode, matchedForElse), JAVA_FIELD_OFFSET(GDNode, name), -1);







































static void GDNode_staticInitBody(void) {
}

void GDNode_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layout.GDNode", GDNode_staticInitBody);
}

void GDNode_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDNode", nullptr);
    java_register_class_name("GDNode", "org.allbinary.game.layout.GDNode");
    java_register_method("GDNode", "init", (void*) GDNode_initMethod);
    java_register_method("GDNode", "init()", (void*) GDNode_initMethod);
    java_register_method("GDNode", "init@1", (void*) GDNode_initMethod);
    java_register_method("GDNode", "reset", (void*) GDNode_reset);
    java_register_method("GDNode", "reset()", (void*) GDNode_reset);
    java_register_method("GDNode", "reset@1", (void*) GDNode_reset);
    java_register_method("GDNode", "process", (void*) GDNode_process);
    java_register_method("GDNode", "process()", (void*) GDNode_process);
    java_register_method("GDNode", "process@1", (void*) GDNode_process);
    java_register_method("GDNode", "processExtensionParams", (void*) GDNode_processExtensionParams);
    java_register_method("GDNode", "processExtensionParams(Any[]|int[]|long[]|float[]|)", (void*) GDNode_processExtensionParams);
    java_register_method("GDNode", "processExtensionParams@5", (void*) GDNode_processExtensionParams);
    java_register_method("GDNode", "processStats", (void*) GDNode_processStats);
    java_register_method("GDNode", "processStats()", (void*) GDNode_processStats);
    java_register_method("GDNode", "processStats@1", (void*) GDNode_processStats);
    java_register_method("GDNode", "processStatsE", (void*) GDNode_processStatsE);
    java_register_method("GDNode", "processStatsE()", (void*) GDNode_processStatsE);
    java_register_method("GDNode", "processStatsE@1", (void*) GDNode_processStatsE);
    java_register_method("GDNode", "processReleased", (void*) GDNode_processReleased1);
    java_register_method("GDNode", "processReleased()", (void*) GDNode_processReleased1);
    java_register_method("GDNode", "processReleased@1", (void*) GDNode_processReleased1);
    java_register_method("GDNode", "processReleasedStats", (void*) GDNode_processReleasedStats1);
    java_register_method("GDNode", "processReleasedStats()", (void*) GDNode_processReleasedStats1);
    java_register_method("GDNode", "processReleasedStats@1", (void*) GDNode_processReleasedStats1);
    java_register_method("GDNode", "processGameKey", (void*) GDNode_processGameKey);
    java_register_method("GDNode", "processGameKey(GameKeyEvent|)", (void*) GDNode_processGameKey);
    java_register_method("GDNode", "processGameKey@2", (void*) GDNode_processGameKey);
    java_register_method("GDNode", "processReleased(GameKeyEvent|)", (void*) GDNode_processReleased2_1);
    java_register_method("GDNode", "processReleased@2_1", (void*) GDNode_processReleased2_1);
    java_register_method("GDNode", "processKeyAsInteger", (void*) GDNode_processKeyAsInteger);
    java_register_method("GDNode", "processKeyAsInteger(Integer|)", (void*) GDNode_processKeyAsInteger);
    java_register_method("GDNode", "processKeyAsInteger@2", (void*) GDNode_processKeyAsInteger);
    java_register_method("GDNode", "processReleased(Integer|)", (void*) GDNode_processReleased2_2);
    java_register_method("GDNode", "processReleased@2_2", (void*) GDNode_processReleased2_2);
    java_register_method("GDNode", "processMotion", (void*) GDNode_processMotion);
    java_register_method("GDNode", "processMotion(MotionGestureEvent|MotionGestureInput|)", (void*) GDNode_processMotion);
    java_register_method("GDNode", "processMotion@3", (void*) GDNode_processMotion);
    java_register_method("GDNode", "processScrolling", (void*) GDNode_processScrolling);
    java_register_method("GDNode", "processScrolling(MotionGestureEvent|MotionGestureInput|)", (void*) GDNode_processScrolling);
    java_register_method("GDNode", "processScrolling@3", (void*) GDNode_processScrolling);
    java_register_method("GDNode", "processMotionStats", (void*) GDNode_processMotionStats);
    java_register_method("GDNode", "processMotionStats(MotionGestureEvent|)", (void*) GDNode_processMotionStats);
    java_register_method("GDNode", "processMotionStats@2", (void*) GDNode_processMotionStats);
    java_register_method("GDNode", "processIndex", (void*) GDNode_processIndex);
    java_register_method("GDNode", "processIndex(int|)", (void*) GDNode_processIndex);
    java_register_method("GDNode", "processIndex@2", (void*) GDNode_processIndex);
    java_register_method("GDNode", "processIndexStats", (void*) GDNode_processIndexStats);
    java_register_method("GDNode", "processIndexStats(int|)", (void*) GDNode_processIndexStats);
    java_register_method("GDNode", "processIndexStats@2", (void*) GDNode_processIndexStats);
    java_register_method("GDNode", "processEnd", (void*) GDNode_processEnd);
    java_register_method("GDNode", "processEnd()", (void*) GDNode_processEnd);
    java_register_method("GDNode", "processEnd@1", (void*) GDNode_processEnd);
    java_register_method("GDNode", "processIndexEnd", (void*) GDNode_processIndexEnd);
    java_register_method("GDNode", "processIndexEnd(int|int|)", (void*) GDNode_processIndexEnd);
    java_register_method("GDNode", "processIndexEnd@3", (void*) GDNode_processIndexEnd);
    java_register_method("GDNode", "processEndStats", (void*) GDNode_processEndStats);
    java_register_method("GDNode", "processEndStats()", (void*) GDNode_processEndStats);
    java_register_method("GDNode", "processEndStats@1", (void*) GDNode_processEndStats);
    java_register_method("GDNode", "processCreate", (void*) GDNode_processCreate);
    java_register_method("GDNode", "processCreate()", (void*) GDNode_processCreate);
    java_register_method("GDNode", "processCreate@1", (void*) GDNode_processCreate);
    java_register_method("GDNode", "processCreateWithGDObject", (void*) GDNode_processCreateWithGDObject);
    java_register_method("GDNode", "processCreateWithGDObject(GDObject|)", (void*) GDNode_processCreateWithGDObject);
    java_register_method("GDNode", "processCreateWithGDObject@2", (void*) GDNode_processCreateWithGDObject);
    java_register_method("GDNode", "processCreateByName", (void*) GDNode_processCreateByName);
    java_register_method("GDNode", "processCreateByName(GDObject|String|int|)", (void*) GDNode_processCreateByName);
    java_register_method("GDNode", "processCreateByName@4", (void*) GDNode_processCreateByName);
    java_register_method("GDNode", "processCreateGD", (void*) GDNode_processCreateGD);
    java_register_method("GDNode", "processCreateGD(GDGameLayer[]|)", (void*) GDNode_processCreateGD);
    java_register_method("GDNode", "processCreateGD@2", (void*) GDNode_processCreateGD);
    java_register_method("GDNode", "processCreateStats", (void*) GDNode_processCreateStats);
    java_register_method("GDNode", "processCreateStats(GDObject|)", (void*) GDNode_processCreateStats);
    java_register_method("GDNode", "processCreateStats@2", (void*) GDNode_processCreateStats);
    java_register_method("GDNode", "processReleasedStats(GDObject|)", (void*) GDNode_processReleasedStats2);
    java_register_method("GDNode", "processReleasedStats@2", (void*) GDNode_processReleasedStats2);
    java_register_method("GDNode", "processGD", (void*) GDNode_processGD);
    java_register_method("GDNode", "processGD(GDGameLayer[]|)", (void*) GDNode_processGD);
    java_register_method("GDNode", "processGD@2", (void*) GDNode_processGD);
    java_register_method("GDNode", "processGDStats", (void*) GDNode_processGDStats);
    java_register_method("GDNode", "processGDStats(GDGameLayer[]|)", (void*) GDNode_processGDStats);
    java_register_method("GDNode", "processGDStats@2", (void*) GDNode_processGDStats);
    java_register_method("GDNode", "processGDGameLayer", (void*) GDNode_processGDGameLayer);
    java_register_method("GDNode", "processGDGameLayer(GDGameLayer|int|int|)", (void*) GDNode_processGDGameLayer);
    java_register_method("GDNode", "processGDGameLayer@4", (void*) GDNode_processGDGameLayer);
    java_register_method("GDNode", "processGDObject", (void*) GDNode_processGDObject);
    java_register_method("GDNode", "processGDObject(GDObject|int|int|)", (void*) GDNode_processGDObject);
    java_register_method("GDNode", "processGDObject@4", (void*) GDNode_processGDObject);
    java_register_method("GDNode", "processSub", (void*) GDNode_processSub);
    java_register_method("GDNode", "processSub()", (void*) GDNode_processSub);
    java_register_method("GDNode", "processSub@1", (void*) GDNode_processSub);
    java_register_method("GDNode", "processMotionSub", (void*) GDNode_processMotionSub);
    java_register_method("GDNode", "processMotionSub(MotionGestureEvent|MotionGestureInput|)", (void*) GDNode_processMotionSub);
    java_register_method("GDNode", "processMotionSub@3", (void*) GDNode_processMotionSub);
    java_register_method("GDNode", "processArraySub", (void*) GDNode_processArraySub);
    java_register_method("GDNode", "processArraySub(GDGameLayer[]|)", (void*) GDNode_processArraySub);
    java_register_method("GDNode", "processArraySub@2", (void*) GDNode_processArraySub);
    java_register_method("GDNode", "processC", (void*) GDNode_processC);
    java_register_method("GDNode", "processC()", (void*) GDNode_processC);
    java_register_method("GDNode", "processC@1", (void*) GDNode_processC);
    java_register_method("GDNode", "getReturnValue", (void*) GDNode_getReturnValue);
    java_register_method("GDNode", "getReturnValue()", (void*) GDNode_getReturnValue);
    java_register_method("GDNode", "getReturnValue@1", (void*) GDNode_getReturnValue);
    java_register_method("GDNode", "getName", (void*) GDNode_getName);
    java_register_method("GDNode", "getName()", (void*) GDNode_getName);
    java_register_method("GDNode", "getName@1", (void*) GDNode_getName);
    registered = true;
}

static void GDNode_initFields(GDNode* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->commonStrings, J_X(CommonStrings_getInstance())));
    J_S(J_SET(this->nodeStatsFactory, J_X(GDNodeStatsFactory_getInstance())));
    J_S(J_SET(this->currentRunnable, J_X(NullRunnable_getInstance())));
    
    
}


void GDNode_init(GDNode* this, int32_t name) {
    GDNode_register();
    GDNode_staticInit();
    GDNode_initFields(this);
        J_S(J_SET(this->name, name));
        J_S(((typeof(&GDNode_initMethod)) java_virtual_method(this, "init", "init()", (void*) &GDNode_initMethod))(this));
}

GDNode* GDNode_new(int32_t name) {
    GDNode* this = JAVA_NEW(GDNode);
    GDNode_init(this, name);
    return this;
}


void GDNode_initMethod(GDNode* this) {
}


void GDNode_reset(GDNode* this) {
        J_S(J_SET(this->currentRunnable, J_X(NullRunnable_getInstance())));
}


// throws Exception
bool GDNode_process(GDNode* this) {
        return true;
}


bool GDNode_processExtensionParams(GDNode* this, void** objecArray, int32_t* intArray, int64_t* longArray, float* floatArray) {
        return true;
}


void GDNode_processStats(GDNode* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 2, J_F(this->name)); }));
}


void GDNode_processStatsE(GDNode* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 3, J_F(this->name)); }));
}


// throws Exception
bool GDNode_processReleased1(GDNode* this) {
        J_S(((typeof(&GDNode_processReleasedStats1)) java_virtual_method(this, "processReleasedStats@1", "processReleasedStats()", (void*) &GDNode_processReleasedStats1))(this));
        return true;
}


void GDNode_processReleasedStats1(GDNode* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 4, J_F(this->name)); }));
}


// throws Exception
bool GDNode_processGameKey(GDNode* this, GameKeyEvent* gameKeyEvent) {
        return false;
}


// throws Exception
// Java overloaded method: C needs a different name
bool GDNode_processReleased2_1(GDNode* this, GameKeyEvent* gameKeyEvent) {
        return false;
}


// throws Exception
bool GDNode_processKeyAsInteger(GDNode* this, int32_t keyAsInteger) {
        return false;
}


// throws Exception
// Java overloaded method: C needs a different name
bool GDNode_processReleased2_2(GDNode* this, int32_t keyAsInteger) {
        return false;
}


// throws Exception
bool GDNode_processMotion(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) {
        return false;
}


// throws Exception
bool GDNode_processScrolling(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) {
        return false;
}


void GDNode_processMotionStats(GDNode* this, MotionGestureEvent* motionGestureEvent) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 5, J_F(this->name)); }));
}


// throws Exception
bool GDNode_processIndex(GDNode* this, int32_t index) {
        return false;
}


// throws Exception
void GDNode_processIndexStats(GDNode* this, int32_t index) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 6, J_F(this->name)); }));
}


// throws Exception
void GDNode_processEnd(GDNode* this) {
}


// throws Exception
void GDNode_processIndexEnd(GDNode* this, int32_t index, int32_t createIndex) {
}


// throws Exception
void GDNode_processEndStats(GDNode* this) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 7, J_F(this->name)); }));
}


// throws Exception
bool GDNode_processCreate(GDNode* this) {
        if (true) {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
        return true;
}


// throws Exception
bool GDNode_processCreateWithGDObject(GDNode* this, GDObject* gdObject) {
        if (true) {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
        return true;
}


// throws Exception
bool GDNode_processCreateByName(GDNode* this, GDObject* gdObject, const char* createString, int32_t createIndex) {
        if (true) {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
        return true;
}


// throws Exception
bool GDNode_processCreateGD(GDNode* this, GDGameLayer** gameLayerArray) {
        if (true) {
            java_throw(J_X(java_exception_new("RuntimeException")));
        }
        return true;
}


void GDNode_processCreateStats(GDNode* this, GDObject* gdObject) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 10, J_F(this->name)); }));
}


// Java overloaded method: C needs a different name
void GDNode_processReleasedStats2(GDNode* this, GDObject* gdObject) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 11, J_F(this->name)); }));
}


// throws Exception
bool GDNode_processGD(GDNode* this, GDGameLayer** gameLayerArray) {
        J_S(((typeof(&GDNode_processGDStats)) java_virtual_method(this, "processGDStats", "processGDStats(GDGameLayer[]|)", (void*) &GDNode_processGDStats))(this, gameLayerArray));
        return false;
}


void GDNode_processGDStats(GDNode* this, GDGameLayer** gameLayerArray) {
        J_S(({ void* c23_receiver = (void*) (J_F(this->nodeStatsFactory)); ((typeof(&BaseGDNodeStats_push)) java_virtual_method(c23_receiver, "push", "push(int|int|)", (void*) &BaseGDNodeStats_push))(c23_receiver, 14, J_F(this->name)); }));
}


void GDNode_processGDGameLayer(GDNode* this, GDGameLayer* gameLayer, int32_t x, int32_t y) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


void GDNode_processGDObject(GDNode* this, GDObject* gdObject, int32_t x, int32_t y) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


// throws Exception
void GDNode_processSub(GDNode* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


// throws Exception
void GDNode_processMotionSub(GDNode* this, MotionGestureEvent* motionGestureEvent, MotionGestureInput* lastMotionGestureInput) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


// throws Exception
void GDNode_processArraySub(GDNode* this, GDGameLayer** gameLayerArray) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


// throws Exception
bool GDNode_processC(GDNode* this) {
        java_throw(J_X(java_exception_new("RuntimeException")));
}


void* GDNode_getReturnValue(GDNode* this) {
        return J_X(JAVA_BOX(J_L(J_X(NullUtil_getInstance())->NULL_OBJECT)));
}


int64_t GDNode_getName(GDNode* this) {
        return J_X(((int64_t) J_F(this->name)));
}

