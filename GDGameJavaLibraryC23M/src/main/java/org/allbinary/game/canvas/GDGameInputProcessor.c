// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDGameInputProcessor.h"
#include "javax/microedition/lcdui/Canvas.h"
#include "org/allbinary/animation/Animation.h"
#include "org/allbinary/game/input/GDRGameInputProcessor.h"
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
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSpecialAnimation.h")
#include "org/allbinary/game/canvas/GDSpecialAnimation.h"
#endif


// Deliver physical keys to the active scene, one edge per game tick.
typedef struct GDGameInputProcessor_PhysicalKey GDGameInputProcessor_PhysicalKey;
struct GDGameInputProcessor_PhysicalKey {
    int32_t code;
    ConcurrentLinkedQueue* edges;
    bool bound;
    bool held;
};
extern const JavaRefs GDGameInputProcessor_PhysicalKey_refs;


GDGameInputProcessor_PhysicalKey* GDGameInputProcessor_PhysicalKey_new(int32_t code);
    
void GDGameInputProcessor_PhysicalKey_init(GDGameInputProcessor_PhysicalKey* this, int32_t code);
    
    
#define GDGameInputProcessor_PhysicalKey_new1 GDGameInputProcessor_PhysicalKey_new
#define GDGameInputProcessor_PhysicalKey_init1 GDGameInputProcessor_PhysicalKey_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDGameInputProcessor_PhysicalKey_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDGameInputProcessor_PhysicalKey_register(void);

    
    
static bool GDGameInputProcessor_PhysicalKey_enqueue(GDGameInputProcessor_PhysicalKey* this, bool down);
    
static void GDGameInputProcessor_PhysicalKey_process(GDGameInputProcessor_PhysicalKey* this, GDSceneGlobals* globals, AllBinaryLayerManager* manager, GameKeyEvent* key);
static WeakHashMap* GDGameInputProcessor_LETTER_SCENES;
static ConcurrentLinkedQueue* GDGameInputProcessor_NO_LETTERS;
static ConcurrentLinkedQueue* GDGameInputProcessor_activeLetters;
static int32_t GDGameInputProcessor_boundLetters = 0;
static GDGameInputProcessor_PhysicalKey* GDGameInputProcessor_SPACE;
static GDGameInputProcessor_PhysicalKey* GDGameInputProcessor_CONTROL;
static GDGameInputProcessor_PhysicalKey* GDGameInputProcessor_RETURN;
static GDGameInputProcessor_PhysicalKey** GDGameInputProcessor_DIGITS;
JAVA_REFS_OF(GDGameInputProcessor, nullptr, JAVA_FIELD_OFFSET(GDGameInputProcessor, logUtil), JAVA_FIELD_OFFSET(GDGameInputProcessor, gameInputStrings), JAVA_FIELD_OFFSET(GDGameInputProcessor, heldLetters), JAVA_FIELD_OFFSET(GDGameInputProcessor, currentLetters), JAVA_FIELD_OFFSET(GDGameInputProcessor, digitEvents), JAVA_FIELD_OFFSET(GDGameInputProcessor, physicalSpace), JAVA_FIELD_OFFSET(GDGameInputProcessor, physicalControl), JAVA_FIELD_OFFSET(GDGameInputProcessor, gameKeyEventList), JAVA_FIELD_OFFSET(GDGameInputProcessor, removalGameKeyEventList), JAVA_FIELD_OFFSET(GDGameInputProcessor, keyEventList), JAVA_FIELD_OFFSET(GDGameInputProcessor, removalKeyEventList), JAVA_FIELD_OFFSET(GDGameInputProcessor, playerGameInput), -1);





static void GDGameInputProcessor_processLetters(GDGameInputProcessor* this, GDSceneGlobals* globals, AllBinaryLayerManager* manager);

static GDGameInputProcessor_PhysicalKey** GDGameInputProcessor_createDigitKeys(void);

static GameKeyEvent** GDGameInputProcessor_createDigitEvents(GDGameInputProcessor* this);









static void GDGameInputProcessor_staticInitBody(void) {
    J_S(J_SET(GDGameInputProcessor_LETTER_SCENES, J_X(WeakHashMap_new())));
    J_S(J_SET(GDGameInputProcessor_NO_LETTERS, J_X(ConcurrentLinkedQueue_new())));
    J_S(J_SET(GDGameInputProcessor_activeLetters, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_NO_LETTERS)));
    J_S(J_SET(GDGameInputProcessor_SPACE, J_X(GDGameInputProcessor_PhysicalKey_new(32))));
    J_S(J_SET(GDGameInputProcessor_CONTROL, J_X(GDGameInputProcessor_PhysicalKey_new(17))));
    J_S(J_SET(GDGameInputProcessor_RETURN, J_X(GDGameInputProcessor_PhysicalKey_new(J_LS(Canvas_staticInit(), Canvas_KEY_NUM0)))));
    J_S(J_SET(GDGameInputProcessor_DIGITS, J_X(GDGameInputProcessor_createDigitKeys())));
}

void GDGameInputProcessor_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameInputProcessor", GDGameInputProcessor_staticInitBody);
}

void GDGameInputProcessor_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameInputProcessor", nullptr);
    java_register_class_name("GDGameInputProcessor", "org.allbinary.game.canvas.GDGameInputProcessor");
    java_register_method("GDGameInputProcessor", "<new>", (void*) GDGameInputProcessor_new);
    java_register_method("GDGameInputProcessor", "processLetters", (void*) GDGameInputProcessor_processLetters);
    java_register_method("GDGameInputProcessor", "processLetters(GDSceneGlobals|AllBinaryLayerManager|)", (void*) GDGameInputProcessor_processLetters);
    java_register_method("GDGameInputProcessor", "processLetters@3", (void*) GDGameInputProcessor_processLetters);
    java_register_method("GDGameInputProcessor", "createDigitEvents", (void*) GDGameInputProcessor_createDigitEvents);
    java_register_method("GDGameInputProcessor", "createDigitEvents()", (void*) GDGameInputProcessor_createDigitEvents);
    java_register_method("GDGameInputProcessor", "createDigitEvents@1", (void*) GDGameInputProcessor_createDigitEvents);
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
    registered = true;
}

static void GDGameInputProcessor_initFields(GDGameInputProcessor* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->gameInputStrings, J_X(GameInputStrings_getInstance())));
    J_S(J_SET(this->heldLetters, J_X(JAVA_ARRAY_NEW(bool, 26))));
    J_S(J_SET(this->currentLetters, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_NO_LETTERS)));
    J_S(J_SET(this->digitEvents, J_X(GDGameInputProcessor_createDigitEvents(this))));
    J_S(J_SET(this->physicalSpace, J_X(GameKeyEvent_createEvent(this, 0, J_L(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_SPACE)->code)))));
    J_S(J_SET(this->physicalControl, J_X(GameKeyEvent_createEvent(this, 0, J_L(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_CONTROL)->code)))));
    J_S(J_SET(this->gameKeyEventList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->removalGameKeyEventList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->keyEventList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->removalKeyEventList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->playerGameInput, J_X(PlayerInput_new(J_F(this->keyEventList), J_F(this->removalKeyEventList), J_F(this->gameKeyEventList), J_F(this->removalGameKeyEventList), 0))));
}

void GDGameInputProcessor_init(GDGameInputProcessor* this) {
    GDGameInputProcessor_register();
    GDGameInputProcessor_staticInit();
    GDGameInputProcessor_initFields(this);
}

GDGameInputProcessor* GDGameInputProcessor_new(void) {
    GDGameInputProcessor* this = JAVA_NEW(GDGameInputProcessor);
    GDGameInputProcessor_init(this);
    return this;
}


bool GDGameInputProcessor_enqueueBoundLetter(int32_t letter, bool down) {
    GDGameInputProcessor_staticInit();
        if (J_X(letter < u'A' || letter > u'Z' || J_X((J_X(J_F(GDGameInputProcessor_boundLetters) & (1 << (((letter - u'A')) & 31)))) == 0))) {
            return false;
        }
        return J_X(J_X(GDGameInputProcessor_enqueueLetter(letter, down)));
}


void GDGameInputProcessor_registerLetterInput(GDSceneGlobals* scene) {
    GDGameInputProcessor_staticInit();
        { J_VAR(const void*, c23_held, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            if (J_X(!J_X(WeakHashMap_containsKey(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES), scene)))) {
                J_S(WeakHashMap_put(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES), scene, J_X(ConcurrentLinkedQueue_new())));
            }
        }
}


bool GDGameInputProcessor_enqueueLetter(int32_t letter, bool down) {
    GDGameInputProcessor_staticInit();
        J_VAR(ConcurrentLinkedQueue*, events, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_activeLetters));
        if (J_X(J_X(J_X(events == J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_NO_LETTERS)) || letter < u'A') || letter > u'Z')) {
            return false;
        }
        J_S(ConcurrentLinkedQueue_offer(events, (down ? letter : -letter)));
        return true;
}


// throws Exception
static void GDGameInputProcessor_processLetters(GDGameInputProcessor* this, GDSceneGlobals* globals, AllBinaryLayerManager* manager) {
        J_VAR0(ConcurrentLinkedQueue*, events);
        int32_t polled = J_X(J_X(({ void* c23_receiver = (void*) (J_F(globals->instructions)); ((typeof(&GDInstructionState_polledLetterMask)) java_virtual_method(c23_receiver, "polledLetterMask", "polledLetterMask()", (void*) &GDInstructionState_polledLetterMask))(c23_receiver); })));
        { J_VAR(const void*, c23_held, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES)); const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = c23_held; java_monitor_enter(c23_monitor);
            if (J_X(polled != 0 && J_X(!J_X(WeakHashMap_containsKey(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES), globals))))) {
                J_S(GDGameInputProcessor_registerLetterInput(globals));
            }
            if (J_X(!J_X(WeakHashMap_containsKey(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES), globals)))) {
                for (int32_t key = ((int32_t) u'a'); J_X(key <= u'z' && J_X(key < J_X(java_array_length(J_F(globals->inputProcessorArray))))); key++) {
                    if (J_X(java_instanceof(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), key))), "GDRGameInputProcessor"))) {
                        J_S(GDGameInputProcessor_registerLetterInput(globals));
                        break;
                    }
                }
            }
            J_S(J_SETV(events, J_X(Map_getOrDefault(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_LETTER_SCENES), globals, J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_NO_LETTERS)))));
        }
        if (J_X(J_F(this->currentLetters) != events)) {
            for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->heldLetters)))); i++) {
                J_S(J_SET((*JAVA_AT(J_F(this->heldLetters), i)), false));
            }
            J_S(J_SET(this->currentLetters, events));
        }
        J_S(J_SET(GDGameInputProcessor_activeLetters, events));
        if (J_X(events == J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_NO_LETTERS))) {
            J_S(J_SET(GDGameInputProcessor_boundLetters, 0));
            return;
        }
        J_VAR(void*, edge_javaBox, JAVA_BOX_NULLABLE(J_X(ConcurrentLinkedQueue_poll(events)))); int32_t edge = J_X(((int32_t) java_unbox_int64_nullable(edge_javaBox)));
        if (edge_javaBox != nullptr) {
            int32_t letter = J_X(J_X(JAVA_ABS(edge)));
            J_S(({ void* c23_receiver = (void*) (J_F(globals->instructions)); ((typeof(&GDInstructionState_key)) java_virtual_method(c23_receiver, "key", "key(int|boolean|)", (void*) &GDInstructionState_key))(c23_receiver, letter, ((bool) ((bool) (edge > 0)))); }));
            J_S(J_SET((*JAVA_AT(J_F(this->heldLetters), letter - u'A')), edge > 0));
        }
        int32_t bindings = polled;
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->heldLetters)))); i++) {
            int32_t code = u'a' + i;
            if (J_X(J_X(code >= J_X(java_array_length(J_F(globals->inputProcessorArray)))) || J_X(!(J_X(java_instanceof(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), code))), "GDRGameInputProcessor")))))) {
                continue;
            }
            bindings |= 1 << ((i) & 31);
            bool released = edge_javaBox != nullptr && edge == -(u'A' + i);
            if (J_X(J_X(!J_L((*JAVA_AT(J_F(this->heldLetters), i)))) && !released)) {
                continue;
            }
            J_VAR(GameKeyEvent*, key, J_X(GameKeyEvent_createEvent(this, 0, code)));
            if (released) {
                J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), code))), processReleasedEvent, manager, key));
            } else {
                J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), code))), processEvent, manager, key));
            }
        }
        J_S(J_SET(GDGameInputProcessor_boundLetters, bindings));
}


static GDGameInputProcessor_PhysicalKey** GDGameInputProcessor_createDigitKeys(void) {
    GDGameInputProcessor_staticInit();
        J_VAR(GDGameInputProcessor_PhysicalKey**, keys, J_X(JAVA_ARRAY_NEW(GDGameInputProcessor_PhysicalKey*, 10)));
        J_S(J_SET((*JAVA_AT(keys, 0)), J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_RETURN)));
        for (int32_t digit = 1; J_X(digit < J_X(java_array_length(keys))); digit++) {
            J_S(J_SET((*JAVA_AT(keys, digit)), J_X(GDGameInputProcessor_PhysicalKey_new(J_X(J_LS(Canvas_staticInit(), Canvas_KEY_NUM0) + digit)))));
        }
        return J_X(keys);
}


static GameKeyEvent** GDGameInputProcessor_createDigitEvents(GDGameInputProcessor* this) {
        J_VAR(GameKeyEvent**, events, J_X(JAVA_ARRAY_NEW(GameKeyEvent*, J_X(java_array_length(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_DIGITS))))));
        for (int32_t digit = 0; J_X(digit < J_X(java_array_length(events))); digit++) {
            J_S(J_SET((*JAVA_AT(events, digit)), J_X(GameKeyEvent_createEvent(this, 0, J_L(J_L((*JAVA_AT(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_DIGITS), digit)))->code)))));
        }
        return J_X(events);
}


bool GDGameInputProcessor_enqueueDigit(int32_t digit, bool down) {
    GDGameInputProcessor_staticInit();
        return J_X(J_X(JAVA_CALL_AS(bool, J_L((*JAVA_AT(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_DIGITS), digit))), "enqueue", down)));
}


bool GDGameInputProcessor_enqueueControl(bool down) {
    GDGameInputProcessor_staticInit();
        return J_X(J_X(GDGameInputProcessor_PhysicalKey_enqueue(JAVA_RECEIVER(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_CONTROL)), down)));
}


bool GDGameInputProcessor_enqueueSpace(bool down) {
    GDGameInputProcessor_staticInit();
        return J_X(J_X(GDGameInputProcessor_PhysicalKey_enqueue(JAVA_RECEIVER(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_SPACE)), down)));
}


bool GDGameInputProcessor_enqueueReturn(bool down) {
    GDGameInputProcessor_staticInit();
        return J_X(J_X(GDGameInputProcessor_PhysicalKey_enqueue(JAVA_RECEIVER(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_RETURN)), down)));
}


// throws Exception
void GDGameInputProcessor_process(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager, Animation* specialAnimation) {
        if (J_X(specialAnimation == J_X(SpecialAnimation_getInstance()))) {
            return;
        }
        J_VAR(GDSceneGlobals*, globals, J_X(({ void* c23_receiver = (void*) ((((GDSpecialAnimation*) specialAnimation))); ((typeof(&GDSpecialAnimation_getGlobals)) java_virtual_method(c23_receiver, "getGlobals", "getGlobals()", (void*) &GDSpecialAnimation_getGlobals))(c23_receiver); })));
        J_S(GDGameInputProcessor_processLetters(this, globals, allbinaryLayerManager));
        J_S(GDGameInputProcessor_PhysicalKey_process(JAVA_RECEIVER(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_SPACE)), globals, allbinaryLayerManager, J_F(this->physicalSpace)));
        J_S(GDGameInputProcessor_PhysicalKey_process(JAVA_RECEIVER(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_CONTROL)), globals, allbinaryLayerManager, J_F(this->physicalControl)));
        for (int32_t digit = 0; J_X(digit < J_X(java_array_length(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_DIGITS)))); digit++) {
            J_S(JAVA_CALL(J_L((*JAVA_AT(J_LS(GDGameInputProcessor_staticInit(), GDGameInputProcessor_DIGITS), digit))), process, globals, allbinaryLayerManager, J_L((*JAVA_AT(J_F(this->digitEvents), digit)))));
        }
        J_VAR0(GameKeyEvent*, gameKeyEvent);
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->gameKeyEventList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(gameKeyEvent, J_X(((GameKeyEvent*) J_X(({ void* c23_receiver = (void*) (J_F(this->gameKeyEventList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(({ auto jo1 = J_X(J_F(globals->instructions)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&GDInstructionState_key)) java_virtual_method(c23_receiver, "key", "key(int|boolean|)", (void*) &GDInstructionState_key))(c23_receiver, J_X(({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); })), true); }); }));
            J_S(JAVA_CALL(J_X(({ auto jo2 = J_X(J_F(globals->inputProcessorArray)); J_L((*JAVA_AT(jo2, J_X(({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); }))))); })), processEvent, allbinaryLayerManager, gameKeyEvent));
        }
        int32_t size2 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->removalGameKeyEventList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size2; index++) {
            J_S(J_SETV(gameKeyEvent, J_X(((GameKeyEvent*) J_X(({ void* c23_receiver = (void*) (J_F(this->removalGameKeyEventList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(({ auto jo3 = J_X(J_F(globals->instructions)); ({ void* c23_receiver = (void*) (jo3); ((typeof(&GDInstructionState_key)) java_virtual_method(c23_receiver, "key", "key(int|boolean|)", (void*) &GDInstructionState_key))(c23_receiver, J_X(({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); })), false); }); }));
            J_S(JAVA_CALL(J_X(({ auto jo4 = J_X(J_F(globals->inputProcessorArray)); J_L((*JAVA_AT(jo4, J_X(({ void* c23_receiver = (void*) (gameKeyEvent); ((typeof(&GameKeyEvent_getKey)) java_virtual_method(c23_receiver, "getKey", "getKey()", (void*) &GameKeyEvent_getKey))(c23_receiver); }))))); })), processReleasedEvent, allbinaryLayerManager, gameKeyEvent));
        }
        int32_t keyAsInteger = 0;
        int32_t size3 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->keyEventList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        if (size3 > 0) {
            J_S(keyAsInteger = J_X(((int32_t) java_unbox_int64_nullable(J_X(({ void* c23_receiver = (void*) (J_F(this->keyEventList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); }))))));
            J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(globals->anyKeyProcessorArray), 0))), process, allbinaryLayerManager, keyAsInteger));
        }
        for (int32_t index = 0; index < size3; index++) {
            J_S(keyAsInteger = J_X(((int32_t) java_unbox_int64_nullable(J_X(({ void* c23_receiver = (void*) (J_F(this->keyEventList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(JAVA_CALL(J_X(({ auto jo5 = J_X(J_F(globals->unmappedInputProcessorArray)); J_L((*JAVA_AT(jo5, J_X(Integer_intValue(keyAsInteger))))); })), process, allbinaryLayerManager, keyAsInteger));
        }
        int32_t size4 = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->removalKeyEventList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })));
        for (int32_t index = 0; index < size4; index++) {
            J_S(keyAsInteger = J_X(((int32_t) java_unbox_int64_nullable(J_X(({ void* c23_receiver = (void*) (J_F(this->removalKeyEventList)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, index); }))))));
            J_S(JAVA_CALL(J_X(({ auto jo6 = J_X(J_F(globals->unmappedInputProcessorArray)); J_L((*JAVA_AT(jo6, J_X(Integer_intValue(keyAsInteger))))); })), processReleased, allbinaryLayerManager, keyAsInteger));
        }
        J_S(((typeof(&GDGameInputProcessor_processInput)) java_virtual_method(this, "processInput", "processInput(AllBinaryLayerManager|)", (void*) &GDGameInputProcessor_processInput))(this, allbinaryLayerManager));
}


// throws Exception
void GDGameInputProcessor_processInput(GDGameInputProcessor* this, AllBinaryLayerManager* allbinaryLayerManager) {
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->playerGameInput)); ((typeof(&GameInput_update)) java_virtual_method(c23_receiver, "update", "update()", (void*) &GameInput_update))(c23_receiver); }));
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(e, jtry1);
            J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
            J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_F(commonStrings->EXCEPTION), this, J_L(J_F(this->gameInputStrings)->PROCESS_INPUT)); }));
        } else { java_throw_exception(jtry1.exception); } }
}


PlayerGameInput* GDGameInputProcessor_getPlayerGameInput(GDGameInputProcessor* this) {
        return J_X(J_F(this->playerGameInput));
}


BasicArrayList* GDGameInputProcessor_getGameKeyEventList(GDGameInputProcessor* this) {
        return J_X(J_F(this->gameKeyEventList));
}


JAVA_REFS_OF(GDGameInputProcessor_PhysicalKey, nullptr, JAVA_FIELD_OFFSET(GDGameInputProcessor_PhysicalKey, code), JAVA_FIELD_OFFSET(GDGameInputProcessor_PhysicalKey, edges), JAVA_FIELD_OFFSET(GDGameInputProcessor_PhysicalKey, bound), JAVA_FIELD_OFFSET(GDGameInputProcessor_PhysicalKey, held), -1);

    
    
static bool GDGameInputProcessor_PhysicalKey_enqueue(GDGameInputProcessor_PhysicalKey* this, bool down);
    
static void GDGameInputProcessor_PhysicalKey_process(GDGameInputProcessor_PhysicalKey* this, GDSceneGlobals* globals, AllBinaryLayerManager* manager, GameKeyEvent* key);

static void GDGameInputProcessor_PhysicalKey_staticInitBody(void) {
}

void GDGameInputProcessor_PhysicalKey_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey", GDGameInputProcessor_PhysicalKey_staticInitBody);
}

void GDGameInputProcessor_PhysicalKey_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameInputProcessor_PhysicalKey", nullptr);
    java_register_class_name("GDGameInputProcessor_PhysicalKey", "org.allbinary.game.canvas.GDGameInputProcessor$PhysicalKey");
    java_register_method("GDGameInputProcessor_PhysicalKey", "enqueue", (void*) GDGameInputProcessor_PhysicalKey_enqueue);
    java_register_method("GDGameInputProcessor_PhysicalKey", "enqueue(boolean|)", (void*) GDGameInputProcessor_PhysicalKey_enqueue);
    java_register_method("GDGameInputProcessor_PhysicalKey", "enqueue@2", (void*) GDGameInputProcessor_PhysicalKey_enqueue);
    java_register_method("GDGameInputProcessor_PhysicalKey", "process", (void*) GDGameInputProcessor_PhysicalKey_process);
    java_register_method("GDGameInputProcessor_PhysicalKey", "process(GDSceneGlobals|AllBinaryLayerManager|GameKeyEvent|)", (void*) GDGameInputProcessor_PhysicalKey_process);
    java_register_method("GDGameInputProcessor_PhysicalKey", "process@4", (void*) GDGameInputProcessor_PhysicalKey_process);
    registered = true;
}

static void GDGameInputProcessor_PhysicalKey_initFields(GDGameInputProcessor_PhysicalKey* this) {
        
        J_S(J_SET(this->edges, J_X(ConcurrentLinkedQueue_new())));
        
        
}
    

    void GDGameInputProcessor_PhysicalKey_init(GDGameInputProcessor_PhysicalKey* this, int32_t code) {
    GDGameInputProcessor_PhysicalKey_register();
    GDGameInputProcessor_PhysicalKey_staticInit();
        GDGameInputProcessor_PhysicalKey_initFields(this);
            J_S(J_SET(this->code, code));
    }

    GDGameInputProcessor_PhysicalKey* GDGameInputProcessor_PhysicalKey_new(int32_t code) {
        GDGameInputProcessor_PhysicalKey* this = JAVA_NEW(GDGameInputProcessor_PhysicalKey);
        GDGameInputProcessor_PhysicalKey_init(this, code);
        return this;
    }
    

    static bool GDGameInputProcessor_PhysicalKey_enqueue(GDGameInputProcessor_PhysicalKey* this, bool down) {
            if (J_X(!J_F(this->bound))) {
                return false;
            }
            J_S(ConcurrentLinkedQueue_offer(J_F(this->edges), down));
            return true;
    }
    

    // throws Exception
    static void GDGameInputProcessor_PhysicalKey_process(GDGameInputProcessor_PhysicalKey* this, GDSceneGlobals* globals, AllBinaryLayerManager* manager, GameKeyEvent* key) {
            bool hasHandler = J_X(J_X(java_instanceof(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), J_F(this->code)))), "GDRGameInputProcessor")));
            if (J_X(!hasHandler && J_X(!J_X(({ void* c23_receiver = (void*) (J_F(globals->instructions)); ((typeof(&GDInstructionState_pollsPhysicalKey)) java_virtual_method(c23_receiver, "pollsPhysicalKey", "pollsPhysicalKey(int|)", (void*) &GDInstructionState_pollsPhysicalKey))(c23_receiver, J_F(this->code)); }))))) {
                if (J_F(this->bound)) {
                    J_S(J_SET(this->bound, false));
                    J_S(ConcurrentLinkedQueue_clear(J_F(this->edges)));
                }
                J_S(J_SET(this->held, false));
                return;
            }
            J_S(J_SET(this->bound, true));
            J_VAR(void*, edge_javaBox, JAVA_BOX_NULLABLE(J_X(ConcurrentLinkedQueue_poll(J_F(this->edges))))); bool edge = J_X(((bool) java_unbox_int64_nullable(edge_javaBox)));
            if (edge_javaBox != nullptr) {
                J_S(J_SET(this->held, edge));
                J_S(({ void* c23_receiver = (void*) (J_F(globals->instructions)); ((typeof(&GDInstructionState_key)) java_virtual_method(c23_receiver, "key", "key(int|boolean|)", (void*) &GDInstructionState_key))(c23_receiver, J_F(this->code), J_F(this->held)); }));
                if (J_X(J_X(!J_F(this->held)) && hasHandler)) {
                    J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), J_F(this->code)))), processReleasedEvent, manager, key));
                }
            }
            if (J_X(J_F(this->held) && hasHandler)) {
                J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(globals->inputProcessorArray), J_F(this->code)))), processEvent, manager, key));
            }
    }

