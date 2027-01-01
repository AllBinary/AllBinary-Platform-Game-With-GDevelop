// Generated Code Do Not Modify
#include "org/allbinary/gdevelop/json/GDProject.h"
#include "org/allbinary/graphics/PointFactory.h"
#include "org/allbinary/graphics/Rectangle.h"
#include "org/allbinary/graphics/RectangleFactory.h"
#include "org/allbinary/logic/communication/log/LogUtil.h"
#include "org/allbinary/logic/string/StringUtil.h"
#include "org/allbinary/util/BasicArrayList.h"
#include "org/allbinary/util/BasicArrayListD.h"
#include "org/json/JSONArray.h"
#include "org/json/JSONException.h"
#include "org/json/JSONObject.h"
#if __has_include("org/allbinary/gdevelop/json/GDIde.h")
#include "org/allbinary/gdevelop/json/GDIde.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDResourcesManager.h")
#include "org/allbinary/gdevelop/json/GDResourcesManager.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDProjectStrings.h")
#include "org/allbinary/gdevelop/json/GDProjectStrings.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDObjectFactory.h")
#include "org/allbinary/gdevelop/json/GDObjectFactory.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDVariable.h")
#include "org/allbinary/gdevelop/json/GDVariable.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDLayout.h")
#include "org/allbinary/gdevelop/json/GDLayout.h"
#endif
#if __has_include("org/allbinary/gdevelop/json/GDExternalLayout.h")
#include "org/allbinary/gdevelop/json/GDExternalLayout.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif
#if __has_include("org/allbinary/graphics/PointFactory.h")
#include "org/allbinary/graphics/PointFactory.h"
#endif
#if __has_include("org/allbinary/logic/string/StringUtil.h")
#include "org/allbinary/logic/string/StringUtil.h"
#endif


JAVA_REFS_OF(GDProject, nullptr, JAVA_FIELD_OFFSET(GDProject, logUtil), JAVA_FIELD_OFFSET(GDProject, LOAD), JAVA_FIELD_OFFSET(GDProject, OBJECTS), JAVA_FIELD_OFFSET(GDProject, VARIABLES), JAVA_FIELD_OFFSET(GDProject, LAYOUTS), JAVA_FIELD_OFFSET(GDProject, EXTERNAL_LAYOUT), JAVA_FIELD_OFFSET(GDProject, gdIde), JAVA_FIELD_OFFSET(GDProject, packageName), JAVA_FIELD_OFFSET(GDProject, name), JAVA_FIELD_OFFSET(GDProject, version), JAVA_FIELD_OFFSET(GDProject, gameResolutionSize), JAVA_FIELD_OFFSET(GDProject, maxFPS), JAVA_FIELD_OFFSET(GDProject, minFPS), JAVA_FIELD_OFFSET(GDProject, verticalSyncActivatedByDefault), JAVA_FIELD_OFFSET(GDProject, scaleMode), JAVA_FIELD_OFFSET(GDProject, adaptGameResolutionAtRuntime), JAVA_FIELD_OFFSET(GDProject, sizeOnStartupMode), JAVA_FIELD_OFFSET(GDProject, projectUuid), JAVA_FIELD_OFFSET(GDProject, resourcesManager), JAVA_FIELD_OFFSET(GDProject, objectList), JAVA_FIELD_OFFSET(GDProject, variableList), JAVA_FIELD_OFFSET(GDProject, layoutList), JAVA_FIELD_OFFSET(GDProject, externalLayoutList), -1);



static void GDProject_staticInitBody(void) {
}

void GDProject_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.gdevelop.json.GDProject", GDProject_staticInitBody);
}

void GDProject_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDProject", nullptr);
    java_register_class_name("GDProject", "org.allbinary.gdevelop.json.GDProject");
    java_register_method("GDProject", "<new>", (void*) GDProject_new);
    java_register_method("GDProject", "load", (void*) GDProject_load);
    java_register_method("GDProject", "load(JSONObject|)", (void*) GDProject_load);
    java_register_method("GDProject", "load@2", (void*) GDProject_load);
    registered = true;
}

static void GDProject_initFields(GDProject* this) {
    J_S(J_SET(this->logUtil, J_X(LogUtil_getInstance())));
    J_S(J_SET(this->LOAD, "load"));
    J_S(J_SET(this->OBJECTS, "GDObjects: "));
    J_S(J_SET(this->VARIABLES, "GDVariables: "));
    J_S(J_SET(this->LAYOUTS, "GDLayouts: "));
    J_S(J_SET(this->EXTERNAL_LAYOUT, "GDExternalLayouts: "));
    J_S(J_SET(this->gdIde, J_X(GDIde_new())));
    J_S(J_SET(this->packageName, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->name, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->version, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->gameResolutionSize, J_LS(RectangleFactory_staticInit(), RectangleFactory_SINGLETON)));
    
    
    
    J_S(J_SET(this->scaleMode, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    
    J_S(J_SET(this->sizeOnStartupMode, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->projectUuid, J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)));
    J_S(J_SET(this->resourcesManager, J_LS(GDResourcesManager_staticInit(), GDResourcesManager_NULL_GDRESOURCEMANAGER)));
    J_S(J_SET(this->objectList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->variableList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->layoutList, J_X(BasicArrayListD_new())));
    J_S(J_SET(this->externalLayoutList, J_X(BasicArrayListD_new())));
}

void GDProject_init(GDProject* this) {
    GDProject_register();
    GDProject_staticInit();
    GDProject_initFields(this);
}

GDProject* GDProject_new(void) {
    GDProject* this = JAVA_NEW(GDProject);
    GDProject_init(this);
    return this;
}


// throws JSONException
void GDProject_load(GDProject* this, JSONObject* gameAsConfiguration) {
        J_VAR(GDProjectStrings*, gdProjectStrings, J_X(GDProjectStrings_getInstance()));
        J_S(({ void* c23_receiver = (void*) (J_F(this->gdIde)); ((typeof(&GDIde_load)) java_virtual_method(c23_receiver, "load", "load(JSONObject|)", (void*) &GDIde_load))(c23_receiver, gameAsConfiguration); }));
        J_VAR(JSONObject*, properties, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->PROPERTIES)); })));
        J_S(J_SET(this->packageName, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->PACKAGE_NAME)); }))));
        J_S(J_SET(this->name, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->NAME)); }))));
        J_S(J_SET(this->version, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->VERSION)); }))));
        int32_t width = J_X(J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->WINDOW_WIDTH)); })));
        int32_t height = J_X(J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->WINDOW_HEIGHT)); })));
        J_S(J_SET(this->gameResolutionSize, J_X(Rectangle_new(J_L(J_X(PointFactory_getInstance())->ZERO_ZERO), width, height))));
        J_S(J_SET(this->maxFPS, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->MAX_FPS)); }))));
        J_S(J_SET(this->minFPS, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getInt)) java_virtual_method(c23_receiver, "getInt", "getInt(String|)", (void*) &JSONObject_getInt))(c23_receiver, J_F(gdProjectStrings->MIN_FPS)); }))));
        J_S(J_SET(this->verticalSyncActivatedByDefault, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->VERTICAL_SYNC)); }))));
        J_S(J_SET(this->scaleMode, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->SCALE_MODE)); }))));
        J_S(J_SET(this->adaptGameResolutionAtRuntime, J_X(J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME)); })) && J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getBoolean)) java_virtual_method(c23_receiver, "getBoolean", "getBoolean(String|)", (void*) &JSONObject_getBoolean))(c23_receiver, J_F(gdProjectStrings->ADAPT_GAME_RESOLUTION_AT_RUNTIME)); })))));
        J_S(J_SET(this->sizeOnStartupMode, J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->SIZE_ON_STARTUP_MODE)); }))));
        J_S(J_SET(this->projectUuid, J_X((J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_has)) java_virtual_method(c23_receiver, "has", "has(String|)", (void*) &JSONObject_has))(c23_receiver, J_F(gdProjectStrings->PROJECT_UUID)); })) ? J_X(({ void* c23_receiver = (void*) (properties); ((typeof(&JSONObject_getString)) java_virtual_method(c23_receiver, "getString", "getString(String|)", (void*) &JSONObject_getString))(c23_receiver, J_F(gdProjectStrings->PROJECT_UUID)); })) : J_L(J_X(StringUtil_getInstance())->EMPTY_STRING)))));
        J_VAR(JSONObject*, resourceJSONObject, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(String|)", (void*) &JSONObject_getJSONObject))(c23_receiver, J_F(gdProjectStrings->RESOURCES)); })));
        J_S(J_SET(this->resourcesManager, J_X(GDResourcesManager_new(resourceJSONObject))));
        J_VAR(GDObjectFactory*, objectFactory, J_X(GDObjectFactory_getInstance()));
        J_VAR(JSONArray*, objectJSONArray, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->OBJECTS)); })));
        int32_t size = J_X(J_X(({ void* c23_receiver = (void*) (objectJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        J_VAR0(JSONObject*, objectJSONObject);
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(objectJSONObject, J_X(({ void* c23_receiver = (void*) (objectJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->objectList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ void* c23_receiver = (void*) (objectFactory); ((typeof(&GDObjectFactory_create)) java_virtual_method(c23_receiver, "create", "create(JSONObject|)", (void*) &GDObjectFactory_create))(c23_receiver, objectJSONObject); }))); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat("GDObjects: ", java_string_of(J_X(({ void* c23_receiver = (void*) (J_F(this->objectList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))))), this, "load"); }));
        J_VAR(JSONArray*, variableJSONArray, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->VARIABLES)); })));
        J_S(size = J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->variableList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(({ GDVariable_staticInit(); GDVariable_new(J_X(({ void* c23_receiver = (void*) (variableJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))); }))); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat("GDVariables: ", java_string_of(J_X(({ void* c23_receiver = (void*) (J_F(this->variableList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))))), this, "load"); }));
        J_VAR(JSONArray*, layoutsJSONArray, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->LAYOUTS)); })));
        J_S(size = J_X(({ void* c23_receiver = (void*) (layoutsJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(objectJSONObject, J_X(({ void* c23_receiver = (void*) (layoutsJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->layoutList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(GDLayout_new(objectJSONObject))); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat("GDLayouts: ", java_string_of(J_X(({ void* c23_receiver = (void*) (J_F(this->layoutList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))))), this, "load"); }));
        J_VAR(JSONArray*, externalLayoutsJSONArray, J_X(({ void* c23_receiver = (void*) (gameAsConfiguration); ((typeof(&JSONObject_getJSONArray)) java_virtual_method(c23_receiver, "getJSONArray", "getJSONArray(String|)", (void*) &JSONObject_getJSONArray))(c23_receiver, J_F(gdProjectStrings->EXTERNAL_LAYOUTS)); })));
        J_S(size = J_X(({ void* c23_receiver = (void*) (externalLayoutsJSONArray); ((typeof(&JSONArray_length)) java_virtual_method(c23_receiver, "length", "length()", (void*) &JSONArray_length))(c23_receiver); })));
        for (int32_t index = 0; index < size; index++) {
            J_S(J_SETV(objectJSONObject, J_X(({ void* c23_receiver = (void*) (externalLayoutsJSONArray); ((typeof(&JSONArray_getJSONObject)) java_virtual_method(c23_receiver, "getJSONObject", "getJSONObject(int|)", (void*) &JSONArray_getJSONObject))(c23_receiver, index); }))));
            J_S(({ void* c23_receiver = (void*) (J_F(this->externalLayoutList)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, J_X(GDExternalLayout_new(objectJSONObject))); }));
        }
        J_S(({ void* c23_receiver = (void*) (J_F(this->logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat("GDExternalLayouts: ", java_string_of(J_X(({ void* c23_receiver = (void*) (J_F(this->externalLayoutList)); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))))), this, "load"); }));
}

