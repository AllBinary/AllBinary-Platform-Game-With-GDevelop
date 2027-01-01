// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDMinimap.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "org/allbinary/util/BasicArrayList.h"
#if __has_include("org/allbinary/game/layer/GDGameLayer.h")
#include "org/allbinary/game/layer/GDGameLayer.h"
#endif
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif


GDMinimap* GDMinimap_NONE;
JAVA_REFS_OF(GDMinimap, nullptr, JAVA_FIELD_OFFSET(GDMinimap, dots), JAVA_FIELD_OFFSET(GDMinimap, pixels), JAVA_FIELD_OFFSET(GDMinimap, used), JAVA_FIELD_OFFSET(GDMinimap, count), JAVA_FIELD_OFFSET(GDMinimap, width), JAVA_FIELD_OFFSET(GDMinimap, height), JAVA_FIELD_OFFSET(GDMinimap, shiftX), JAVA_FIELD_OFFSET(GDMinimap, shiftY), JAVA_FIELD_OFFSET(GDMinimap, follow), JAVA_FIELD_OFFSET(GDMinimap, round), JAVA_FIELD_OFFSET(GDMinimap, rotate), JAVA_FIELD_OFFSET(GDMinimap, sweep), JAVA_FIELD_OFFSET(GDMinimap, speed), JAVA_FIELD_OFFSET(GDMinimap, focusX), JAVA_FIELD_OFFSET(GDMinimap, focusY), JAVA_FIELD_OFFSET(GDMinimap, angle), JAVA_FIELD_OFFSET(GDMinimap, radiusX), JAVA_FIELD_OFFSET(GDMinimap, radiusY), JAVA_FIELD_OFFSET(GDMinimap, scaleX), JAVA_FIELD_OFFSET(GDMinimap, scaleY), -1);






static void GDMinimap_line(GDMinimap* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t rgb);


static void GDMinimap_staticInitBody(void) {
    J_S(J_SET(GDMinimap_NONE, J_X(GDMinimap_new())));
}

void GDMinimap_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDMinimap", GDMinimap_staticInitBody);
}

void GDMinimap_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDMinimap", nullptr);
    java_register_class_name("GDMinimap", "org.allbinary.game.layer.GDMinimap");
    java_register_method("GDMinimap", "<new>", (void*) GDMinimap_new);
    java_register_method("GDMinimap", "begin", (void*) GDMinimap_begin);
    java_register_method("GDMinimap", "begin(GDGameLayer|boolean|boolean|boolean|double|double|double|double|double|double|double|int|int|long|)", (void*) GDMinimap_begin);
    java_register_method("GDMinimap", "begin@15", (void*) GDMinimap_begin);
    java_register_method("GDMinimap", "focus", (void*) GDMinimap_focus);
    java_register_method("GDMinimap", "focus(BasicArrayList|)", (void*) GDMinimap_focus);
    java_register_method("GDMinimap", "focus@2", (void*) GDMinimap_focus);
    java_register_method("GDMinimap", "mark", (void*) GDMinimap_mark);
    java_register_method("GDMinimap", "mark(BasicArrayList|String|String|double|boolean|boolean|)", (void*) GDMinimap_mark);
    java_register_method("GDMinimap", "mark@7", (void*) GDMinimap_mark);
    java_register_method("GDMinimap", "finish", (void*) GDMinimap_finish);
    java_register_method("GDMinimap", "finish()", (void*) GDMinimap_finish);
    java_register_method("GDMinimap", "finish@1", (void*) GDMinimap_finish);
    java_register_method("GDMinimap", "line", (void*) GDMinimap_line);
    java_register_method("GDMinimap", "line(int|int|int|int|int|)", (void*) GDMinimap_line);
    java_register_method("GDMinimap", "line@6", (void*) GDMinimap_line);
    java_register_method("GDMinimap", "paint", (void*) GDMinimap_paint);
    java_register_method("GDMinimap", "paint(Graphics|int|int|)", (void*) GDMinimap_paint);
    java_register_method("GDMinimap", "paint@4", (void*) GDMinimap_paint);
    registered = true;
}

static void GDMinimap_initFields(GDMinimap* this) {
    J_S(J_SET(this->dots, J_X(ArrayList_new())));
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}

void GDMinimap_init(GDMinimap* this) {
    GDMinimap_register();
    GDMinimap_staticInit();
    GDMinimap_initFields(this);
}

GDMinimap* GDMinimap_new(void) {
    GDMinimap* this = JAVA_NEW(GDMinimap);
    GDMinimap_init(this);
    return this;
}


void GDMinimap_begin(GDMinimap* this, GDGameLayer* map, bool follow, bool round, bool rotate, double padding, double range, double speed, double left, double top, double areaWidth, double areaHeight, int32_t shiftX, int32_t shiftY, int64_t elapsed) {
        J_S(J_SET(this->used, 0));
        J_S(J_SET(this->width, J_L(J_F(map->gdObject)->width)));
        J_S(J_SET(this->height, J_L(J_F(map->gdObject)->height)));
        J_S(J_SET(this->shiftX, shiftX));
        J_S(J_SET(this->shiftY, shiftY));
        J_S(J_SET(this->follow, follow));
        J_S(J_SET(this->round, round));
        J_S(J_SET(this->rotate, rotate));
        J_S(J_SET(this->speed, speed));
        J_S(J_SET(this->sweep, J_X(__builtin_fmod((J_X(J_F(this->sweep) + ((double) elapsed) * speed * 0.001)), 360.0))));
        J_S(J_SET(this->focusX, left + areaWidth / 2.0));
        J_S(J_SET(this->focusY, top + areaHeight / 2.0));
        J_S(J_SET(this->angle, 0.0));
        J_S(J_SET(this->radiusX, J_X(JAVA_MAX(1, J_X(J_X(((double) J_F(this->width)) / 2.0) - padding)))));
        J_S(J_SET(this->radiusY, J_X(JAVA_MAX(1, J_X(J_X(((double) J_F(this->height)) / 2.0) - padding)))));
        J_S(J_SET(this->scaleX, J_X(J_F(this->radiusX) / J_X(JAVA_MAX(1, (follow ? range : areaWidth / 2.0))))));
        J_S(J_SET(this->scaleY, J_X(J_F(this->radiusY) / J_X(JAVA_MAX(1, (follow ? range : areaHeight / 2.0))))));
}


void GDMinimap_focus(GDMinimap* this, BasicArrayList* candidates) {
        if (J_X(J_X(!J_F(this->follow)) || J_X(J_X(({ void* c23_receiver = (void*) (candidates); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); })) == 0))) {
            return;
        }
        J_VAR(GDGameLayer*, target, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (candidates); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, 0); })))));
        J_S(J_SET(this->focusX, ((double) (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) + J_F(this->shiftX)) - J_F(target->viewOriginX))))));
        J_S(J_SET(this->focusY, ((double) (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) + J_F(this->shiftY)) - J_F(target->viewOriginY))))));
        if (J_F(this->rotate)) {
            J_S(J_SET(this->angle, ((double) (J_X(-J_X(({ void* c23_receiver = (void*) (J_F(target->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })))))));
        }
}


// throws Exception
void GDMinimap_mark(GDMinimap* this, BasicArrayList* layers, const char* color, const char* shape, double size, bool edge, bool rotateMarker) {
        int32_t rgb = J_X(J_X(GDRichText_rgb(color)));
        double cos = J_X(J_X(__builtin_cos(J_X(((J_F(this->angle)) * 3.14159265358979323846 / 180.0)))));
        double sin = J_X(J_X(__builtin_sin(J_X(((J_F(this->angle)) * 3.14159265358979323846 / 180.0)))));
        for (int32_t i = 0; J_X(i < J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_size)) java_virtual_method(c23_receiver, "size", "size()", (void*) &BasicArrayList_size))(c23_receiver); }))); i++) {
            J_VAR(GDGameLayer*, layer, J_X(((GDGameLayer*) J_X(({ void* c23_receiver = (void*) (layers); ((typeof(&BasicArrayList_get)) java_virtual_method(c23_receiver, "get", "get(int|)", (void*) &BasicArrayList_get))(c23_receiver, i); })))));
            if (J_X(({ void* c23_receiver = (void*) (layer); ((typeof(&GDGameLayer_isDestroyed)) java_virtual_method(c23_receiver, "isDestroyed", "isDestroyed()", (void*) &GDGameLayer_isDestroyed))(c23_receiver); }))) {
                continue;
            }
            double dx = J_X(J_X(((double) (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterX)) java_virtual_method(c23_receiver, "CenterX", "CenterX()", (void*) &GDObject_CenterX))(c23_receiver); })) + J_F(this->shiftX)) - J_F(layer->viewOriginX)))) - J_F(this->focusX)));
            double dy = J_X(J_X(((double) (J_X(J_X(J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_CenterY)) java_virtual_method(c23_receiver, "CenterY", "CenterY()", (void*) &GDObject_CenterY))(c23_receiver); })) + J_F(this->shiftY)) - J_F(layer->viewOriginY)))) - J_F(this->focusY)));
            double x = J_X(J_X((dx * cos - dy * sin) * J_F(this->scaleX)));
            double y = J_X(J_X((dy * cos + dx * sin) * J_F(this->scaleY)));
            double distance = J_X(J_X((J_F(this->round) ? J_X(hypot(J_X(x / J_F(this->radiusX)), J_X(y / J_F(this->radiusY)))) : J_X(JAVA_MAX(J_X(JAVA_ABS(J_X(x / J_F(this->radiusX)))), J_X(JAVA_ABS(J_X(y / J_F(this->radiusY)))))))));
            if (distance > 1.0) {
                if (!edge) {
                    continue;
                }
                x /= distance;
                y /= distance;
            }
            if (J_X(({ auto jo1 = J_X(J_F(this->used)); (bool) (jo1 == J_X(ArrayList_size(J_F(this->dots)))); }))) {
                J_S(ArrayList_add(J_F(this->dots), J_X(JAVA_ARRAY_NEW(int32_t, 6))));
            }
            J_VAR(int32_t*, dot, J_X(ArrayList_get(J_F(this->dots), this->used++)));
            J_S(J_SET((*JAVA_AT(dot, 0)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(x))))));
            J_S(J_SET((*JAVA_AT(dot, 1)), J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(y))))));
            J_S(J_SET((*JAVA_AT(dot, 2)), rgb));
            J_S(J_SET((*JAVA_AT(dot, 3)), J_X(JAVA_MAX(1, J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(size / 2.0))))))));
            J_S(J_SET((*JAVA_AT(dot, 4)), J_X((J_X(java_string_equals("Square", shape)) ? 4 : J_X((J_X(java_string_equals("Triangle", shape)) ? 3 : J_X((J_X(java_string_equals("Star", shape)) ? 10 : J_X((J_X(java_string_equals("Diamond", shape)) ? 8 : 0))))))))));
            J_S(J_SET((*JAVA_AT(dot, 5)), J_X(J_X(java_double_to_int32(J_F(this->angle))) + ((int32_t) (J_X((int16_t) JAVA_TO_INT32((J_X((rotateMarker ? J_X(({ void* c23_receiver = (void*) (J_F(layer->gdObject)); ((typeof(&GDObject_Angle1)) java_virtual_method(c23_receiver, "Angle@1", "Angle()", (void*) &GDObject_Angle1))(c23_receiver); })) : 0))))))))));
        }
}


void GDMinimap_finish(GDMinimap* this) {
        J_S(J_SET(this->count, J_F(this->used)));
}


static void GDMinimap_line(GDMinimap* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t rgb) {
        int32_t length = J_X(J_X(JAVA_MAX(1, J_X(JAVA_MAX(J_X(JAVA_ABS(x2 - x1)), J_X(JAVA_ABS(y2 - y1)))))));
        for (int32_t i = 0; i <= length; i++) {
            int32_t x = J_X(J_X(x1 + J_X(JAVA_ROUND(((float) (x2 - x1)) * ((float) i) / ((float) length)))));
            int32_t y = J_X(J_X(y1 + J_X(JAVA_ROUND(((float) (y2 - y1)) * ((float) i) / ((float) length)))));
            if (J_X(J_X(J_X(x >= 0 && J_X(x < J_F(this->width))) && y >= 0) && J_X(y < J_F(this->height)))) {
                J_S(J_SET((*JAVA_AT(J_F(this->pixels), J_X(J_X(y * J_F(this->width)) + x))), ((int32_t) 0xff000000u) | rgb));
            }
        }
}


void GDMinimap_paint(GDMinimap* this, Graphics* graphics, int32_t left, int32_t top) {
        if (J_X(J_X(J_F(this->width) <= 0) || J_X(J_F(this->height) <= 0))) {
            return;
        }
        if (J_X(J_X(java_array_length(J_F(this->pixels))) != J_X(J_F(this->width) * J_F(this->height)))) {
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(J_F(this->width) * J_F(this->height))))));
        } else {
            J_S(Arrays_fill(J_F(this->pixels), 0));
        }
        int32_t cx = J_X(J_X(J_F(this->width) / 2));
        int32_t cy = J_X(J_X(J_F(this->height) / 2));
        if (J_X(J_F(this->speed) != 0.0)) {
            J_S(GDMinimap_line(this, cx, cy, J_X(cx + J_X(java_double_to_int32((J_X(J_F(this->radiusX) * J_X(cos(J_X(((J_F(this->sweep)) * 3.14159265358979323846 / 180.0))))))))), J_X(cy + J_X(java_double_to_int32((J_X(J_F(this->radiusY) * J_X(sin(J_X(((J_F(this->sweep)) * 3.14159265358979323846 / 180.0))))))))), 0x55bb99));
        }
        for (int32_t i = 0; J_X(i < J_F(this->count)); i++) {
            J_VAR(int32_t*, dot, J_X(ArrayList_get(J_F(this->dots), i)));
            int32_t x = J_X(J_X(cx + J_F((*JAVA_AT(dot, 0)))));
            int32_t y = J_X(J_X(cy + J_F((*JAVA_AT(dot, 1)))));
            int32_t r = J_X(J_F((*JAVA_AT(dot, 3))));
            if (J_X(J_X(J_F((*JAVA_AT(dot, 4))) == 0) || J_X(J_F((*JAVA_AT(dot, 4))) == 4))) {
                for (int32_t row = -r; row <= r; row++) {
                    int32_t extent = J_X(J_X((J_X(J_F((*JAVA_AT(dot, 4))) == 4) ? r : J_X(java_double_to_int32(J_X(sqrt(r * r - row * row)))))));
                    J_S(GDMinimap_line(this, x - extent, y + row, x + extent, y + row, J_F((*JAVA_AT(dot, 2)))));
                }
            } else {
                int32_t sides = J_X(J_X((J_X(J_F((*JAVA_AT(dot, 4))) == 8) ? 4 : J_F((*JAVA_AT(dot, 4))))));
                int32_t previousX = x;
                int32_t previousY = y;
                for (int32_t point = 0; point <= sides; point++) {
                    double angle = J_X(J_X(((J_X(((double) J_F((*JAVA_AT(dot, 5)))) + ((double) point) * 360.0 / ((double) sides))) * 3.14159265358979323846 / 180.0)));
                    int32_t radius = (sides == 10 && point % 2 == 1 ? r / 2 : r);
                    int32_t nextX = J_X(J_X(x + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) radius) * J_X(cos(angle)))))))));
                    int32_t nextY = J_X(J_X(y + J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(((double) radius) * J_X(sin(angle)))))))));
                    if (point > 0) {
                        J_S(GDMinimap_line(this, previousX, previousY, nextX, nextY, J_F((*JAVA_AT(dot, 2)))));
                    }
                    previousX = nextX;
                    previousY = nextY;
                }
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->width), left, top, J_F(this->width), J_F(this->height), true); }));
}

