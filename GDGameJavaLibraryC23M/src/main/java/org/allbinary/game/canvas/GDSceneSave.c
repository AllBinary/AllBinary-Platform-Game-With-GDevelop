// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDSceneSave.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/logic/system/security/licensing/AbeClientInformationInterface.h"
#include "org/json/me/JSONArray.h"
#include "org/json/me/JSONObject.h"
#if __has_include("org/allbinary/game/canvas/GDExtensionObjectList.h")
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionVariables.h")
#include "org/allbinary/game/canvas/GDInstructionVariables.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDSceneGlobals.h")
#include "org/allbinary/game/canvas/GDSceneGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDGlobals.h")
#include "org/allbinary/game/canvas/GDGlobals.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layer/GDPhysicsWorld.h")
#include "org/allbinary/game/layer/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/layout/GDPhysicsWorld.h")
#include "org/allbinary/game/layout/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/logic/system/security/licensing/GDPhysicsWorld.h")
#include "org/allbinary/logic/system/security/licensing/GDPhysicsWorld.h"
#endif
#if __has_include("org/json/me/GDPhysicsWorld.h")
#include "org/json/me/GDPhysicsWorld.h"
#endif
#if __has_include("org/json/me/GDPhysicsWorld.h")
#include "org/json/me/GDPhysicsWorld.h"
#endif
#if __has_include("org/allbinary/game/canvas/GDPhysicsWorld.h")
#include "org/allbinary/game/canvas/GDPhysicsWorld.h"
#endif
#if __has_include("org/json/me/JSONObject.h")
#include "org/json/me/JSONObject.h"
#endif
#if __has_include("org/json/me/JSONObject.h")
#include "org/json/me/JSONObject.h"
#endif


typedef struct GDSceneSave_Profiles GDSceneSave_Profiles;
struct GDSceneSave_Profiles {
    bool standard;
    const char** names;
};
extern const JavaRefs GDSceneSave_Profiles_refs;


GDSceneSave_Profiles* GDSceneSave_Profiles_new(bool standard, const char* names);
    
void GDSceneSave_Profiles_init(GDSceneSave_Profiles* this, bool standard, const char* names);
    
bool GDSceneSave_Profiles_allows(GDSceneSave_Profiles* this, const char* profile);
#define GDSceneSave_Profiles_new2 GDSceneSave_Profiles_new
#define GDSceneSave_Profiles_init2 GDSceneSave_Profiles_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDSceneSave_Profiles_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDSceneSave_Profiles_register(void);

    
    
    
    
static const char* GDSceneSave_DEFAULT = "default";
JAVA_REFS_OF(GDSceneSave, nullptr, JAVA_FIELD_OFFSET(GDSceneSave, settings), JAVA_FIELD_OFFSET(GDSceneSave, saveFrame), JAVA_FIELD_OFFSET(GDSceneSave, loadFrame), JAVA_FIELD_OFFSET(GDSceneSave, lastSave), JAVA_FIELD_OFFSET(GDSceneSave, lastLoad), JAVA_FIELD_OFFSET(GDSceneSave, saved), JAVA_FIELD_OFFSET(GDSceneSave, loaded), -1);






static bool GDSceneSave_allowed(GDSceneSave* this, const char* variable, const char* profile);

static void GDSceneSave_variables(GDSceneSave* this, GDInstructionVariables* vars, void* scope, ArrayList* names, const char* profile, JSONObject* data, bool save);

static JSONArray* GDSceneSave_capture(GDExtensionObjectList* factory);

static void GDSceneSave_restore(GDInstructionState* state, GDExtensionObjectList* factory, JSONArray* records);


static void GDSceneSave_staticInitBody(void) {
}

void GDSceneSave_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSceneSave", GDSceneSave_staticInitBody);
}

void GDSceneSave_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSceneSave", nullptr);
    java_register_class_name("GDSceneSave", "org.allbinary.game.canvas.GDSceneSave");
    java_register_method("GDSceneSave", "<new>", (void*) GDSceneSave_new);
    java_register_method("GDSceneSave", "clear", (void*) GDSceneSave_clear);
    java_register_method("GDSceneSave", "clear()", (void*) GDSceneSave_clear);
    java_register_method("GDSceneSave", "clear@1", (void*) GDSceneSave_clear);
    java_register_method("GDSceneSave", "configure", (void*) GDSceneSave_configure);
    java_register_method("GDSceneSave", "configure(String|boolean|String|)", (void*) GDSceneSave_configure);
    java_register_method("GDSceneSave", "configure@4", (void*) GDSceneSave_configure);
    java_register_method("GDSceneSave", "completed", (void*) GDSceneSave_completed);
    java_register_method("GDSceneSave", "completed(boolean|boolean|long|)", (void*) GDSceneSave_completed);
    java_register_method("GDSceneSave", "completed@4", (void*) GDSceneSave_completed);
    java_register_method("GDSceneSave", "elapsed", (void*) GDSceneSave_elapsed);
    java_register_method("GDSceneSave", "elapsed(boolean|long|)", (void*) GDSceneSave_elapsed);
    java_register_method("GDSceneSave", "elapsed@3", (void*) GDSceneSave_elapsed);
    java_register_method("GDSceneSave", "allowed", (void*) GDSceneSave_allowed);
    java_register_method("GDSceneSave", "allowed(String|String|)", (void*) GDSceneSave_allowed);
    java_register_method("GDSceneSave", "allowed@3", (void*) GDSceneSave_allowed);
    java_register_method("GDSceneSave", "variables", (void*) GDSceneSave_variables);
    java_register_method("GDSceneSave", "variables(GDInstructionVariables|Any|ArrayList|String|JSONObject|boolean|)", (void*) GDSceneSave_variables);
    java_register_method("GDSceneSave", "variables@7", (void*) GDSceneSave_variables);
    java_register_method("GDSceneSave", "run", (void*) GDSceneSave_run);
    java_register_method("GDSceneSave", "run(GDInstructionState|GDSceneGlobals|GDGlobals|GDSceneSave_Definition|String|String|boolean|AbeClientInformationInterface|)", (void*) GDSceneSave_run);
    java_register_method("GDSceneSave", "run@9", (void*) GDSceneSave_run);
    registered = true;
}

static void GDSceneSave_initFields(GDSceneSave* this) {
    J_S(J_SET(this->settings, J_X(HashMap_new())));
    J_S(J_SET(this->saveFrame, ((int64_t) (-1))));
    J_S(J_SET(this->loadFrame, ((int64_t) (-1))));
    J_S(J_SET(this->lastSave, ((int64_t) (-1))));
    J_S(J_SET(this->lastLoad, ((int64_t) (-1))));
    
    
}

void GDSceneSave_init(GDSceneSave* this) {
    GDSceneSave_register();
    GDSceneSave_staticInit();
    GDSceneSave_initFields(this);
}

GDSceneSave* GDSceneSave_new(void) {
    GDSceneSave* this = JAVA_NEW(GDSceneSave);
    GDSceneSave_init(this);
    return this;
}


void GDSceneSave_clear(GDSceneSave* this) {
        J_S(J_SET(this->saveFrame, ((int64_t) (-1))));
        J_S(J_SET(this->loadFrame, ((int64_t) (-1))));
        J_S(J_SET(this->lastSave, ((int64_t) (-1))));
        J_S(J_SET(this->lastLoad, ((int64_t) (-1))));
        J_S(HashMap_clear(J_F(this->settings)));
}


void GDSceneSave_configure(GDSceneSave* this, const char* name, bool standard, const char* profiles) {
        J_S(HashMap_put(J_F(this->settings), name, J_X(GDSceneSave_Profiles_new(standard, profiles))));
}


bool GDSceneSave_completed(GDSceneSave* this, bool save, bool success, int64_t frame) {
        return J_X(J_X(((bool) (save ? J_X(J_X(J_F(this->saveFrame) == frame) && J_X(J_F(this->saved) == success)) : J_X(J_X(J_F(this->loadFrame) == frame) && J_X(J_F(this->loaded) == success))))));
}


double GDSceneSave_elapsed(GDSceneSave* this, bool save, int64_t now) {
        int64_t then = J_X(J_X((save ? J_F(this->lastSave) : J_F(this->lastLoad))));
        return (then < 0LL ? -1 : ((double) (now - then)) * 0.001);
}


static bool GDSceneSave_allowed(GDSceneSave* this, const char* variable, const char* profile) {
        if (J_X(HashMap_containsKey(J_F(this->settings), variable))) {
            return J_X(J_X(JAVA_CALL_AS(bool, J_X(HashMap_get(J_F(this->settings), variable)), "allows", profile)));
        }
        return J_X(J_X(J_X((profile[0] == '\0')) || J_X((strcmp(J_F(GDSceneSave_DEFAULT), profile) == 0))));
}


// throws Exception
static void GDSceneSave_variables(GDSceneSave* this, GDInstructionVariables* vars, void* scope, ArrayList* names, const char* profile, JSONObject* data, bool save) {
        {
            J_VAR(void*, java_iterable_7, (void*) (names));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, name, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X(GDSceneSave_allowed(this, name, profile)))) {
                continue;
            }
            if (save) {
                J_VAR(void*, value, J_X(({ void* c23_receiver = (void*) (vars); ((typeof(&GDInstructionVariables_get)) java_virtual_method(c23_receiver, "get", "get(Any|String|)", (void*) &GDInstructionVariables_get))(c23_receiver, scope, name); })));
                if (J_X(J_X(J_X(java_instanceof(value, "Number")) || J_X(java_instanceof(value, "String"))) || J_X(java_instanceof(value, "Boolean")))) {
                    J_S(JSONObject_put(data, name, value));
                }
            } else if (J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, name); }))) {
                J_S(({ void* c23_receiver = (void*) (vars); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, scope, name, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_get)) java_virtual_method(c23_receiver, "get", "get(String|)", (void*) &JSONObject_get))(c23_receiver, name); }))); }));
            }
            }
        }
}


// throws Exception
static JSONArray* GDSceneSave_capture(GDExtensionObjectList* factory) {
    GDSceneSave_staticInit();
        J_VAR(JSONArray*, records, J_X(JSONArray_new()));
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            J_VAR(GDObject*, anyType, J_F(layer->gdObject));
            J_VAR(JSONObject*, row, J_X(JSONObject_new()));
            J_S(JSONObject_put(row, "x", J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
            J_S(JSONObject_put(row, "y", J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
            J_S(JSONObject_put(row, "angle", J_X(((int32_t) J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))))));
            J_S(JSONObject_put(row, "animation", J_F(anyType->animation)));
            J_S(JSONObject_put(row, "z", J_F(anyType->zOrder)));
            J_S(JSONObject_put(row, "layer", J_X(JAVA_BOX(J_F(anyType->gdLayerName)))));
            J_S(JSONObject_put(row, "visible", J_X(((bool) (({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))))));
            J_S(JSONArray_put(records, J_X(JAVA_BOX(row))));
        }
        return J_X(records);
}


// throws Exception
static void GDSceneSave_restore(GDInstructionState* state, GDExtensionObjectList* factory, JSONArray* records) {
    GDSceneSave_staticInit();
        for (int32_t i = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) - 1)); J_X(i >= J_X(({ void* c23_receiver = (void*) (records); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); }))); i--) {
            J_S(({ void* c23_receiver = (void*) ((J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))))); ((typeof(&GDGameLayer_setDestroyed)) java_virtual_method(c23_receiver, "setDestroyed", "setDestroyed(boolean|)", (void*) &GDGameLayer_setDestroyed))(c23_receiver, true); }));
        }
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (records); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); }))); i++) {
            J_VAR(JSONObject*, row, J_X(({ void* c23_receiver = (void*) (records); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, i); })));
            int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "x"); })));
            int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "y"); })));
            J_VAR(const char*, layerName, J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, "layer"); })));
            J_VAR(GDGameLayer*, layer, J_X((J_X(i < J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))) ? J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (J_F(factory->instances)); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))) : J_X(({ void* c23_receiver = (void*) (factory); ((typeof(&GDExtensionObjectList_create)) java_virtual_method(c23_receiver, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(c23_receiver, state, x, y, layerName); })))));
            J_VAR(GDObject*, anyType, J_F(layer->gdObject));
            J_S(J_SET(anyType->gdLayerName, layerName));
            J_S(J_SET(anyType->zOrder, J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "z"); }))));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, x, y, J_F(anyType->zOrder)); }));
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
            if (J_X(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAnimationByIndex)) java_virtual_method(c23_receiver, "setAnimationByIndex", "setAnimationByIndex(int|)", (void*) &GDObject_setAnimationByIndex))(c23_receiver, J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "animation"); }))); }))) {
                J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_resetAnimation)) java_virtual_method(c23_receiver, "resetAnimation", "resetAnimation()", (void*) &GDGameLayer_resetAnimation))(c23_receiver); }));
            }
            J_S(({ void* c23_receiver = (void*) (anyType); ((typeof(&GDObject_setAngle3)) java_virtual_method(c23_receiver, "setAngle@3", "setAngle(short|GDGameLayer|)", (void*) &GDObject_setAngle3))(c23_receiver, J_X(((int16_t) J_X(({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, "angle"); })))), layer); }));
            if (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_hasPhysics)) java_virtual_method(c23_receiver, "hasPhysics", "hasPhysics()", (void*) &GDInstructionState_hasPhysics))(c23_receiver); }))) {
                J_S(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_physics)) java_virtual_method(c23_receiver, "physics", "physics()", (void*) &GDInstructionState_physics))(c23_receiver); }))); ((typeof(&GDPhysicsWorld_restorePlacement)) java_virtual_method(c23_receiver, "restorePlacement", "restorePlacement(GDGameLayer|)", (void*) &GDPhysicsWorld_restorePlacement))(c23_receiver, layer); }));
            }
            J_S(({ void* c23_receiver = (void*) (layer); ((typeof(&AllBinaryLayer_setVisible)) java_virtual_method(c23_receiver, "setVisible", "setVisible(boolean|)", (void*) &AllBinaryLayer_setVisible))(c23_receiver, J_X(((bool) (({ void* c23_receiver = (void*) (row); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, "visible"); }))))); }));
        }
}


bool GDSceneSave_run(GDSceneSave* this, GDInstructionState* state, GDSceneGlobals* scene, GDGlobals* globals, GDSceneSave_Definition* definition, const char* slot, const char* profile, bool save, AbeClientInformationInterface* client) {
        J_VAR(const char*, name, J_X(java_concat("GDState_", J_X(java_string_replace(J_X(java_string_replace(slot, u'/', u'_')), u'\\', u'_')))));
        { JAVA_TRY_BEGIN(jtry1); if (setjmp(jtry1.jumpBuffer) == 0) {
            J_VAR0(JSONObject*, data);
            if (save) {
                J_S(J_SETV(data, J_X(JSONObject_new())));
                J_S(JSONObject_put(data, "globals", J_X(JAVA_BOX(J_X(JSONObject_new())))));
                J_S(JSONObject_put(data, "scene", J_X(JAVA_BOX(J_X(JSONObject_new())))));
                J_S(JSONObject_put(data, "sprites", J_X(JAVA_BOX(J_X(JSONObject_new())))));
            } else {
                J_S(J_SETV(data, J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_load)) java_virtual_method(c23_receiver, "load", "load(String|AbeClientInformationInterface|boolean|)", (void*) &GDInstructionState_load))(c23_receiver, name, client, false); }))); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "snapshot"); }))); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "value"); }))));
            }
            J_S(({ auto jo1 = J_X(J_F(state->variables)); auto jo2 = J_X(J_F(definition->globals)); GDSceneSave_variables(this, jo1, globals, jo2, profile, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "globals"); })), save); }));
            J_S(({ auto jo3 = J_X(J_F(state->variables)); auto jo4 = J_X(J_F(definition->locals)); GDSceneSave_variables(this, jo3, scene, jo4, profile, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "scene"); })), save); }));
            J_VAR(JSONObject*, sprites, J_X(({ void* c23_receiver = (void*) (data); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, "sprites"); })));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_X(HashMap_keySet(J_F(definition->types)))));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(const char*, type, java_iterator_10 == nullptr ? J_F(((const char**) java_iterable_10)[java_index_10]) : (const char*) java_iterator_next(java_iterator_10));
                if (J_X(!J_X(JAVA_CALL_AS(bool, J_X(HashMap_get(J_F(definition->profiles), type)), "allows", profile)))) {
                    continue;
                }
                J_VAR(GDExtensionObjectList*, factory, J_X(HashMap_get(J_F(definition->types), type)));
                if (save) {
                    J_S(JSONObject_put(sprites, type, J_X(JAVA_BOX(J_X(GDSceneSave_capture(factory))))));
                } else if (J_X(({ void* c23_receiver = (void*) (sprites); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, type); }))) {
                    J_S(GDSceneSave_restore(state, factory, J_X(({ void* c23_receiver = (void*) (sprites); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, type); }))));
                }
                }
            }
            if (save) {
                J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_storeValue)) java_virtual_method(c23_receiver, "storeValue", "storeValue(String|JSONObject|String|Any|AbeClientInformationInterface|)", (void*) &GDInstructionState_storeValue))(c23_receiver, name, J_X(JSONObject_new()), "snapshot", data, client); }));
                J_S(J_SET(this->lastSave, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))));
                J_S(J_SET(this->saved, true));
            } else {
                J_S(J_SET(this->lastLoad, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_sceneTime)) java_virtual_method(c23_receiver, "sceneTime", "sceneTime()", (void*) &GDInstructionState_sceneTime))(c23_receiver); }))));
                J_S(J_SET(this->loaded, true));
            }
        } else if (java_catches(&jtry1, "Exception")) { JAVA_CATCH_BEGIN(failure, jtry1);
            if (save) {
                J_S(J_SET(this->saved, false));
            } else {
                J_S(J_SET(this->loaded, false));
            }
        } else { java_throw_exception(jtry1.exception); } }
        if (save) {
            J_S(J_SET(this->saveFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        } else {
            J_S(J_SET(this->loadFrame, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_frameIndex)) java_virtual_method(c23_receiver, "frameIndex", "frameIndex()", (void*) &GDInstructionState_frameIndex))(c23_receiver); }))));
        }
        return J_X(J_X(((bool) (save ? J_F(this->saved) : J_F(this->loaded)))));
}


JAVA_REFS_OF(GDSceneSave_Profiles, nullptr, JAVA_FIELD_OFFSET(GDSceneSave_Profiles, standard), JAVA_FIELD_OFFSET(GDSceneSave_Profiles, names), -1);

    
    

static void GDSceneSave_Profiles_staticInitBody(void) {
}

void GDSceneSave_Profiles_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSceneSave$Profiles", GDSceneSave_Profiles_staticInitBody);
}

void GDSceneSave_Profiles_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSceneSave_Profiles", nullptr);
    java_register_class_name("GDSceneSave_Profiles", "org.allbinary.game.canvas.GDSceneSave$Profiles");
    java_register_method("GDSceneSave_Profiles", "allows", (void*) GDSceneSave_Profiles_allows);
    java_register_method("GDSceneSave_Profiles", "allows(String|)", (void*) GDSceneSave_Profiles_allows);
    java_register_method("GDSceneSave_Profiles", "allows@2", (void*) GDSceneSave_Profiles_allows);
    registered = true;
}

static void GDSceneSave_Profiles_initFields(GDSceneSave_Profiles* this) {
        
        
}
    

    void GDSceneSave_Profiles_init(GDSceneSave_Profiles* this, bool standard, const char* names) {
    GDSceneSave_Profiles_register();
    GDSceneSave_Profiles_staticInit();
        GDSceneSave_Profiles_initFields(this);
            J_S(J_SET(this->standard, standard));
            J_S(J_SET(this->names, J_X(java_string_split(names, ","))));
    }

    GDSceneSave_Profiles* GDSceneSave_Profiles_new(bool standard, const char* names) {
        GDSceneSave_Profiles* this = JAVA_NEW(GDSceneSave_Profiles);
        GDSceneSave_Profiles_init(this, standard, names);
        return this;
    }
    

    bool GDSceneSave_Profiles_allows(GDSceneSave_Profiles* this, const char* profile) {
            {
                J_VAR(void*, java_iterable_9, (void*) (J_X(java_string_split(profile, ","))));
                J_VAR(void*, java_iterator_9, java_is_array(java_iterable_9) ? nullptr : java_iterator_of(java_iterable_9));
                const int32_t java_length_9 = java_iterator_9 == nullptr ? java_array_length(java_iterable_9) : 0;
                for (int32_t java_index_9 = 0; java_iterator_9 == nullptr ? java_index_9 < java_length_9 : java_iterator_hasNext(java_iterator_9); java_index_9++) {
                    J_VAR(const char*, candidate, java_iterator_9 == nullptr ? J_F(((const char**) java_iterable_9)[java_index_9]) : (const char*) java_iterator_next(java_iterator_9));
                J_VAR(const char*, value, J_X(java_string_trim(candidate)));
                if (J_X((J_X(J_X((value[0] == '\0')) || J_X((strcmp(J_LS(GDSceneSave_staticInit(), GDSceneSave_DEFAULT), value) == 0)))) && J_F(this->standard))) {
                    return true;
                }
                if (J_X((value[0] == '\0'))) {
                    continue;
                }
                {
                    J_VAR(void*, java_iterable_12, (void*) (J_F(this->names)));
                    J_VAR(void*, java_iterator_12, java_is_array(java_iterable_12) ? nullptr : java_iterator_of(java_iterable_12));
                    const int32_t java_length_12 = java_iterator_12 == nullptr ? java_array_length(java_iterable_12) : 0;
                    for (int32_t java_index_12 = 0; java_iterator_12 == nullptr ? java_index_12 < java_length_12 : java_iterator_hasNext(java_iterator_12); java_index_12++) {
                        J_VAR(const char*, name, java_iterator_12 == nullptr ? J_F(((const char**) java_iterable_12)[java_index_12]) : (const char*) java_iterator_next(java_iterator_12));
                    if (J_X(java_string_equals(value, J_X(java_string_trim(name))))) {
                        return true;
                    }
                    }
                }
                }
            }
            return false;
    }


JAVA_REFS_OF(GDSceneSave_Definition, nullptr, JAVA_FIELD_OFFSET(GDSceneSave_Definition, profiles), JAVA_FIELD_OFFSET(GDSceneSave_Definition, types), JAVA_FIELD_OFFSET(GDSceneSave_Definition, globals), JAVA_FIELD_OFFSET(GDSceneSave_Definition, locals), -1);

    
    

static void GDSceneSave_Definition_staticInitBody(void) {
}

void GDSceneSave_Definition_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDSceneSave$Definition", GDSceneSave_Definition_staticInitBody);
}

void GDSceneSave_Definition_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDSceneSave_Definition", nullptr);
    java_register_class_name("GDSceneSave_Definition", "org.allbinary.game.canvas.GDSceneSave$Definition");
    java_register_method("GDSceneSave_Definition", "<new>", (void*) GDSceneSave_Definition_new);
    java_register_method("GDSceneSave_Definition", "variable", (void*) GDSceneSave_Definition_variable);
    java_register_method("GDSceneSave_Definition", "variable(String|boolean|)", (void*) GDSceneSave_Definition_variable);
    java_register_method("GDSceneSave_Definition", "variable@3", (void*) GDSceneSave_Definition_variable);
    java_register_method("GDSceneSave_Definition", "anyType", (void*) GDSceneSave_Definition_anyType);
    java_register_method("GDSceneSave_Definition", "anyType(String|GDExtensionObjectList|boolean|String|)", (void*) GDSceneSave_Definition_anyType);
    java_register_method("GDSceneSave_Definition", "anyType@5", (void*) GDSceneSave_Definition_anyType);
    registered = true;
}

static void GDSceneSave_Definition_initFields(GDSceneSave_Definition* this) {
        J_S(J_SET(this->profiles, J_X(HashMap_new())));
        J_S(J_SET(this->types, J_X(HashMap_new())));
        J_S(J_SET(this->globals, J_X(ArrayList_new())));
        J_S(J_SET(this->locals, J_X(ArrayList_new())));
}

void GDSceneSave_Definition_init(GDSceneSave_Definition* this) {
    GDSceneSave_Definition_register();
    GDSceneSave_Definition_staticInit();
    GDSceneSave_Definition_initFields(this);
}

GDSceneSave_Definition* GDSceneSave_Definition_new(void) {
    GDSceneSave_Definition* this = JAVA_NEW(GDSceneSave_Definition);
    GDSceneSave_Definition_init(this);
    return this;
}
    

    void GDSceneSave_Definition_variable(GDSceneSave_Definition* this, const char* name, bool global) {
            if (global) {
                J_S(ArrayList_add(J_F(this->globals), name));
            } else {
                J_S(ArrayList_add(J_F(this->locals), name));
            }
    }
    

    void GDSceneSave_Definition_anyType(GDSceneSave_Definition* this, const char* name, GDExtensionObjectList* factory, bool standard, const char* profiles) {
            J_S(HashMap_put(J_F(this->profiles), name, J_X(GDSceneSave_Profiles_new(standard, profiles))));
            J_S(HashMap_put(J_F(this->types), name, factory));
    }

