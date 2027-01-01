// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDScrollView.h"
#include "javax/microedition/lcdui/Graphics.h"
#include "javax/microedition/lcdui/Image.h"
#if __has_include("org/allbinary/game/layer/GDWorldImage.h")
#include "org/allbinary/game/layer/GDWorldImage.h"
#endif


GDScrollView* GDScrollView_EMPTY;
JAVA_REFS_OF(GDScrollView, nullptr, JAVA_FIELD_OFFSET(GDScrollView, width), JAVA_FIELD_OFFSET(GDScrollView, height), JAVA_FIELD_OFFSET(GDScrollView, track), JAVA_FIELD_OFFSET(GDScrollView, thumb), JAVA_FIELD_OFFSET(GDScrollView, stride), JAVA_FIELD_OFFSET(GDScrollView, limit), JAVA_FIELD_OFFSET(GDScrollView, pixels), JAVA_FIELD_OFFSET(GDScrollView, view), JAVA_FIELD_OFFSET(GDScrollView, pointer), JAVA_FIELD_OFFSET(GDScrollView, start), JAVA_FIELD_OFFSET(GDScrollView, initial), JAVA_FIELD_OFFSET(GDScrollView, thumbDrag), JAVA_FIELD_OFFSET(GDScrollView, page), JAVA_FIELD_OFFSET(GDScrollView, offset), -1);






static int32_t GDScrollView_thumbY(GDScrollView* this, int32_t position);




static void GDScrollView_staticInitBody(void) {
    J_S(J_SET(GDScrollView_EMPTY, J_X(GDScrollView_new())));
}

void GDScrollView_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDScrollView", GDScrollView_staticInitBody);
}

void GDScrollView_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDScrollView", nullptr);
    java_register_class_name("GDScrollView", "org.allbinary.game.layer.GDScrollView");
    java_register_method("GDScrollView", "<new>", (void*) GDScrollView_new);
    java_register_method("GDScrollView", "position", (void*) GDScrollView_position);
    java_register_method("GDScrollView", "position()", (void*) GDScrollView_position);
    java_register_method("GDScrollView", "position@1", (void*) GDScrollView_position);
    java_register_method("GDScrollView", "range", (void*) GDScrollView_range);
    java_register_method("GDScrollView", "range()", (void*) GDScrollView_range);
    java_register_method("GDScrollView", "range@1", (void*) GDScrollView_range);
    java_register_method("GDScrollView", "thumbY", (void*) GDScrollView_thumbY);
    java_register_method("GDScrollView", "thumbY(int|)", (void*) GDScrollView_thumbY);
    java_register_method("GDScrollView", "thumbY@2", (void*) GDScrollView_thumbY);
    java_register_method("GDScrollView", "drag", (void*) GDScrollView_drag);
    java_register_method("GDScrollView", "drag(int|int|int|int|boolean|)", (void*) GDScrollView_drag);
    java_register_method("GDScrollView", "drag@6", (void*) GDScrollView_drag);
    java_register_method("GDScrollView", "end", (void*) GDScrollView_end);
    java_register_method("GDScrollView", "end()", (void*) GDScrollView_end);
    java_register_method("GDScrollView", "end@1", (void*) GDScrollView_end);
    java_register_method("GDScrollView", "paint", (void*) GDScrollView_paint);
    java_register_method("GDScrollView", "paint(Graphics|int|int|)", (void*) GDScrollView_paint);
    java_register_method("GDScrollView", "paint@4", (void*) GDScrollView_paint);
    registered = true;
}

static void GDScrollView_initFields(GDScrollView* this) {
    
    
    
    
    
    
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->view, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    J_S(J_SET(this->pointer, -1));
    
    
    
    
    
}


void GDScrollView_init(GDScrollView* this) {
    GDScrollView_register();
    GDScrollView_staticInit();
    GDScrollView_initFields(this);
}

GDScrollView* GDScrollView_new(void) {
    GDScrollView* this = JAVA_NEW(GDScrollView);
    GDScrollView_init(this);
    return this;
}


void GDScrollView_init5(GDScrollView* this, const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb) {
    GDScrollView_register();
    GDScrollView_staticInit();
    GDScrollView_initFields(this);
        J_VAR(Image*, atlas, J_X(GDWorldImage_load(asset)));
        J_S(J_SET(this->width, width));
        J_S(J_SET(this->height, height));
        J_S(J_SET(this->track, track));
        J_S(J_SET(this->thumb, thumb));
        J_S(J_SET(this->stride, J_X(({ void* c23_receiver = (void*) (atlas); ((typeof(&Image_getWidth)) java_virtual_method(c23_receiver, "getWidth", "getWidth()", (void*) &Image_getWidth))(c23_receiver); }))));
        J_S(J_SET(this->limit, J_X(({ auto jo1 = J_X(J_X(({ void* c23_receiver = (void*) (atlas); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); jo1 - height; }))));
        if (J_X(J_X(J_X(J_F(this->limit) < 0) || J_X(J_F(this->stride) < width + track)) || thumb > height)) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", asset)));
        }
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(({ auto jo2 = J_X(J_F(this->stride)); jo2 * J_X(({ void* c23_receiver = (void*) (atlas); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); })); }))))));
        J_S(J_SET(this->view, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
        J_S(({ auto jo3 = J_X(J_F(this->pixels)); auto jo4 = J_X(J_F(this->stride)); auto jo5 = J_X(J_F(this->stride)); ({ void* c23_receiver = (void*) (atlas); ((typeof(&Image_getRGB)) java_virtual_method(c23_receiver, "getRGB", "getRGB(int[]|int|int|int|int|int|int|)", (void*) &Image_getRGB))(c23_receiver, jo3, 0, jo4, 0, 0, jo5, J_X(({ void* c23_receiver = (void*) (atlas); ((typeof(&Image_getHeight)) java_virtual_method(c23_receiver, "getHeight", "getHeight()", (void*) &Image_getHeight))(c23_receiver); }))); }); }));
}

GDScrollView* GDScrollView_new5(const char* asset, int32_t width, int32_t height, int32_t track, int32_t thumb) {
    GDScrollView* this = JAVA_NEW(GDScrollView);
    GDScrollView_init5(this, asset, width, height, track, thumb);
    return this;
}


int32_t GDScrollView_position(GDScrollView* this) {
        return J_X(J_F(this->offset));
}


int32_t GDScrollView_range(GDScrollView* this) {
        return J_X(J_F(this->limit));
}


static int32_t GDScrollView_thumbY(GDScrollView* this, int32_t position) {
        return J_X(J_X((J_X(J_F(this->limit) == 0) ? 0 : J_X(JAVA_ROUND(J_X(J_X(((float) position) * ((float) (J_X(J_F(this->height) - J_F(this->thumb))))) / ((float) J_F(this->limit))))))));
}


void GDScrollView_drag(GDScrollView* this, int32_t id, int32_t x, int32_t y, int32_t currentY, bool released) {
        if (J_X(J_X(J_X(J_X(J_X(J_F(this->limit) == 0) || x < 0) || y < 0) || J_X(x >= J_F(this->width))) || J_X(y >= J_F(this->height)))) {
            return;
        }
        if (J_X(J_F(this->pointer) == -1)) {
            J_S(J_SET(this->pointer, id));
            J_S(J_SET(this->initial, J_F(this->offset)));
            J_S(J_SET(this->start, y));
            J_S(J_SET(this->thumbDrag, J_X(J_X(J_F(this->track) > 0) && J_X(x >= J_X(J_F(this->width) - J_F(this->track))))));
            int32_t top = J_X(J_X(GDScrollView_thumbY(this, J_F(this->offset))));
            J_S(J_SET(this->page, J_X(J_F(this->thumbDrag) && (J_X(y < top || J_X(y >= J_X(top + J_F(this->thumb))))))));
        }
        if (J_X(J_F(this->pointer) != id)) {
            return;
        }
        if (J_F(this->page)) {
            if (released) {
                J_S(J_SET(this->offset, J_X((J_X(currentY < J_X(GDScrollView_thumbY(this, J_F(this->initial)))) ? 0 : J_F(this->limit)))));
            }
        } else {
            int32_t delta = J_X(J_X(currentY - J_F(this->start)));
            int32_t change = J_X(J_X((J_F(this->thumbDrag) ? J_X(JAVA_ROUND(J_X(J_X(((float) delta) * ((float) J_F(this->limit))) / J_X(JAVA_MAX(1, J_X(J_F(this->height) - J_F(this->thumb))))))) : -delta)));
            J_S(J_SET(this->offset, J_X(JAVA_MAX(0, J_X(JAVA_MIN(J_F(this->limit), J_X(J_F(this->initial) + change)))))));
        }
        if (released) {
            J_S(J_SET(this->pointer, -1));
        }
}


void GDScrollView_end(GDScrollView* this) {
        J_S(J_SET(this->pointer, -1));
}


void GDScrollView_paint(GDScrollView* this, Graphics* graphics, int32_t x, int32_t y) {
        int32_t position = J_X(J_F(this->offset));
        int32_t top = J_X(J_X(GDScrollView_thumbY(this, position)));
        int32_t textWidth = J_X(J_X(J_F(this->width) - J_F(this->track)));
        for (int32_t row = 0; J_X(row < J_F(this->height)); row++) {
            int32_t dest = J_X(J_X(row * J_F(this->width)));
            J_S(java_array_copy(J_F(this->pixels), J_X((position + row) * J_F(this->stride)), J_F(this->view), dest, textWidth));
            if (J_X(J_F(this->track) == 0)) {
                continue;
            }
            J_S(java_array_copy(J_F(this->pixels), J_X(J_X(row * J_F(this->stride)) + textWidth), J_F(this->view), dest + textWidth, J_F(this->track)));
            if (J_X(row >= top && J_X(row < J_X(top + J_F(this->thumb))))) {
                int32_t start = J_X(J_X(J_X((row - top) * J_F(this->stride)) + J_F(this->width)));
                for (int32_t col = 0; J_X(col < J_F(this->track)); col++) {
                    int32_t color = J_X(J_L((*JAVA_AT(J_F(this->pixels), start + col))));
                    if (J_X((J_X(java_int32_unsigned_shift(color, (int32_t) (24)))) > 127)) {
                        J_S(J_SET((*JAVA_AT(J_F(this->view), dest + textWidth + col)), color));
                    }
                }
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->view), 0, J_F(this->width), x, y, J_F(this->width), J_F(this->height), true); }));
}

