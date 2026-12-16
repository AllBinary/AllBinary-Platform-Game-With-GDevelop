// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/animation/special/SpecialAnimation.h"
#include "org/allbinary/game/input/GameInputStrings.h"
#include "org/allbinary/game/input/PlayerGameInput.h"
#include "org/allbinary/game/input/PlayerInput.h"
#include "org/allbinary/game/input/event/GameKeyEvent.h"
#include "org/allbinary/layer/AllBinaryLayerManager.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif







void GDGameInputProcessor_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameInputProcessor_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameInputProcessor", nullptr);
    java_register_method("GDGameInputProcessor", "<new>", (void*) GDGameInputProcessor_new);
    java_register_method("GDGameInputProcessor", "process", (void*) GDGameInputProcessor_process);
    java_register_method("GDGameInputProcessor", "process(AllBinaryLayerManager|Animation|)", (void*) GDGameInputProcessor_process);
    java_register_method("GDGameInputProcessor", "process@3", (void*) GDGameInputProcessor_process);
    java_register_method("GDGameInputProcessor", "processInput", (void*) GDGameInputProcessor_processInput);
    java_register_method("GDGameInputProcessor", "processInput(AllBinaryLayerManager|)", (void*) GDGameInputProcessor_processInput);
    java_register_method("GDGameInputProcessor", "processInput@2", (void*) GDGameInputProcessor_processInput);
    java_register_method("GDGameInputProcessor", "getPlayerGameInput", (void*) GDGameInputProcessor_getPlayerGameInput);
    java_register_method("GDGameInputProcessor", "getPlayerGameInput()", (void*) GDGameInputProcessor_getPlayerGameInput);
    java_register_method("GDGameInputProcessor", "getPlayerGameInput@1", (void*) GDGameInputProcessor_getPlayerGameInput);
    java_register_method("GDGameInputProcessor", "getGameKeyEventList", (void*) GDGameInputProcessor_getGameKeyEventList);
    java_register_method("GDGameInputProcessor", "getGameKeyEventList()", (void*) GDGameInputProcessor_getGameKeyEventList);
    java_register_method("GDGameInputProcessor", "getGameKeyEventList@1", (void*) GDGameInputProcessor_getGameKeyEventList);
}

static void GDGameInputProcessor_initFields(GDGameInputProcessor* this) {
    this->logUtil = LogUtil_getInstance();
    this->gameInputStrings = GameInputStrings_getInstance();
    this->gameKeyEventList = BasicArrayListD_new();
    this->removalGameKeyEventList = BasicArrayListD_new();
    this->keyEventList = BasicArrayListD_new();
    this->removalKeyEventList = BasicArrayListD_new();
    this->playerGameInput = PlayerInput_new(this->keyEventList, this->removalKeyEventList, this->gameKeyEventList, this->removalGameKeyEventList, 0);
}

void GDGameInputProcessor_init(GDGameInputProcessor* this) {
    GDGameInputProcessor_register();
    GDGameInputProcessor_staticInit();
    GDGameInputProcessor_initFields(this);
}

GDGameInputProcessor* GDGameInputProcessor_new(void) {
    GDGameInputProcessor* this = java_object_alloc(sizeof(GDGameInputProcessor), "GDGameInputProcessor");
    GDGameInputProcessor_init(this);
    return this;
}


// throws Exception
void GDGameInputProcessor_process(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation) {
        if (specialAnimation == SpecialAnimation_getInstance()) {
            return;
        }
        GDSceneGlobals* globals = ({ void* c23_receiver = (void*) ((((GDSpecialAnimation*) specialAnimation))); ((typeof(&GDSpecialAnimation_getGlobals)) java_virtual_method(c23_receiver, "getGlobals", "getGlobals()", (void*) &GDSpecialAnimation_getGlobals))(c23_receiver); });
        GameKeyEvent* gameKeyEvent = nullptr;
        int32_t size = ({ void* c23_receiver = (void*) (this->gameKeyEventList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size; index++) {
            gameKeyEvent = ((GameKeyEvent*) ({ void* c23_receiver = (void*) (this->gameKeyEventList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            JAVA_CALL(globals->inputProcessorArray[({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); })], processEvent, allbinaryLayerManager, gameKeyEvent);
        }
        int32_t size2 = ({ void* c23_receiver = (void*) (this->removalGameKeyEventList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size2; index++) {
            gameKeyEvent = ((GameKeyEvent*) ({ void* c23_receiver = (void*) (this->removalGameKeyEventList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }));
            JAVA_CALL(globals->inputProcessorArray[({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); })], processReleasedEvent, allbinaryLayerManager, gameKeyEvent);
        }
        int32_t keyAsInteger = 0;
        int32_t size3 = ({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        if (size3 > 0) {
            keyAsInteger = ((int32_t) java_unbox_int64_nullable(({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })));
            JAVA_CALL(globals->anyKeyProcessorArray[0], process, allbinaryLayerManager, keyAsInteger);
        }
        for (int32_t index = 0; index < size3; index++) {
            keyAsInteger = ((int32_t) java_unbox_int64_nullable(({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })));
            JAVA_CALL(globals->unmappedInputProcessorArray[Integer_intValue(keyAsInteger)], process, allbinaryLayerManager, keyAsInteger);
        }
        int32_t size4 = ({ void* c23_receiver = (void*) (this->removalKeyEventList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size4; index++) {
            keyAsInteger = ((int32_t) java_unbox_int64_nullable(({ void* c23_receiver = (void*) (this->removalKeyEventList); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); })));
            JAVA_CALL(globals->unmappedInputProcessorArray[Integer_intValue(keyAsInteger)], processReleased, allbinaryLayerManager, keyAsInteger);
        }
        ((typeof(&GDGameInputProcessor_processInput)) java_virtual_method(this, "processInput", "processInput(AllBinaryLayerManager|)", (void*) &GDGameInputProcessor_processInput))(this, allbinaryLayerManager);
}


// throws Exception
void GDGameInputProcessor_processInput(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager) {
        JAVA_TRY_NAMED(c23_frame_N71427) {
            ({ void* c23_receiver = (void*) (this->playerGameInput); ((typeof(&GameInput_update)) java_virtual_method(c23_receiver, "update", "update()", (void*) &GameInput_update))(c23_receiver); });
        } JAVA_CATCH(Exception, e) {
            CommonStrings* commonStrings = CommonStrings_getInstance();
            ({ void* c23_receiver = (void*) (this->logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, commonStrings->EXCEPTION, this, this->gameInputStrings->PROCESS_INPUT); });
        } JAVA_END_TRY;
}


PlayerGameInput* GDGameInputProcessor_getPlayerGameInput(GDGameInputProcessor* this) {
        return this->playerGameInput;
}


BasicArrayList* GDGameInputProcessor_getGameKeyEventList(GDGameInputProcessor* this) {
        return this->gameKeyEventList;
}

