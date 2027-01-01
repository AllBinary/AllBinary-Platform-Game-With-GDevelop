// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDTiledScene.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


typedef struct GDTiledScene_MapData GDTiledScene_MapData;
struct GDTiledScene_MapData {
    int32_t** layers;
    bool animated;
    int32_t tileSize;
};
extern const JavaRefs GDTiledScene_MapData_refs;


GDTiledScene_MapData* GDTiledScene_MapData_new(int32_t tileSize, bool animated, const char** layers);
    
void GDTiledScene_MapData_init(GDTiledScene_MapData* this, int32_t tileSize, bool animated, const char** layers);
#define GDTiledScene_MapData_new3 GDTiledScene_MapData_new
#define GDTiledScene_MapData_init3 GDTiledScene_MapData_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDTiledScene_MapData_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDTiledScene_MapData_register(void);

    
GDTiledScene* GDTiledScene_EMPTY;
JAVA_REFS_OF(GDTiledScene, nullptr, JAVA_FIELD_OFFSET(GDTiledScene, maps), JAVA_FIELD_OFFSET(GDTiledScene, atlas), JAVA_FIELD_OFFSET(GDTiledScene, frame), JAVA_FIELD_OFFSET(GDTiledScene, stride), JAVA_FIELD_OFFSET(GDTiledScene, width), JAVA_FIELD_OFFSET(GDTiledScene, height), JAVA_FIELD_OFFSET(GDTiledScene, fps), JAVA_FIELD_OFFSET(GDTiledScene, elapsed), JAVA_FIELD_OFFSET(GDTiledScene, lastIndex), JAVA_FIELD_OFFSET(GDTiledScene, lastMode), JAVA_FIELD_OFFSET(GDTiledScene, lastFile), JAVA_FIELD_OFFSET(GDTiledScene, lastFrame), JAVA_FIELD_OFFSET(GDTiledScene, tick), JAVA_FIELD_OFFSET(GDTiledScene, file), JAVA_FIELD_OFFSET(GDTiledScene, mode), JAVA_FIELD_OFFSET(GDTiledScene, index), JAVA_FIELD_OFFSET(GDTiledScene, speed), -1);






static void GDTiledScene_staticInitBody(void) {
    J_S(J_SET(GDTiledScene_EMPTY, J_X(GDTiledScene_new())));
}

void GDTiledScene_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDTiledScene", GDTiledScene_staticInitBody);
}

void GDTiledScene_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTiledScene", nullptr);
    java_register_class_name("GDTiledScene", "org.allbinary.game.layer.GDTiledScene");
    java_register_method("GDTiledScene", "<new>", (void*) GDTiledScene_new);
    java_register_method("GDTiledScene", "add", (void*) GDTiledScene_add);
    java_register_method("GDTiledScene", "add(String|String|int|int|int|boolean|String[]|)", (void*) GDTiledScene_add);
    java_register_method("GDTiledScene", "add@8", (void*) GDTiledScene_add);
    java_register_method("GDTiledScene", "update", (void*) GDTiledScene_update);
    java_register_method("GDTiledScene", "update(GDWorldImage|long|)", (void*) GDTiledScene_update);
    java_register_method("GDTiledScene", "update@3", (void*) GDTiledScene_update);
    registered = true;
}

static void GDTiledScene_initFields(GDTiledScene* this) {
    J_S(J_SET(this->maps, J_X(HashMap_new())));
    J_S(J_SET(this->atlas, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->frame, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    
    
    J_S(J_SET(this->lastIndex, -1));
    J_S(J_SET(this->lastMode, ""));
    J_S(J_SET(this->lastFile, ""));
    J_S(J_SET(this->lastFrame, -1));
    
    J_S(J_SET(this->file, ""));
    J_S(J_SET(this->mode, ""));
    
    
}


void GDTiledScene_init(GDTiledScene* this) {
    GDTiledScene_register();
    GDTiledScene_staticInit();
    GDTiledScene_initFields(this);
}

GDTiledScene* GDTiledScene_new(void) {
    GDTiledScene* this = JAVA_NEW(GDTiledScene);
    GDTiledScene_init(this);
    return this;
}


void GDTiledScene_init5(GDTiledScene* this, const char* file, const char* mode, int32_t index, double fps, double speed) {
    GDTiledScene_register();
    GDTiledScene_staticInit();
    GDTiledScene_initFields(this);
        J_S(J_SET(this->file, file));
        J_S(J_SET(this->mode, mode));
        J_S(J_SET(this->index, index));
        J_S(J_SET(this->fps, fps));
        J_S(J_SET(this->speed, speed));
}

GDTiledScene* GDTiledScene_new5(const char* file, const char* mode, int32_t index, double fps, double speed) {
    GDTiledScene* this = JAVA_NEW(GDTiledScene);
    GDTiledScene_init5(this, file, mode, index, fps, speed);
    return this;
}


// throws Exception
void GDTiledScene_add(GDTiledScene* this, const char* file, const char* texture, int32_t w, int32_t h, int32_t tileSize, bool animated, const char** layers) {
        if (J_X(J_X(java_array_length(J_F(this->atlas))) == 0)) {
            J_VAR(Image*, source, J_X(GDWorldImage_load(texture)));
            J_S(J_SET(this->stride, J_X(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
            J_S(J_SET(this->atlas, J_X(JAVA_ARRAY_NEW(int32_t, J_X(({ auto jo1 = J_X(J_F(this->stride)); jo1 * J_X(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })); }))))));
            J_S(({ auto jo2 = J_X(J_F(this->atlas)); auto jo3 = J_X(J_F(this->stride)); auto jo4 = J_X(J_F(this->stride)); ({ void* c23_receiver = (void*) (source); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, jo2, 0, jo3, 0, 0, jo4, J_X(({ void* c23_receiver = (void*) (source); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); }); }));
            J_S(J_SET(this->width, w));
            J_S(J_SET(this->height, h));
            J_S(J_SET(this->frame, J_X(JAVA_ARRAY_NEW(int32_t, w * h))));
        }
        if (J_X(J_X(J_F(this->width) != w) || J_X(J_F(this->height) != h))) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Inconsistent map size ", file)))));
        }
        J_S(({ auto jo5 = J_X(file); HashMap_put(J_F(this->maps), jo5, J_X(GDTiledScene_MapData_new(tileSize, animated, layers))); }));
}


void GDTiledScene_update(GDTiledScene* this, GDWorldImage* image, int64_t milliseconds) {
        J_VAR(GDTiledScene_MapData*, map, J_X(HashMap_get(J_F(this->maps), J_F(this->file))));
        if (map == nullptr) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", J_X(java_concat("Unknown Tiled map ", J_F(this->file))))));
        }
        if (J_X(J_X(J_F(map->animated) && J_X(J_F(this->speed) > 0.0)) && J_X(J_F(this->fps) > 0.0))) {
            J_S(this->elapsed += J_X(J_X(((double) milliseconds) * 0.001 * J_F(this->fps)) * J_F(this->speed)));
            int32_t frames = J_X(J_X(java_double_to_int32(J_F(this->elapsed))));
            this->tick += frames;
            this->elapsed -= frames;
        }
        if (J_X(J_X(J_X(J_X(J_F(this->tick) == J_F(this->lastFrame)) && J_X(J_F(this->index) == J_F(this->lastIndex))) && J_X(java_string_equals(J_F(this->mode), J_F(this->lastMode)))) && J_X(java_string_equals(J_F(this->file), J_F(this->lastFile))))) {
            return;
        }
        J_S(Arrays_fill(J_F(this->frame), 0));
        for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(map->layers)))); i++) {
            J_VAR(int32_t*, layer, J_L((*JAVA_AT(J_F(map->layers), i))));
            if (J_X(((bool) (J_X(java_string_equals("index", J_F(this->mode))) ? J_X(i != J_F(this->index)) : J_X(J_X(java_string_equals("visible", J_F(this->mode))) && J_X(J_F((*JAVA_AT(layer, 0))) == 0)))))) {
                continue;
            }
            int32_t size = J_X(J_F(map->tileSize));
            int32_t offset = 1;
            while (J_X(offset < J_X(java_array_length(layer)))) {
                int32_t x = J_X(J_F((*JAVA_AT(layer, offset++))));
                int32_t y = J_X(J_F((*JAVA_AT(layer, offset++))));
                int32_t flags = J_X(J_F((*JAVA_AT(layer, offset++))));
                int32_t count = J_X(J_F((*JAVA_AT(layer, offset++))));
                int32_t sample = J_X(J_X(offset + J_X(J_X(java_math_floorMod(J_F(this->tick), count)) * 2)));
                int32_t u = J_X(J_F((*JAVA_AT(layer, sample))));
                int32_t v = J_X(J_F((*JAVA_AT(layer, sample + 1))));
                offset += count * 2;
                for (int32_t dy = 0; dy < size; dy++) {
                    if (J_X(y + dy < 0 || J_X(y + dy >= J_F(this->height)))) {
                        continue;
                    }
                    int32_t iy = ((flags & 2) == 0 ? dy : size - 1 - dy);
                    for (int32_t dx = 0; dx < size; dx++) {
                        if (J_X(x + dx < 0 || J_X(x + dx >= J_F(this->width)))) {
                            continue;
                        }
                        int32_t ix = ((flags & 4) == 0 ? dx : size - 1 - dx);
                        int32_t pixel = J_X(J_X(((flags & 1) == 0 ? J_L((*JAVA_AT(J_F(this->atlas), J_X(J_X(J_X((v + iy) * J_F(this->stride)) + u) + ix)))) : J_L((*JAVA_AT(J_F(this->atlas), J_X(J_X(J_X((v + ix) * J_F(this->stride)) + u) + iy)))))));
                        if (J_X(J_X(java_int32_unsigned_shift(pixel, (int32_t) (24))) != 0)) {
                            J_S(J_SET((*JAVA_AT(J_F(this->frame), J_X(J_X(J_X((y + dy) * J_F(this->width)) + x) + dx))), pixel));
                        }
                    }
                }
            }
        }
        J_S(J_SET(this->lastFrame, J_F(this->tick)));
        J_S(J_SET(this->lastIndex, J_F(this->index)));
        J_S(J_SET(this->lastMode, J_F(this->mode)));
        J_S(J_SET(this->lastFile, J_F(this->file)));
        J_S(({ void* c23_receiver = (void*) (image); ((typeof(&GDWorldImage_setFrame)) java_virtual_method(c23_receiver, "setFrame", "setFrame(int[]|)", (void*) &GDWorldImage_setFrame))(c23_receiver, J_F(this->frame)); }));
}


JAVA_REFS_OF(GDTiledScene_MapData, nullptr, JAVA_FIELD_OFFSET(GDTiledScene_MapData, layers), JAVA_FIELD_OFFSET(GDTiledScene_MapData, animated), JAVA_FIELD_OFFSET(GDTiledScene_MapData, tileSize), -1);

    

static void GDTiledScene_MapData_staticInitBody(void) {
}

void GDTiledScene_MapData_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDTiledScene$MapData", GDTiledScene_MapData_staticInitBody);
}

void GDTiledScene_MapData_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDTiledScene_MapData", nullptr);
    java_register_class_name("GDTiledScene_MapData", "org.allbinary.game.layer.GDTiledScene$MapData");
    registered = true;
}

static void GDTiledScene_MapData_initFields(GDTiledScene_MapData* this) {
        
        
        
}
    

    void GDTiledScene_MapData_init(GDTiledScene_MapData* this, int32_t tileSize, bool animated, const char** layers) {
    GDTiledScene_MapData_register();
    GDTiledScene_MapData_staticInit();
        GDTiledScene_MapData_initFields(this);
            J_S(J_SET(this->tileSize, tileSize));
            J_S(J_SET(this->animated, animated));
            J_S(J_SET(this->layers, J_X(JAVA_ARRAY_NEW(int32_t*, J_X(java_array_length(layers))))));
            for (int32_t i = 0; J_X(i < J_X(java_array_length(layers))); i++) {
                J_VAR(const char**, tokens, J_X(JAVA_CALL(J_F((*JAVA_AT(layers, i))), split, ",")));
                J_S(J_SET((*JAVA_AT(J_F(this->layers), i)), J_X(JAVA_ARRAY_NEW(int32_t, J_X(java_array_length(tokens))))));
                for (int32_t k = 0; J_X(k < J_X(java_array_length(tokens))); k++) {
                    J_S(J_SET((*JAVA_AT(J_L((*JAVA_AT(J_F(this->layers), i))), k)), J_X(java_parse_int32(J_F((*JAVA_AT(tokens, k))), 10))));
                }
            }
    }

    GDTiledScene_MapData* GDTiledScene_MapData_new(int32_t tileSize, bool animated, const char** layers) {
        GDTiledScene_MapData* this = JAVA_NEW(GDTiledScene_MapData);
        GDTiledScene_MapData_init(this, tileSize, animated, layers);
        return this;
    }

