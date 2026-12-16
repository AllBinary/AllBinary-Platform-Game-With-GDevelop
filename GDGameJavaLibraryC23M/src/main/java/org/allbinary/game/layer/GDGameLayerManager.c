// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDGameLayerManager.h"
#include "org/allbinary/game/GameInfo.h"
#include "org/allbinary/graphics/color/BasicColor.h"
#include "org/allbinary/layer/AllBinaryLayer.h"
#include "org/allbinary/string/CommonStrings.h"
#include "org/allbinary/media/graphics/geography/map/BasicGeographicMap.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapCellType.h"
#include "org/allbinary/media/graphics/geography/map/GeographicMapEventHandler.h"
#if __has_include("org/allbinary/game/layer/AllBinaryGameLayerManager.h")
#include "org/allbinary/game/layer/AllBinaryGameLayerManager.h"
#endif


int32_t GDGameLayerManager_MAX_LEVEL = 7;






void GDGameLayerManager_staticInit(void) {
    static bool initialized = false;
    if (initialized) {
        return;
    }
    initialized = true;
}

void GDGameLayerManager_register(void) {
    static bool registered = false;
    if (registered) {
        return;
    }
    registered = true;
    java_register_class("GDGameLayerManager", "AllBinaryGameLayerManager");
    java_register_method("GDGameLayerManager", "remove", (void*) GDGameLayerManager_remove);
    java_register_method("GDGameLayerManager", "remove(AllBinaryLayer|)", (void*) GDGameLayerManager_remove);
    java_register_method("GDGameLayerManager", "remove@2", (void*) GDGameLayerManager_remove);
    java_register_method("GDGameLayerManager", "getGeographicMapInterface", (void*) GDGameLayerManager_getGeographicMapInterface);
    java_register_method("GDGameLayerManager", "getGeographicMapInterface()", (void*) GDGameLayerManager_getGeographicMapInterface);
    java_register_method("GDGameLayerManager", "getGeographicMapInterface@1", (void*) GDGameLayerManager_getGeographicMapInterface);
    java_register_method("GDGameLayerManager", "setGeographicMapInterface", (void*) GDGameLayerManager_setGeographicMapInterface);
    java_register_method("GDGameLayerManager", "setGeographicMapInterface(BasicGeographicMap[]|)", (void*) GDGameLayerManager_setGeographicMapInterface);
    java_register_method("GDGameLayerManager", "setGeographicMapInterface@2", (void*) GDGameLayerManager_setGeographicMapInterface);
    java_register_method("GDGameLayerManager", "geographicMapCellTypeArray", (void*) GDGameLayerManager_geographicMapCellTypeArray);
    java_register_method("GDGameLayerManager", "geographicMapCellTypeArray()", (void*) GDGameLayerManager_geographicMapCellTypeArray);
    java_register_method("GDGameLayerManager", "geographicMapCellTypeArray@1", (void*) GDGameLayerManager_geographicMapCellTypeArray);
}

static void GDGameLayerManager_initFields(GDGameLayerManager* this) {
    this->geographicMapInterfaceArray = (BasicGeographicMap_staticInit(), BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY);
    this->geographicMapCellTypeArray = (GeographicMapCellType_staticInit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY);
    this->layout = 0;
}


void GDGameLayerManager_init(GDGameLayerManager* this, BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) {
    GDGameLayerManager_register();
    GDGameLayerManager_staticInit();
        AllBinaryGameLayerManager_init(&this->base, backgroundBasicColor, foregroundBasicColor, gameInfo);
        GDGameLayerManager_initFields(this);
}

GDGameLayerManager* GDGameLayerManager_new(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) {
    GDGameLayerManager* this = java_object_alloc(sizeof(GDGameLayerManager), "GDGameLayerManager");
    GDGameLayerManager_init(this, backgroundBasicColor, foregroundBasicColor, gameInfo);
    return this;
}


// throws Exception
void GDGameLayerManager_remove(GDGameLayerManager* this, AllBinaryLayer* layerInterface) {
        if (layerInterface == nullptr) {
            ({ void* c23_receiver = (void*) (this->base.base.base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, "Remove: null", this, "remove"); });
            return;
        }
        AllBinaryLayerManager_remove((void*) (&this->base), layerInterface);
}


BasicGeographicMap** GDGameLayerManager_getGeographicMapInterface(GDGameLayerManager* this) {
        return this->geographicMapInterfaceArray;
}


void GDGameLayerManager_setGeographicMapInterface(GDGameLayerManager* this, BasicGeographicMap** geographicMapInterfaceArray) {
        CommonStrings* commonStrings = CommonStrings_getInstance();
        ({ void* c23_receiver = (void*) (this->base.base.base.logUtil); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, java_concat(commonStrings->START, java_string_of(this)), this, commonStrings->PROCESS); });
        this->geographicMapInterfaceArray = geographicMapInterfaceArray;
        this->geographicMapCellTypeArray = ((GeographicMapCellType**) java_array_new(sizeof(GeographicMapCellType*), java_array_length(this->geographicMapInterfaceArray)));
        GeographicMapEventHandler* geographicMapEventHandler = GeographicMapEventHandler_getInstance();
        ({ void* c23_receiver = (void*) (geographicMapEventHandler); ((typeof(&GeographicMapEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent()", (void*) &GeographicMapEventHandler_fireEvent))(c23_receiver); });
        ({ void* c23_receiver = (void*) (geographicMapEventHandler); ((typeof(&GeographicMapEventHandler_removeAllListeners)) java_virtual_method(c23_receiver, "removeAllListeners", "removeAllListeners()", (void*) &GeographicMapEventHandler_removeAllListeners))(c23_receiver); });
}


GeographicMapCellType** GDGameLayerManager_geographicMapCellTypeArray(GDGameLayerManager* this) {
        return this->geographicMapCellTypeArray;
}

