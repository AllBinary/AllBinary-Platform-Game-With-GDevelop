// Generated Code Do Not Modify
#include "org/allbinary/game/canvas/GDExtensionObjectList.h"
#include "org/allbinary/game/layer/GDGameLayer.h"
#include "org/allbinary/game/layer/GDGameLayerFactory.h"
#include "org/allbinary/game/layer/GDWorldImage.h"
#include "org/allbinary/game/layer/special/GDConditionWithGroupActions.h"
#include "org/allbinary/game/layout/GDObject.h"
#include "org/allbinary/game/layout/GDObjectFactory.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/canvas/GDInstructionState.h")
#include "org/allbinary/game/canvas/GDInstructionState.h"
#endif


JAVA_REFS_OF(GDExtensionObjectList, nullptr, JAVA_FIELD_OFFSET(GDExtensionObjectList, layout), JAVA_FIELD_OFFSET(GDExtensionObjectList, name), JAVA_FIELD_OFFSET(GDExtensionObjectList, objects), JAVA_FIELD_OFFSET(GDExtensionObjectList, layers), JAVA_FIELD_OFFSET(GDExtensionObjectList, width), JAVA_FIELD_OFFSET(GDExtensionObjectList, height), JAVA_FIELD_OFFSET(GDExtensionObjectList, scale), JAVA_FIELD_OFFSET(GDExtensionObjectList, instances), JAVA_FIELD_OFFSET(GDExtensionObjectList, sequence), -1);







static void GDExtensionObjectList_staticInitBody(void) {
}

void GDExtensionObjectList_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.canvas.GDExtensionObjectList", GDExtensionObjectList_staticInitBody);
}

void GDExtensionObjectList_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDExtensionObjectList", nullptr);
    java_register_class_name("GDExtensionObjectList", "org.allbinary.game.canvas.GDExtensionObjectList");
    java_register_method("GDExtensionObjectList", "createGrid", (void*) GDExtensionObjectList_createGrid);
    java_register_method("GDExtensionObjectList", "createGrid(GDInstructionState|int|int|double|double|double|double|String|String|int|)", (void*) GDExtensionObjectList_createGrid);
    java_register_method("GDExtensionObjectList", "createGrid@11", (void*) GDExtensionObjectList_createGrid);
    java_register_method("GDExtensionObjectList", "fill", (void*) GDExtensionObjectList_fill);
    java_register_method("GDExtensionObjectList", "fill(GDInstructionState|GDObject|double|double|String|int|)", (void*) GDExtensionObjectList_fill);
    java_register_method("GDExtensionObjectList", "fill@7", (void*) GDExtensionObjectList_fill);
    java_register_method("GDExtensionObjectList", "create", (void*) GDExtensionObjectList_create);
    java_register_method("GDExtensionObjectList", "create(GDInstructionState|int|int|String|)", (void*) GDExtensionObjectList_create);
    java_register_method("GDExtensionObjectList", "create@5", (void*) GDExtensionObjectList_create);
    java_register_method("GDExtensionObjectList", "createSized", (void*) GDExtensionObjectList_createSized);
    java_register_method("GDExtensionObjectList", "createSized(GDInstructionState|int|int|String|int|int|GDWorldImage[]|)", (void*) GDExtensionObjectList_createSized);
    java_register_method("GDExtensionObjectList", "createSized@8", (void*) GDExtensionObjectList_createSized);
    registered = true;
}

static void GDExtensionObjectList_initFields(GDExtensionObjectList* this) {
    
    
    
    
    
    
    
    
    
}


void GDExtensionObjectList_init(GDExtensionObjectList* this, int32_t layout, const char* name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale) {
    GDExtensionObjectList_register();
    GDExtensionObjectList_staticInit();
    GDExtensionObjectList_initFields(this);
        J_S(J_SET(this->layout, layout));
        J_S(J_SET(this->name, name));
        J_S(J_SET(this->objects, objects));
        J_S(J_SET(this->layers, layers));
        J_S(J_SET(this->instances, instances));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->scale, scale));
        J_S(J_SET(this->sequence, J_X(({ void* c23_receiver = (void*) (instances); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))));
}

GDExtensionObjectList* GDExtensionObjectList_new(int32_t layout, const char* name, GDObjectFactory* objects, GDGameLayerFactory* layers, BasicArrayList* instances, int32_t width, int32_t height, float scale) {
    GDExtensionObjectList* this = JAVA_NEW(GDExtensionObjectList);
    GDExtensionObjectList_init(this, layout, name, objects, layers, instances, width, height, scale);
    return this;
}


// throws Exception
void GDExtensionObjectList_createGrid(GDExtensionObjectList* this, GDInstructionState* state, int32_t rows, int32_t columns, double x, double y, double rowSpacing, double columnSpacing, const char* batch, const char* layer, int32_t depth) {
        double stepX = J_X(J_X(((double) J_F(this->width)) + columnSpacing));
        double stepY = J_X(J_X(((double) J_F(this->height)) + rowSpacing));
        int32_t creation = 0;
        for (int32_t row = 0; row < rows; row++) {
            for (int32_t column = 0; column < columns; column++) {
                J_VAR(GDGameLayer*, item, J_X(((typeof(&GDExtensionObjectList_create)) java_virtual_method(this, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(this, state, J_X(java_double_to_int32((x + ((double) column) * stepX))), J_X(java_double_to_int32((y + ((double) row) * stepY))), layer)));
                J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(item->gdObject), "RowID", J_X(JAVA_BOX((row + 1)))); }));
                J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(item->gdObject), "ColumnID", J_X(JAVA_BOX((column + 1)))); }));
                J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(item->gdObject), "CreationID", J_X(JAVA_BOX((++creation)))); }));
                J_S(({ void* c23_receiver = (void*) (J_F(state->variables)); ((typeof(&GDInstructionVariables_set)) java_virtual_method(c23_receiver, "set", "set(Any|String|Any|)", (void*) &GDInstructionVariables_set))(c23_receiver, J_F(item->gdObject), "BatchID", batch); }));
                if (depth != 0) {
                    J_S(J_SET(J_F(item->gdObject)->zOrder, J_X(J_L(J_F(item->gdObject)->placementDepthBase) + depth)));
                    J_S(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_moveDXYZ)) java_virtual_method(c23_receiver, "moveDXYZ", "moveDXYZ(int|int|int|)", (void*) &AllBinaryLayer_moveDXYZ))(c23_receiver, 0, 0, J_X(({ auto jo1 = J_X(J_L(J_F(item->gdObject)->zOrder)); jo1 - J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })); }))); }));
                    J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_updateDepth)) java_virtual_method(c23_receiver, "updateDepth", "updateDepth(GDGameLayer|)", (void*) &GDInstructionState_updateDepth))(c23_receiver, item); }));
                }
            }
        }
}


// throws Exception
void GDExtensionObjectList_fill(GDExtensionObjectList* this, GDInstructionState* state, GDObject* target, double rowSpacing, double columnSpacing, const char* layer, int32_t depth) {
        double stepX = J_X(J_X(((double) J_F(this->width)) + columnSpacing));
        double stepY = J_X(J_X(((double) J_F(this->height)) + rowSpacing));
        if (stepX <= 0.0 || stepY <= 0.0) {
            return;
        }
        int32_t columns = J_X(J_X(java_double_to_int32(J_X(floor(J_X(((double) J_F(target->width)) / stepX))))));
        int32_t rows = J_X(J_X(java_double_to_int32(J_X(floor(J_X(((double) J_F(target->height)) / stepY))))));
        for (int32_t row = 0; row < rows; row++) {
            for (int32_t column = 0; column < columns; column++) {
                J_VAR(GDGameLayer*, item, J_X(((typeof(&GDExtensionObjectList_create)) java_virtual_method(this, "create", "create(GDInstructionState|int|int|String|)", (void*) &GDExtensionObjectList_create))(this, state, J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_X(java_double_to_int32((((double) column) * stepX)))), J_X(J_X(({ void* c23_receiver = (void*) (target); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_X(java_double_to_int32((((double) row) * stepY)))), layer)));
                J_S(J_SET(J_F(item->gdObject)->zOrder, J_X(J_L(J_F(item->gdObject)->placementDepthBase) + depth)));
                J_S(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_moveDXYZ)) java_virtual_method(c23_receiver, "moveDXYZ", "moveDXYZ(int|int|int|)", (void*) &AllBinaryLayer_moveDXYZ))(c23_receiver, 0, 0, J_X(({ auto jo1 = J_X(J_L(J_F(item->gdObject)->zOrder)); jo1 - J_X(({ void* c23_receiver = (void*) (item); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); })); }))); }));
                J_S(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_updateDepth)) java_virtual_method(c23_receiver, "updateDepth", "updateDepth(GDGameLayer|)", (void*) &GDInstructionState_updateDepth))(c23_receiver, item); }));
            }
        }
}


// throws Exception
GDGameLayer* GDExtensionObjectList_create(GDExtensionObjectList* this, GDInstructionState* state, int32_t x, int32_t y, const char* layer) {
        return J_X(J_X(((typeof(&GDExtensionObjectList_createSized)) java_virtual_method(this, "createSized", "createSized(GDInstructionState|int|int|String|int|int|GDWorldImage[]|)", (void*) &GDExtensionObjectList_createSized))(this, state, x, y, layer, J_F(this->width), J_F(this->height), J_LS(GDObject_staticInit(), GDObject_NO_SHARED_FRAME))));
}


// throws Exception
GDGameLayer* GDExtensionObjectList_createSized(GDExtensionObjectList* this, GDInstructionState* state, int32_t x, int32_t y, const char* layer, int32_t width, int32_t height, GDWorldImage** frame) {
        J_VAR(GDObject*, anyType, J_X(({ void* c23_receiver = (void*) (J_F(this->objects)); ((typeof(&GDObjectFactory_get)) java_virtual_method(c23_receiver, "get", "get(int|int|String|)", (void*) &GDObjectFactory_get))(c23_receiver, width, height, J_F(this->name)); })));
        J_S(J_SET(anyType->sharedFrame, frame));
        J_S(GDObject_set(anyType, "", x, y, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_creationDepth)) java_virtual_method(c23_receiver, "creationDepth", "creationDepth(String|)", (void*) &GDInstructionState_creationDepth))(c23_receiver, layer); }))));
        J_S(J_SET(anyType->gdLayerName, layer));
        J_S(J_SET(anyType->placementDepthBase, J_X(({ void* c23_receiver = (void*) (state); ((typeof(&GDInstructionState_layerDepthOffset)) java_virtual_method(c23_receiver, "layerDepthOffset", "layerDepthOffset(String|)", (void*) &GDInstructionState_layerDepthOffset))(c23_receiver, layer); }))));
        J_VAR(GDGameLayer*, instance, J_X(({ void* c23_receiver = (void*) (J_F(this->layers)); ((typeof(&GDGameLayerFactory_create)) java_virtual_method(c23_receiver, "create", "create(int|String|GDObject|float|float|GDConditionWithGroupActions|)", (void*) &GDGameLayerFactory_create))(c23_receiver, J_F(this->layout), J_X(java_concat(J_X(java_concat(J_F(this->name), "_extension_")), java_string_of(this->sequence++))), anyType, J_F(this->scale), J_F(this->scale), J_LS(GDConditionWithGroupActions_staticInit(), GDConditionWithGroupActions_NULL_GD_CONDITION_WITH_GROUP_ACTIONS)); })));
        J_S(({ void* c23_receiver = (void*) (instance); ((typeof(&CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager)) java_virtual_method(c23_receiver, "setAllBinaryGameLayerManager", "setAllBinaryGameLayerManager(AllBinaryGameLayerManager|)", (void*) &CollidableDestroyableDamageableLayer_setAllBinaryGameLayerManager))(c23_receiver, J_F(state->layerManager)); }));
        J_S(({ void* c23_receiver = (void*) (instance); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
        J_S(({ void* c23_receiver = (void*) (J_F(this->instances)); ((typeof(&BasicArrayList_add)) java_virtual_method(c23_receiver, "add", "add(Any|)", (void*) &BasicArrayList_add))(c23_receiver, instance); }));
        J_S(({ void* c23_receiver = (void*) (J_F(state->layerManager)); ((typeof(&LayerManager_insert)) java_virtual_method(c23_receiver, "insert", "insert(AllBinaryLayer|)", (void*) &LayerManager_insert))(c23_receiver, instance); }));
        return J_X(instance);
}

