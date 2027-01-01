// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDLightMap.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDCameraProjection.h")
#include "org/allbinary/game/layer/GDCameraProjection.h"
#endif
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


typedef struct GDLightMap_Light GDLightMap_Light;
struct GDLightMap_Light {
    GDGameLayer* layer;
    bool textured;
    int32_t radius;
    int32_t* tint;
    int16_t* ray;
    double* reach;
    double* dx;
    double* dy;
};
extern const JavaRefs GDLightMap_Light_refs;


GDLightMap_Light* GDLightMap_Light_new(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture);
    
void GDLightMap_Light_init(GDLightMap_Light* this, GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture);
    
void GDLightMap_Light_shadow(GDLightMap_Light* this, double* points);
#define GDLightMap_Light_new6 GDLightMap_Light_new
#define GDLightMap_Light_init6 GDLightMap_Light_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLightMap_Light_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLightMap_Light_register(void);

    
    
typedef struct GDLightMap_Obstacle GDLightMap_Obstacle;
struct GDLightMap_Obstacle {
    GDGameLayer* layer;
    double* vertices;
    double* world;
    double width;
    double height;
};
extern const JavaRefs GDLightMap_Obstacle_refs;


GDLightMap_Obstacle* GDLightMap_Obstacle_new(GDGameLayer* layer, double width, double height, double* vertices);
    
void GDLightMap_Obstacle_init(GDLightMap_Obstacle* this, GDGameLayer* layer, double width, double height, double* vertices);
    
void GDLightMap_Obstacle_update(GDLightMap_Obstacle* this);
#define GDLightMap_Obstacle_new4 GDLightMap_Obstacle_new
#define GDLightMap_Obstacle_init4 GDLightMap_Obstacle_init
// Runs the Java static initialization of the class once. Reads of its static fields call it first.
void GDLightMap_Obstacle_staticInit(void);
// Registers the class, its superclass, and its methods for the interface calls (java_register_method)
void GDLightMap_Obstacle_register(void);

    
    
GDLightMap* GDLightMap_NONE;
static constexpr int32_t GDLightMap_RAYS = 1024;
static constexpr double GDLightMap_ANGLE = 0.006135923151542565;
JAVA_REFS_OF(GDLightMap, nullptr, JAVA_FIELD_OFFSET(GDLightMap, lights), JAVA_FIELD_OFFSET(GDLightMap, obstacles), JAVA_FIELD_OFFSET(GDLightMap, pixels), JAVA_FIELD_OFFSET(GDLightMap, colors), JAVA_FIELD_OFFSET(GDLightMap, width), JAVA_FIELD_OFFSET(GDLightMap, height), JAVA_FIELD_OFFSET(GDLightMap, ambient), JAVA_FIELD_OFFSET(GDLightMap, ready), -1);









static void GDLightMap_staticInitBody(void) {
    J_S(J_SET(GDLightMap_NONE, J_X(GDLightMap_new())));
}

void GDLightMap_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDLightMap", GDLightMap_staticInitBody);
}

void GDLightMap_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLightMap", nullptr);
    java_register_class_name("GDLightMap", "org.allbinary.game.layer.GDLightMap");
    java_register_method("GDLightMap", "<new>", (void*) GDLightMap_new);
    java_register_method("GDLightMap", "reset", (void*) GDLightMap_reset);
    java_register_method("GDLightMap", "reset()", (void*) GDLightMap_reset);
    java_register_method("GDLightMap", "reset@1", (void*) GDLightMap_reset);
    java_register_method("GDLightMap", "initialized", (void*) GDLightMap_initialized);
    java_register_method("GDLightMap", "initialized()", (void*) GDLightMap_initialized);
    java_register_method("GDLightMap", "initialized@1", (void*) GDLightMap_initialized);
    java_register_method("GDLightMap", "begin", (void*) GDLightMap_begin);
    java_register_method("GDLightMap", "begin(int|int|int|int|int|)", (void*) GDLightMap_begin);
    java_register_method("GDLightMap", "begin@6", (void*) GDLightMap_begin);
    java_register_method("GDLightMap", "addLight", (void*) GDLightMap_addLight);
    java_register_method("GDLightMap", "addLight(BasicArrayList|int|int|int|int|String|)", (void*) GDLightMap_addLight);
    java_register_method("GDLightMap", "addLight@7", (void*) GDLightMap_addLight);
    java_register_method("GDLightMap", "addObstacle", (void*) GDLightMap_addObstacle);
    java_register_method("GDLightMap", "addObstacle(BasicArrayList|double|double|double[]|)", (void*) GDLightMap_addObstacle);
    java_register_method("GDLightMap", "addObstacle@5", (void*) GDLightMap_addObstacle);
    java_register_method("GDLightMap", "finish", (void*) GDLightMap_finish);
    java_register_method("GDLightMap", "finish()", (void*) GDLightMap_finish);
    java_register_method("GDLightMap", "finish@1", (void*) GDLightMap_finish);
    java_register_method("GDLightMap", "paint", (void*) GDLightMap_paint);
    java_register_method("GDLightMap", "paint(Graphics|)", (void*) GDLightMap_paint);
    java_register_method("GDLightMap", "paint@2", (void*) GDLightMap_paint);
    registered = true;
}

static void GDLightMap_initFields(GDLightMap* this) {
    J_S(J_SET(this->lights, J_X(ArrayList_new())));
    J_S(J_SET(this->obstacles, J_X(ArrayList_new())));
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->colors, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    
}

void GDLightMap_init(GDLightMap* this) {
    GDLightMap_register();
    GDLightMap_staticInit();
    GDLightMap_initFields(this);
}

GDLightMap* GDLightMap_new(void) {
    GDLightMap* this = JAVA_NEW(GDLightMap);
    GDLightMap_init(this);
    return this;
}


// synchronized
void GDLightMap_reset(GDLightMap* this) {
    const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = this; java_monitor_enter(c23_monitor);
        J_S(J_SET(this->ready, false));
        J_S(ArrayList_clear(J_F(this->lights)));
        J_S(ArrayList_clear(J_F(this->obstacles)));
        J_S(J_SET(this->width, 0));
}


bool GDLightMap_initialized(GDLightMap* this) {
        return J_X(J_X(J_F(this->width) > 0));
}


void GDLightMap_begin(GDLightMap* this, int32_t width, int32_t height, int32_t red, int32_t green, int32_t blue) {
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->ambient, (red << 16) | (green << 8) | blue));
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
        J_S(J_SET(this->colors, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
}


// throws Exception
void GDLightMap_addLight(GDLightMap* this, BasicArrayList* layers, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(ArrayList_isEmpty(J_F(this->lights)))) {
                J_S(J_SET(layer->lightMap, this));
            }
            J_S(ArrayList_add(J_F(this->lights), J_X(GDLightMap_Light_new(layer, radius, red, green, blue, texture))));
        }
}


void GDLightMap_addObstacle(GDLightMap* this, BasicArrayList* layers, double width, double height, double* points) {
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_S(ArrayList_add(J_F(this->obstacles), J_X(({ GDLightMap_Obstacle_staticInit(); auto jo1 = J_X(J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); }))))); GDLightMap_Obstacle_new(jo1, width, height, points); }))));
        }
}


void GDLightMap_finish(GDLightMap* this) {
        J_S(J_SET(this->ready, true));
}


// synchronized
void GDLightMap_paint(GDLightMap* this, Graphics* graphics) {
    const void* c23_monitor __attribute__((cleanup(java_monitor_leave))) = this; java_monitor_enter(c23_monitor);
        if (J_X(J_X(J_X(!J_F(this->ready)) || J_X(J_F(this->width) == 0)) || J_X(!J_X(({ void* c23_receiver = (void*) (J_X(GDCameraProjection_getInstance())); ((typeof(&GDCameraProjection_readFrame)) java_virtual_method(c23_receiver, "readFrame", "readFrame(Graphics|int[]|int|int|)", (void*) &GDCameraProjection_readFrame))(c23_receiver, graphics, J_F(this->pixels), J_F(this->width), J_F(this->height)); }))))) {
            return;
        }
        J_S(Arrays_fill(J_F(this->colors), J_F(this->ambient)));
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->obstacles)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDLightMap_Obstacle*, obstacle, java_iterator_7 == nullptr ? J_F(((GDLightMap_Obstacle**) java_iterable_7)[java_index_7]) : (GDLightMap_Obstacle*) java_iterator_next(java_iterator_7));
            J_S(({ void* c23_receiver = (void*) (obstacle); ((typeof(&GDLightMap_Obstacle_update)) java_virtual_method(c23_receiver, "update", "update()", (void*) &GDLightMap_Obstacle_update))(c23_receiver); }));
            }
        }
        {
            J_VAR(void*, java_iterable_7, (void*) (J_F(this->lights)));
            J_VAR(void*, java_iterator_7, java_is_array(java_iterable_7) ? nullptr : java_iterator_of(java_iterable_7));
            const int32_t java_length_7 = java_iterator_7 == nullptr ? java_array_length(java_iterable_7) : 0;
            for (int32_t java_index_7 = 0; java_iterator_7 == nullptr ? java_index_7 < java_length_7 : java_iterator_hasNext(java_iterator_7); java_index_7++) {
                J_VAR(GDLightMap_Light*, light, java_iterator_7 == nullptr ? J_F(((GDLightMap_Light**) java_iterable_7)[java_index_7]) : (GDLightMap_Light*) java_iterator_next(java_iterator_7));
            if (J_X(J_X(!J_X(({ void* c23_receiver = (void*) (J_F(light->layer)); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); }))) || J_X(!J_L(J_F(light->layer)->sceneLayerVisible)))) {
                continue;
            }
            int32_t radius = J_X(J_F(light->radius));
            J_S(Arrays_fill(J_F(light->reach), radius * radius));
            {
                J_VAR(void*, java_iterable_10, (void*) (J_F(this->obstacles)));
                J_VAR(void*, java_iterator_10, java_is_array(java_iterable_10) ? nullptr : java_iterator_of(java_iterable_10));
                const int32_t java_length_10 = java_iterator_10 == nullptr ? java_array_length(java_iterable_10) : 0;
                for (int32_t java_index_10 = 0; java_iterator_10 == nullptr ? java_index_10 < java_length_10 : java_iterator_hasNext(java_iterator_10); java_index_10++) {
                    J_VAR(GDLightMap_Obstacle*, obstacle, java_iterator_10 == nullptr ? J_F(((GDLightMap_Obstacle**) java_iterable_10)[java_index_10]) : (GDLightMap_Obstacle*) java_iterator_next(java_iterator_10));
                if (J_X(J_X(({ void* c23_receiver = (void*) (J_F(obstacle->layer)); ((typeof(&AllBinaryLayer_isVisible)) java_virtual_method(c23_receiver, "isVisible", "isVisible()", (void*) &AllBinaryLayer_isVisible))(c23_receiver); })) && J_L(J_F(obstacle->layer)->sceneLayerVisible))) {
                    J_S(({ void* c23_receiver = (void*) (light); ((typeof(&GDLightMap_Light_shadow)) java_virtual_method(c23_receiver, "shadow", "shadow(double[]|)", (void*) &GDLightMap_Light_shadow))(c23_receiver, J_F(obstacle->world)); }));
                }
                }
            }
            int32_t cx = J_X(J_X(({ void* c23_receiver = (void*) (J_F(light->layer)); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
            int32_t cy = J_X(J_X(({ void* c23_receiver = (void*) (J_F(light->layer)); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
            int32_t angle = J_X(((int32_t) (J_X((int16_t) JAVA_TO_INT32((J_X((J_F(light->textured) ? J_X(({ void* c23_receiver = (void*) (J_L(J_F(light->layer)->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })) : 0))))))));
            double cos = J_X(J_X(__builtin_cos(J_X(((angle) * 3.14159265358979323846 / 180.0)))));
            double sin = J_X(J_X(__builtin_sin(J_X(((angle) * 3.14159265358979323846 / 180.0)))));
            int32_t right = J_X(J_X(JAVA_MIN(cx + radius, J_F(this->width))));
            int32_t bottom = J_X(J_X(JAVA_MIN(cy + radius, J_F(this->height))));
            int32_t left = J_X(J_X(JAVA_MAX(0, cx - radius)));
            for (int32_t y = J_X(J_X(JAVA_MAX(0, cy - radius))); y < bottom; y++) {
                int32_t dy = y - cy;
                int32_t index = J_X(J_X(J_X(y * J_F(this->width)) + left));
                int32_t sample = (dy + radius) * radius * 2 + left - cx + radius;
                for (int32_t x = left; x < right; x++, index++, sample++) {
                    int32_t dx = x - cx;
                    int32_t rgb = 0;
                    if (angle == 0) {
                        J_S(rgb = J_L((*JAVA_AT(J_F(light->tint), sample))));
                    } else {
                        int32_t u = J_X(J_X(radius + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) dx) * cos + ((double) dy) * sin))))));
                        int32_t v = J_X(J_X(radius + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(((double) dy) * cos - ((double) dx) * sin))))));
                        if (u < 0 || v < 0 || u >= radius * 2 || v >= radius * 2) {
                            continue;
                        }
                        J_S(rgb = J_L((*JAVA_AT(J_F(light->tint), v * radius * 2 + u))));
                    }
                    if (J_X(rgb == 0 || J_X(dx * dx + dy * dy > J_L((*JAVA_AT(J_F(light->reach), J_L((*JAVA_AT(J_F(light->ray), sample))))))))) {
                        continue;
                    }
                    int32_t old = J_X(J_L((*JAVA_AT(J_F(this->colors), index))));
                    J_S(J_SET((*JAVA_AT(J_F(this->colors), index)), J_X(J_X((J_X(J_X(JAVA_MIN(255, (old >> 16) + (rgb >> 16))) << 16)) | (J_X(J_X(JAVA_MIN(255, ((old >> 8) & 255) + ((rgb >> 8) & 255))) << 8))) | J_X(JAVA_MIN(255, (old & 255) + (rgb & 255))))));
                }
            }
            }
        }
        for (int32_t index = 0; J_X(index < J_X(java_array_length(J_F(this->pixels)))); index++) {
            int32_t pixel = J_X(J_L((*JAVA_AT(J_F(this->pixels), index))));
            int32_t color = J_X(J_L((*JAVA_AT(J_F(this->colors), index))));
            J_S(J_SET((*JAVA_AT(J_F(this->pixels), index)), ((int32_t) 0xff000000u) | (((pixel >> 16 & 255) * (color >> 16) / 255) << 16) | (((pixel >> 8 & 255) * (color >> 8 & 255) / 255) << 8) | (pixel & 255) * (color & 255) / 255));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->width), 0, 0, J_F(this->width), J_F(this->height), false); }));
}


JAVA_REFS_OF(GDLightMap_Light, nullptr, JAVA_FIELD_OFFSET(GDLightMap_Light, layer), JAVA_FIELD_OFFSET(GDLightMap_Light, textured), JAVA_FIELD_OFFSET(GDLightMap_Light, radius), JAVA_FIELD_OFFSET(GDLightMap_Light, tint), JAVA_FIELD_OFFSET(GDLightMap_Light, ray), JAVA_FIELD_OFFSET(GDLightMap_Light, reach), JAVA_FIELD_OFFSET(GDLightMap_Light, dx), JAVA_FIELD_OFFSET(GDLightMap_Light, dy), -1);

    
    

static void GDLightMap_Light_staticInitBody(void) {
}

void GDLightMap_Light_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDLightMap$Light", GDLightMap_Light_staticInitBody);
}

void GDLightMap_Light_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLightMap_Light", nullptr);
    java_register_class_name("GDLightMap_Light", "org.allbinary.game.layer.GDLightMap$Light");
    java_register_method("GDLightMap_Light", "shadow", (void*) GDLightMap_Light_shadow);
    java_register_method("GDLightMap_Light", "shadow(double[]|)", (void*) GDLightMap_Light_shadow);
    java_register_method("GDLightMap_Light", "shadow@2", (void*) GDLightMap_Light_shadow);
    registered = true;
}

static void GDLightMap_Light_initFields(GDLightMap_Light* this) {
        
        
        
        
        
        J_S(J_SET(this->reach, J_X(JAVA_ARRAY_NEW(double, J_LS(GDLightMap_staticInit(), GDLightMap_RAYS)))));
        J_S(J_SET(this->dx, J_X(JAVA_ARRAY_NEW(double, J_LS(GDLightMap_staticInit(), GDLightMap_RAYS)))));
        J_S(J_SET(this->dy, J_X(JAVA_ARRAY_NEW(double, J_LS(GDLightMap_staticInit(), GDLightMap_RAYS)))));
}
    

    void GDLightMap_Light_init(GDLightMap_Light* this, GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture) {
    GDLightMap_Light_register();
    GDLightMap_Light_staticInit();
        GDLightMap_Light_initFields(this);
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->textured, J_X(!J_X((texture[0] == '\0')))));
            J_S(J_SET(this->radius, radius));
            int32_t side = radius * 2;
            J_S(J_SET(this->tint, J_X(JAVA_ARRAY_NEW(int32_t, side * side))));
            J_S(J_SET(this->ray, J_X(JAVA_ARRAY_NEW(int16_t, side * side))));
            int32_t width = 1;
            int32_t height = 1;
            J_VAR(int32_t*, source, J_X(((int32_t*) JAVA_ARRAY_FROM(int32_t, 1, (int32_t[]){ -1 }))));
            if (J_X(!J_X((texture[0] == '\0')))) {
                J_VAR(Image*, image, J_X(GDWorldImage_load(texture)));
                J_S(width = J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); })));
                J_S(height = J_X(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })));
                J_S(J_SETV(source, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
                J_S(({ void* c23_receiver = (void*) (image); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, source, 0, width, 0, 0, width, height); }));
            }
            for (int32_t i = 0; J_X(i < J_LS(GDLightMap_staticInit(), GDLightMap_RAYS)); i++) {
                J_S(J_SET((*JAVA_AT(J_F(this->dx), i)), J_X(cos(J_X(((double) i) * J_LS(GDLightMap_staticInit(), GDLightMap_ANGLE))))));
                J_S(J_SET((*JAVA_AT(J_F(this->dy), i)), J_X(sin(J_X(((double) i) * J_LS(GDLightMap_staticInit(), GDLightMap_ANGLE))))));
            }
            for (int32_t y = 0; y < side; y++) {
                for (int32_t x = 0; x < side; x++) {
                    int32_t index = y * side + x;
                    double distance = J_X(J_X(hypot(x - radius, y - radius)));
                    if (distance >= ((double) radius)) {
                        continue;
                    }
                    double angle = J_X(J_X(atan2(y - radius, x - radius)));
                    J_S(J_SET((*JAVA_AT(J_F(this->ray), index)), J_X(((int16_t) (J_X(J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(angle / J_LS(GDLightMap_staticInit(), GDLightMap_ANGLE)))))) & (J_X(J_LS(GDLightMap_staticInit(), GDLightMap_RAYS) - 1))))))));
                    int32_t pixel = J_X(J_L((*JAVA_AT(source, J_X(J_X((J_X(java_int32_divide(y * height, side))) * width) + J_X(java_int32_divide(x * width, side)))))));
                    double strength = J_X(J_X(J_X(J_X((1.0 - distance / ((double) radius)) * ((double) (J_X(java_int32_unsigned_shift(pixel, (int32_t) (24)))))) * ((double) (pixel & 255))) / 65025.0));
                    J_S(J_SET((*JAVA_AT(J_F(this->tint), index)), J_X(J_X((J_X(J_X(java_double_to_int32((((double) red) * strength))) << 16)) | (J_X(J_X(java_double_to_int32((((double) green) * strength))) << 8))) | J_X(java_double_to_int32((((double) blue) * strength))))));
                }
            }
    }

    GDLightMap_Light* GDLightMap_Light_new(GDGameLayer* layer, int32_t radius, int32_t red, int32_t green, int32_t blue, const char* texture) {
        GDLightMap_Light* this = JAVA_NEW(GDLightMap_Light);
        GDLightMap_Light_init(this, layer, radius, red, green, blue, texture);
        return this;
    }
    

    void GDLightMap_Light_shadow(GDLightMap_Light* this, double* points) {
            int32_t x = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); })));
            int32_t y = J_X(J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); })));
            for (int32_t i = 0; J_X(i < J_X(java_array_length(points))); i += 2) {
                int32_t j = J_X(J_X(java_int32_remainder((i + 2), J_X(java_array_length(points)))));
                double ax = J_X(J_X(J_F((*JAVA_AT(points, i))) - ((double) x)));
                double ay = J_X(J_X(J_F((*JAVA_AT(points, i + 1))) - ((double) y)));
                double ex = J_X(J_X(J_F((*JAVA_AT(points, j))) - J_F((*JAVA_AT(points, i)))));
                double ey = J_X(J_X(J_F((*JAVA_AT(points, j + 1))) - J_F((*JAVA_AT(points, i + 1)))));
                double cross = ax * ey - ay * ex;
                for (int32_t rayIndex = 0; J_X(rayIndex < J_LS(GDLightMap_staticInit(), GDLightMap_RAYS)); rayIndex++) {
                    double determinant = J_X(J_X(J_X(J_L((*JAVA_AT(J_F(this->dx), rayIndex))) * ey) - J_X(J_L((*JAVA_AT(J_F(this->dy), rayIndex))) * ex)));
                    if (J_X(J_X(JAVA_ABS(determinant)) < 0.000001)) {
                        continue;
                    }
                    double distance = cross / determinant;
                    if (J_X(distance < 0.0 || J_X(distance * distance >= J_L((*JAVA_AT(J_F(this->reach), rayIndex)))))) {
                        continue;
                    }
                    double position = J_X(J_X((J_X(J_X(ax * J_L((*JAVA_AT(J_F(this->dy), rayIndex)))) - J_X(ay * J_L((*JAVA_AT(J_F(this->dx), rayIndex)))))) / determinant));
                    if (position >= 0.0 && position <= 1.0) {
                        J_S(J_SET((*JAVA_AT(J_F(this->reach), rayIndex)), distance * distance));
                    }
                }
            }
    }


JAVA_REFS_OF(GDLightMap_Obstacle, nullptr, JAVA_FIELD_OFFSET(GDLightMap_Obstacle, layer), JAVA_FIELD_OFFSET(GDLightMap_Obstacle, vertices), JAVA_FIELD_OFFSET(GDLightMap_Obstacle, world), JAVA_FIELD_OFFSET(GDLightMap_Obstacle, width), JAVA_FIELD_OFFSET(GDLightMap_Obstacle, height), -1);

    
    

static void GDLightMap_Obstacle_staticInitBody(void) {
}

void GDLightMap_Obstacle_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDLightMap$Obstacle", GDLightMap_Obstacle_staticInitBody);
}

void GDLightMap_Obstacle_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDLightMap_Obstacle", nullptr);
    java_register_class_name("GDLightMap_Obstacle", "org.allbinary.game.layer.GDLightMap$Obstacle");
    java_register_method("GDLightMap_Obstacle", "update", (void*) GDLightMap_Obstacle_update);
    java_register_method("GDLightMap_Obstacle", "update()", (void*) GDLightMap_Obstacle_update);
    java_register_method("GDLightMap_Obstacle", "update@1", (void*) GDLightMap_Obstacle_update);
    registered = true;
}

static void GDLightMap_Obstacle_initFields(GDLightMap_Obstacle* this) {
        
        
        
        
        
}
    

    void GDLightMap_Obstacle_init(GDLightMap_Obstacle* this, GDGameLayer* layer, double width, double height, double* vertices) {
    GDLightMap_Obstacle_register();
    GDLightMap_Obstacle_staticInit();
        GDLightMap_Obstacle_initFields(this);
            J_S(J_SET(this->layer, layer));
            J_S(J_SET(this->width, width));
            J_S(J_SET(this->height, height));
            J_S(J_SET(this->vertices, vertices));
            J_S(J_SET(this->world, J_X(JAVA_ARRAY_NEW(double, J_X(java_array_length(vertices))))));
    }

    GDLightMap_Obstacle* GDLightMap_Obstacle_new(GDGameLayer* layer, double width, double height, double* vertices) {
        GDLightMap_Obstacle* this = JAVA_NEW(GDLightMap_Obstacle);
        GDLightMap_Obstacle_init(this, layer, width, height, vertices);
        return this;
    }
    

    void GDLightMap_Obstacle_update(GDLightMap_Obstacle* this) {
            double angle = J_X(J_X(((J_X(({ void* c23_receiver = (void*) (J_L(J_F(this->layer)->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); }))) * 3.14159265358979323846 / 180.0)));
            double cos = J_X(J_X(__builtin_cos(angle)));
            double sin = J_X(J_X(__builtin_sin(angle)));
            int32_t w = J_X(J_L(J_L(J_F(this->layer)->gdObject)->width));
            int32_t h = J_X(J_L(J_L(J_F(this->layer)->gdObject)->height));
            for (int32_t i = 0; J_X(i < J_X(java_array_length(J_F(this->vertices)))); i += 2) {
                double x = J_X(J_X((J_X(J_X(J_L((*JAVA_AT(J_F(this->vertices), i))) / J_F(this->width)) - 0.5)) * w));
                double y = J_X(J_X((J_X(J_X(J_L((*JAVA_AT(J_F(this->vertices), i + 1))) / J_F(this->height)) - 0.5)) * h));
                J_S(J_SET((*JAVA_AT(J_F(this->world), i)), J_X(J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getXP)) java_virtual_method(c23_receiver, "getXP", "getXP()", (void*) &AllBinaryLayer_getXP))(c23_receiver); }))) + ((double) w) * 0.5) + cos * x) - sin * y)));
                J_S(J_SET((*JAVA_AT(J_F(this->world), i + 1)), J_X(J_X(J_X(((double) J_X(({ void* c23_receiver = (void*) (J_F(this->layer)); ((typeof(&AllBinaryLayer_getYP)) java_virtual_method(c23_receiver, "getYP", "getYP()", (void*) &AllBinaryLayer_getYP))(c23_receiver); }))) + ((double) h) * 0.5) + sin * x) + cos * y)));
            }
    }

