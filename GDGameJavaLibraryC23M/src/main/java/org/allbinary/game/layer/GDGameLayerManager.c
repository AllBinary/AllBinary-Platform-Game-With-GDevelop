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
JAVA_REFS_OF(GDGameLayerManager, &AllBinaryGameLayerManager_refs, JAVA_FIELD_OFFSET(GDGameLayerManager, geographicMapInterfaceArray), JAVA_FIELD_OFFSET(GDGameLayerManager, geographicMapCellTypeArray), JAVA_FIELD_OFFSET(GDGameLayerManager, layout), -1);







static void GDGameLayerManager_staticInitBody(void) {
    AllBinaryGameLayerManager_staticInit();
}

void GDGameLayerManager_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDGameLayerManager", GDGameLayerManager_staticInitBody);
}

void GDGameLayerManager_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDGameLayerManager", "AllBinaryGameLayerManager");
    java_register_class_name("GDGameLayerManager", "org.allbinary.game.layer.GDGameLayerManager");
    java_register_interfaces("GDGameLayerManager", " GeographicMapCompositeInterface ");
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
    registered = true;
}

static void GDGameLayerManager_initFields(GDGameLayerManager* this) {
    J_S(J_SET(this->geographicMapInterfaceArray, J_LS(BasicGeographicMap_staticInit(), BasicGeographicMap_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY)));
    J_S(J_SET(this->geographicMapCellTypeArray, J_LS(GeographicMapCellType_staticInit(), GeographicMapCellType_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)));
    J_S(J_SET(this->layout, 0));
}


void GDGameLayerManager_init(GDGameLayerManager* this, BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) {
    GDGameLayerManager_register();
    GDGameLayerManager_staticInit();
        J_S(AllBinaryGameLayerManager_init(&this->base, backgroundBasicColor, foregroundBasicColor, gameInfo));
        GDGameLayerManager_initFields(this);
}

GDGameLayerManager* GDGameLayerManager_new(BasicColor* backgroundBasicColor, BasicColor* foregroundBasicColor, GameInfo* gameInfo) {
    GDGameLayerManager* this = JAVA_NEW(GDGameLayerManager);
    GDGameLayerManager_init(this, backgroundBasicColor, foregroundBasicColor, gameInfo);
    return this;
}


// throws Exception
void GDGameLayerManager_remove(GDGameLayerManager* this, AllBinaryLayer* layerInterface) {
        if (layerInterface == nullptr) {
            J_S(({ void* c23_receiver = (void*) (J_F(this->base.base.base.logUtil)); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, "Remove: null", this, "remove"); }));
            return;
        }
        J_S(AllBinaryLayerManager_remove((void*) (&this->base), layerInterface));
}


BasicGeographicMap** GDGameLayerManager_getGeographicMapInterface(GDGameLayerManager* this) {
        return J_X(J_F(this->geographicMapInterfaceArray));
}


void GDGameLayerManager_setGeographicMapInterface(GDGameLayerManager* this, BasicGeographicMap** geographicMapInterfaceArray) {
        J_VAR(CommonStrings*, commonStrings, J_X(CommonStrings_getInstance()));
        J_S(({ auto jo1 = J_X(J_F(this->base.base.base.logUtil)); ({ void* c23_receiver = (void*) (jo1); ((typeof(&LogUtil_putF)) java_virtual_method(c23_receiver, "putF", "putF(String|Any|String|)", (void*) &LogUtil_putF))(c23_receiver, J_X(java_concat(J_F(commonStrings->START), java_string_of(this))), this, J_F(commonStrings->PROCESS)); }); }));
        J_S(J_SET(this->geographicMapInterfaceArray, geographicMapInterfaceArray));
        J_S(J_SET(this->geographicMapCellTypeArray, J_X(JAVA_ARRAY_NEW(GeographicMapCellType*, J_X(java_array_length(J_F(this->geographicMapInterfaceArray)))))));
        J_VAR(GeographicMapEventHandler*, geographicMapEventHandler, J_X(GeographicMapEventHandler_getInstance()));
        J_S(({ void* c23_receiver = (void*) (geographicMapEventHandler); ((typeof(&GeographicMapEventHandler_fireEvent)) java_virtual_method(c23_receiver, "fireEvent", "fireEvent()", (void*) &GeographicMapEventHandler_fireEvent))(c23_receiver); }));
        J_S(({ void* c23_receiver = (void*) (geographicMapEventHandler); ((typeof(&GeographicMapEventHandler_removeAllListeners)) java_virtual_method(c23_receiver, "removeAllListeners", "removeAllListeners()", (void*) &GeographicMapEventHandler_removeAllListeners))(c23_receiver); }));
}


GeographicMapCellType** GDGameLayerManager_geographicMapCellTypeArray(GDGameLayerManager* this) {
        return J_X(J_F(this->geographicMapCellTypeArray));
}

