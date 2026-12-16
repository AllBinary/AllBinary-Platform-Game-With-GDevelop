// Generated Code Do Not Modify
#include "org/allbinary/game/input/PlayerInput.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/input/PlayerGameInput.h")
#include "org/allbinary/game/input/PlayerGameInput.h"
#endif












void PlayerInput_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void PlayerInput_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("PlayerInput", "PlayerGameInput");
    java_register_method("PlayerInput", "onDownKey", (void*) PlayerInput_onDownKey);
    java_register_method("PlayerInput", "onDownKey(Integer|)", (void*) PlayerInput_onDownKey);
    java_register_method("PlayerInput", "onDownKey@2", (void*) PlayerInput_onDownKey);
    java_register_method("PlayerInput", "onUpKeyEvent", (void*) PlayerInput_onUpKeyEvent);
    java_register_method("PlayerInput", "onUpKeyEvent(Integer|)", (void*) PlayerInput_onUpKeyEvent);
    java_register_method("PlayerInput", "onUpKeyEvent@2", (void*) PlayerInput_onUpKeyEvent);
    java_register_method("PlayerInput", "addKey", (void*) PlayerInput_addKey);
    java_register_method("PlayerInput", "addKey(Integer|)", (void*) PlayerInput_addKey);
    java_register_method("PlayerInput", "addKey@2", (void*) PlayerInput_addKey);
    java_register_method("PlayerInput", "addKeyForRemoval", (void*) PlayerInput_addKeyForRemoval);
    java_register_method("PlayerInput", "addKeyForRemoval(Integer|)", (void*) PlayerInput_addKeyForRemoval);
    java_register_method("PlayerInput", "addKeyForRemoval@2", (void*) PlayerInput_addKeyForRemoval);
    java_register_method("PlayerInput", "isKeyForRemoval", (void*) PlayerInput_isKeyForRemoval);
    java_register_method("PlayerInput", "isKeyForRemoval(Integer|)", (void*) PlayerInput_isKeyForRemoval);
    java_register_method("PlayerInput", "isKeyForRemoval@2", (void*) PlayerInput_isKeyForRemoval);
    java_register_method("PlayerInput", "clear", (void*) PlayerInput_clear);
    java_register_method("PlayerInput", "clear()", (void*) PlayerInput_clear);
    java_register_method("PlayerInput", "clear@1", (void*) PlayerInput_clear);
    java_register_method("PlayerInput", "removeNonAIInputGameKeyEvents", (void*) PlayerInput_removeNonAIInputGameKeyEvents);
    java_register_method("PlayerInput", "removeNonAIInputGameKeyEvents()", (void*) PlayerInput_removeNonAIInputGameKeyEvents);
    java_register_method("PlayerInput", "removeNonAIInputGameKeyEvents@1", (void*) PlayerInput_removeNonAIInputGameKeyEvents);
    java_register_method("PlayerInput", "update", (void*) PlayerInput_update);
    java_register_method("PlayerInput", "update()", (void*) PlayerInput_update);
    java_register_method("PlayerInput", "update@1", (void*) PlayerInput_update);
}

static void PlayerInput_initFields(PlayerInput* this) {
    
    
}


void PlayerInput_init(PlayerInput* this, BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId) {
    PlayerInput_register();
    PlayerInput_staticInit();
        PlayerGameInput_init(&this->base, gameKeyEventList, removalGameKeyEventList, playerInputId);
        PlayerInput_initFields(this);
        this->keyEventList = keyEventList;
        this->removalKeyEventList = removalKeyEventList;
}

PlayerInput* PlayerInput_new(BasicArrayList* keyEventList, BasicArrayList* removalKeyEventList, BasicArrayList* gameKeyEventList, BasicArrayList* removalGameKeyEventList, int32_t playerInputId) {
    PlayerInput* this = java_object_alloc(sizeof(PlayerInput), "PlayerInput");
    PlayerInput_init(this, keyEventList, removalKeyEventList, gameKeyEventList, removalGameKeyEventList, playerInputId);
    return this;
}


// synchronized
void PlayerInput_onDownKey(PlayerInput* this, int32_t keyInteger) {
        if (Integer_intValue(keyInteger) > 0) {
            ((typeof(&PlayerInput_addKey)) java_virtual_method(this, "addKey", "addKey(Integer|)", (void*) &PlayerInput_addKey))(this, keyInteger);
        } else {
        }
}


// synchronized
void PlayerInput_onUpKeyEvent(PlayerInput* this, int32_t keyInteger) {
        if (Integer_intValue(keyInteger) > 0) {
            ((typeof(&PlayerInput_addKeyForRemoval)) java_virtual_method(this, "addKeyForRemoval", "addKeyForRemoval(Integer|)", (void*) &PlayerInput_addKeyForRemoval))(this, keyInteger);
        } else {
        }
}


// synchronized
void PlayerInput_addKey(PlayerInput* this, int32_t keyInteger) {
        if (this->base.base.isRemoveDuplicateKeyPresses && ({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, JAVA_BOX(keyInteger)); })) {
            return;
        }
        if (keyInteger != 0) {
            ({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, JAVA_BOX(keyInteger)); });
        } else {
            ({ void* c23_receiver = (void*) (this->base.base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, "Danger Passed Null KeyEvent", this, this->base.base.commonStrings->ADD); });
        }
}


// synchronized
void PlayerInput_addKeyForRemoval(PlayerInput* this, int32_t keyInteger) {
        ({ void* c23_receiver = (void*) (this->removalKeyEventList); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, JAVA_BOX(keyInteger)); });
}


// synchronized
bool PlayerInput_isKeyForRemoval(PlayerInput* this, int32_t keyInteger) {
        return ({ void* c23_receiver = (void*) (this->removalKeyEventList); ((typeof(&BasicArrayList_contains)) java_virtual_method(c23_receiver, "contains", "contains(Any|)", (void*) &BasicArrayList_contains))(c23_receiver, JAVA_BOX(keyInteger)); });
}


// synchronized
void PlayerInput_clear(PlayerInput* this) {
        GameInput_clear((void*) (&this->base));
        ({ void* c23_receiver = (void*) (this->keyEventList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
}


// synchronized
void PlayerInput_removeNonAIInputGameKeyEvents(PlayerInput* this) {
        GameInput_removeNonAIInputGameKeyEvents((void*) (&this->base));
        BasicArrayList* list = this->keyEventList;
        for (int32_t index = ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }); --index >= 0; ) {
            ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, index); });
        }
}


// synchronized
void PlayerInput_update(PlayerInput* this) {
        GameInput_update((void*) (&this->base));
        BasicArrayList* removeList = this->removalKeyEventList;
        BasicArrayList* list = this->keyEventList;
        int32_t size = ({ void* c23_receiver = (void*) (removeList); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); });
        for (int32_t index = 0; index < size; index++) {
            void* anyType = removeList->objectArray[index];
            for (int32_t index2 = ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }); --index2 >= 0; ) {
                if (list->objectArray[index2] == anyType) {
                    ({ void* c23_receiver = (void*) (list); ((typeof(&BasicArrayList_removeAt)) java_virtual_method(c23_receiver, "removeAt", "removeAt(int|)", (void*) &BasicArrayList_removeAt))(c23_receiver, index2); });
                }
            }
        }
        ({ void* c23_receiver = (void*) (removeList); ((typeof(&BasicArrayList_clear)) java_virtual_method(c23_receiver, "clear", "clear()", (void*) &BasicArrayList_clear))(c23_receiver); });
}

