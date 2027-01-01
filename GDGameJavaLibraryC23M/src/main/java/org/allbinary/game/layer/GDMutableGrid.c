// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDMutableGrid.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif


GDMutableGrid* GDMutableGrid_EMPTY;
JAVA_REFS_OF(GDMutableGrid, nullptr, JAVA_FIELD_OFFSET(GDMutableGrid, columns), JAVA_FIELD_OFFSET(GDMutableGrid, rows), JAVA_FIELD_OFFSET(GDMutableGrid, size), JAVA_FIELD_OFFSET(GDMutableGrid, stride), JAVA_FIELD_OFFSET(GDMutableGrid, ids), JAVA_FIELD_OFFSET(GDMutableGrid, source), JAVA_FIELD_OFFSET(GDMutableGrid, picture), JAVA_FIELD_OFFSET(GDMutableGrid, solid), JAVA_FIELD_OFFSET(GDMutableGrid, bounds), -1);




static void GDMutableGrid_copyCell(GDMutableGrid* this, int32_t at);

static void GDMutableGrid_rebuild(GDMutableGrid* this, GDGameLayer* map);





static void GDMutableGrid_staticInitBody(void) {
    J_S(J_SET(GDMutableGrid_EMPTY, J_X(GDMutableGrid_new())));
}

void GDMutableGrid_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDMutableGrid", GDMutableGrid_staticInitBody);
}

void GDMutableGrid_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDMutableGrid", nullptr);
    java_register_class_name("GDMutableGrid", "org.allbinary.game.layer.GDMutableGrid");
    java_register_method("GDMutableGrid", "<new>", (void*) GDMutableGrid_new);
    java_register_method("GDMutableGrid", "copyCell", (void*) GDMutableGrid_copyCell);
    java_register_method("GDMutableGrid", "copyCell(int|)", (void*) GDMutableGrid_copyCell);
    java_register_method("GDMutableGrid", "copyCell@2", (void*) GDMutableGrid_copyCell);
    java_register_method("GDMutableGrid", "rebuild", (void*) GDMutableGrid_rebuild);
    java_register_method("GDMutableGrid", "rebuild(GDGameLayer|)", (void*) GDMutableGrid_rebuild);
    java_register_method("GDMutableGrid", "rebuild@2", (void*) GDMutableGrid_rebuild);
    java_register_method("GDMutableGrid", "at", (void*) GDMutableGrid_at);
    java_register_method("GDMutableGrid", "at(GDGameLayer|GDGameLayer|)", (void*) GDMutableGrid_at);
    java_register_method("GDMutableGrid", "at@3", (void*) GDMutableGrid_at);
    java_register_method("GDMutableGrid", "id", (void*) GDMutableGrid_id);
    java_register_method("GDMutableGrid", "id(int|)", (void*) GDMutableGrid_id);
    java_register_method("GDMutableGrid", "id@2", (void*) GDMutableGrid_id);
    java_register_method("GDMutableGrid", "set", (void*) GDMutableGrid_set);
    java_register_method("GDMutableGrid", "set(GDGameLayer|int|int|)", (void*) GDMutableGrid_set);
    java_register_method("GDMutableGrid", "set@4", (void*) GDMutableGrid_set);
    java_register_method("GDMutableGrid", "snap", (void*) GDMutableGrid_snap);
    java_register_method("GDMutableGrid", "snap(GDGameLayer|GDGameLayer|int|)", (void*) GDMutableGrid_snap);
    java_register_method("GDMutableGrid", "snap@4", (void*) GDMutableGrid_snap);
    registered = true;
}

static void GDMutableGrid_initFields(GDMutableGrid* this) {
    
    
    
    
    J_S(J_SET(this->ids, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->source, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->picture, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->solid, J_X(JAVA_ARRAY_NEW(bool, 0))));
    J_S(J_SET(this->bounds, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
}


void GDMutableGrid_init(GDMutableGrid* this) {
    GDMutableGrid_register();
    GDMutableGrid_staticInit();
    GDMutableGrid_initFields(this);
}

GDMutableGrid* GDMutableGrid_new(void) {
    GDMutableGrid* this = JAVA_NEW(GDMutableGrid);
    GDMutableGrid_init(this);
    return this;
}


void GDMutableGrid_init7(GDMutableGrid* this, GDGameLayer* map, const char* resource, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* collision) {
    GDMutableGrid_register();
    GDMutableGrid_staticInit();
    GDMutableGrid_initFields(this);
        J_S(J_SET(this->columns, columns));
        J_S(J_SET(this->rows, rows));
        J_S(J_SET(this->size, size));
        J_VAR(Image*, image, J_X(GDWorldImage_load(resource)));
        J_S(J_SET(this->stride, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->source, J_X(JAVA_ARRAY_NEW(int32_t, J_X(({ auto jo1 = J_X(J_F(this->stride)); jo1 * J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })); }))))));
        J_S(({ auto jo2 = J_X(J_F(this->source)); auto jo3 = J_X(J_F(this->stride)); auto jo4 = J_X(J_F(this->stride)); ({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, jo2, 0, jo3, 0, 0, jo4, J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); }); }));
        J_S(J_SET(this->solid, J_X(JAVA_ARRAY_NEW(bool, J_X(({ auto jo5 = J_X(J_X(java_int32_divide(J_F(this->stride), size))); jo5 * (J_X(({ auto jo6 = J_X(J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); java_int32_divide(jo6, size); }))); }))))));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_X(java_string_split(collision, ","))));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(const char*, token, java_iterator_7 == nullptr ? J_F(((const char**) java_iterable_7)[java_index_7]) : (const char*) java_iterator_next(java_iterator_7));
            if (J_X(!J_X((J_X(java_string_trim(token))[0] == '\0')))) {
                J_S(J_SET((*JAVA_AT(J_F(this->solid), J_X(java_parse_int32(J_X(java_string_trim(token)), 10)))), true));
            }
            }
        }
        J_S(J_SET(this->picture, J_X(JAVA_ARRAY_NEW(int32_t, columns * rows * size * size))));
        J_VAR(const char**, tokens, J_X(java_string_split(cells, ",")));
        if (J_X(J_X(java_array_length(tokens)) != columns * rows)) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Bad grid length")));
        }
        J_S(J_SET(this->ids, J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(tokens))))));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->ids)))); i++) {
            J_S(J_SET((*JAVA_AT(J_F(this->ids), i)), J_X(java_parse_int32(J_F((*JAVA_AT(tokens, i))), 10))));
            J_S(GDMutableGrid_copyCell(this, i));
        }
        J_S(GDMutableGrid_rebuild(this, map));
}

GDMutableGrid* GDMutableGrid_new7(GDGameLayer* map, const char* resource, int32_t columns, int32_t rows, int32_t size, const char* cells, const char* collision) {
    GDMutableGrid* this = JAVA_NEW(GDMutableGrid);
    GDMutableGrid_init7(this, map, resource, columns, rows, size, cells, collision);
    return this;
}


static void GDMutableGrid_copyCell(GDMutableGrid* this, int32_t at) {
        int32_t id = J_X(J_L((*JAVA_AT(J_F(this->ids), at))));
        int32_t across = J_X(J_X(java_int32_divide(J_F(this->stride), J_F(this->size))));
        int32_t from = J_X(J_X((J_X(J_X(J_X(java_int32_divide(id, across)) * J_F(this->stride)) + J_X(java_int32_remainder(id, across)))) * J_F(this->size)));
        int32_t width = J_X(J_X(J_F(this->columns) * J_F(this->size)));
        int32_t to = J_X(J_X((J_X(J_X(J_X(java_int32_divide(at, J_F(this->columns))) * width) + J_X(java_int32_remainder(at, J_F(this->columns))))) * J_F(this->size)));
        for (int32_t y = 0; J_X(y < J_F(this->size)); y++) {
            if (id < 0) {
                J_S(Arrays_fill(J_F(this->picture), to + y * width, J_X(to + y * width + J_F(this->size)), 0));
            } else {
                J_S(java_array_copy(J_F(this->source), J_X(from + J_X(y * J_F(this->stride))), J_F(this->picture), to + y * width, J_F(this->size)));
            }
        }
}


static void GDMutableGrid_rebuild(GDMutableGrid* this, GDGameLayer* map) {
        J_S(JAVA_CALL(J_L((*JAVA_AT(J_F(map->worldImage), 0))), setFrame, J_F(this->picture)));
        J_VAR(int32_t*, rectangles, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_X(java_array_length(J_F(this->ids))) * 4))));
        int32_t used = 0;
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->ids)))); i++) {
            int32_t id = J_X(J_L((*JAVA_AT(J_F(this->ids), i))));
            if (J_X(id < 0 || J_X(!J_L((*JAVA_AT(J_F(this->solid), id)))))) {
                continue;
            }
            int32_t x = J_X(J_X(java_int32_remainder(i, J_F(this->columns))));
            int32_t y = J_X(J_X(java_int32_divide(i, J_F(this->columns))));
            int32_t left = J_X(J_X(JAVA_DIVIDE(J_X(x * J_L(J_F(map->gdObject)->width)), J_F(this->columns))));
            int32_t top = J_X(J_X(JAVA_DIVIDE(J_X(y * J_L(J_F(map->gdObject)->height)), J_F(this->rows))));
            J_S(J_SET((*JAVA_AT(rectangles, used++)), left));
            J_S(J_SET((*JAVA_AT(rectangles, used++)), top));
            J_S(({ auto jo1 = J_X(used++); J_SET((*JAVA_AT(rectangles, jo1)), J_X(J_X(JAVA_DIVIDE(J_X((x + 1) * J_L(J_F(map->gdObject)->width)), J_F(this->columns))) - left)); }));
            J_S(({ auto jo2 = J_X(used++); J_SET((*JAVA_AT(rectangles, jo2)), J_X(J_X(JAVA_DIVIDE(J_X((y + 1) * J_L(J_F(map->gdObject)->height)), J_F(this->rows))) - top)); }));
        }
        J_S(J_SET(this->bounds, J_X(Arrays_copyOf(rectangles, used))));
        J_S(J_SET(map->tileSurfaces, J_X(Arrays_copyOf(J_F(this->bounds), J_X(java_array_length(J_F(this->bounds)))))));
        for (int32_t r = 0; r < used; r += 4) {
            J_S((*JAVA_AT(J_F(map->tileSurfaces), r + 2)) = JAVA_NARROW((*JAVA_AT(J_F(map->tileSurfaces), r + 2)), (*JAVA_AT(J_F(map->tileSurfaces), r + 2)) + (J_L((*JAVA_AT(J_F(map->tileSurfaces), r))))));
            J_S((*JAVA_AT(J_F(map->tileSurfaces), r + 3)) = JAVA_NARROW((*JAVA_AT(J_F(map->tileSurfaces), r + 3)), (*JAVA_AT(J_F(map->tileSurfaces), r + 3)) + (J_L((*JAVA_AT(J_F(map->tileSurfaces), r + 1))))));
        }
}


int32_t GDMutableGrid_at(GDMutableGrid* this, GDGameLayer* map, GDGameLayer* cursor) {
        int32_t x = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(cursor->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(map->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); }))));
        int32_t y = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(cursor->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) - J_X(({ void* c23_receiver = (void*) (J_F(map->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); }))));
        if (J_X(J_X(x < 0 || y < 0 || J_X(x >= J_L(J_F(map->gdObject)->width))) || J_X(y >= J_L(J_F(map->gdObject)->height)))) {
            return -1;
        }
        return J_X(J_X(J_X((J_X(JAVA_DIVIDE(J_X(y * J_F(this->rows)), J_L(J_F(map->gdObject)->height)))) * J_F(this->columns)) + J_X(JAVA_DIVIDE(J_X(x * J_F(this->columns)), J_L(J_F(map->gdObject)->width)))));
}


int32_t GDMutableGrid_id(GDMutableGrid* this, int32_t cell) {
        return J_X(J_X((J_X(cell < 0 || J_X(cell >= J_X(java_array_length(J_F(this->ids))))) ? -1 : J_L((*JAVA_AT(J_F(this->ids), cell))))));
}


void GDMutableGrid_set(GDMutableGrid* this, GDGameLayer* map, int32_t cell, int32_t value) {
        if (J_X(J_X(J_X(J_X(cell < 0 || J_X(cell >= J_X(java_array_length(J_F(this->ids))))) || value < -1) || J_X(value >= J_X(java_array_length(J_F(this->solid))))) || J_X(J_L((*JAVA_AT(J_F(this->ids), cell))) == value))) {
            return;
        }
        J_S(J_SET((*JAVA_AT(J_F(this->ids), cell)), value));
        J_S(GDMutableGrid_copyCell(this, cell));
        J_S(GDMutableGrid_rebuild(this, map));
}


// throws Exception
void GDMutableGrid_snap(GDMutableGrid* this, GDGameLayer* map, GDGameLayer* cursor, int32_t cell) {
        if (cell < 0) {
            return;
        }
        int32_t x = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(map->gdObject)); ((typeof(&GDObject_X)) java_virtual_method(c23_receiver, "X", "X()", (void*) &GDObject_X))(c23_receiver); })) + J_X(JAVA_DIVIDE(J_X((J_X(J_X(2 * (J_X(java_int32_remainder(cell, J_F(this->columns))))) + 1)) * J_L(J_F(map->gdObject)->width)), (J_X(2 * J_F(this->columns)))))));
        int32_t y = J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(map->gdObject)); ((typeof(&GDObject_Y)) java_virtual_method(c23_receiver, "Y", "Y()", (void*) &GDObject_Y))(c23_receiver); })) + J_X(JAVA_DIVIDE(J_X((J_X(J_X(2 * (J_X(java_int32_divide(cell, J_F(this->columns))))) + 1)) * J_L(J_F(map->gdObject)->height)), (J_X(2 * J_F(this->rows)))))));
        J_S(({ auto jo1 = J_X(J_X(x - J_X(J_L(J_F(cursor->gdObject)->width) / 2))); auto jo2 = J_X(J_X(y - J_X(J_L(J_F(cursor->gdObject)->height) / 2))); ({ void* c23_receiver = (void*) (cursor); ((typeof(&GDGameLayer_setPosition)) java_virtual_method(c23_receiver, "setPosition", "setPosition(int|int|int|)", (void*) &GDGameLayer_setPosition))(c23_receiver, jo1, jo2, J_X(({ void* c23_receiver = (void*) (cursor); ((typeof(&AllBinaryLayer_getZP)) java_virtual_method(c23_receiver, "getZP", "getZP()", (void*) &AllBinaryLayer_getZP))(c23_receiver); }))); }); }));
        J_S(({ void* c23_receiver = (void*) (cursor); ((typeof(&GDGameLayer_updateGDObject)) java_virtual_method(c23_receiver, "updateGDObject", "updateGDObject(long|)", (void*) &GDGameLayer_updateGDObject))(c23_receiver, 0); }));
}

