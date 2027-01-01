// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDStrokeSurface.h"
#include "javax/microedition/lcdui/Graphics.h"


GDStrokeSurface* GDStrokeSurface_EMPTY;
JAVA_REFS_OF(GDStrokeSurface, nullptr, JAVA_FIELD_OFFSET(GDStrokeSurface, stride), JAVA_FIELD_OFFSET(GDStrokeSurface, rows), JAVA_FIELD_OFFSET(GDStrokeSurface, pixels), JAVA_FIELD_OFFSET(GDStrokeSurface, left), JAVA_FIELD_OFFSET(GDStrokeSurface, top), JAVA_FIELD_OFFSET(GDStrokeSurface, right), JAVA_FIELD_OFFSET(GDStrokeSurface, bottom), JAVA_FIELD_OFFSET(GDStrokeSurface, color), -1);













static void GDStrokeSurface_staticInitBody(void) {
    J_S(J_SET(GDStrokeSurface_EMPTY, J_X(GDStrokeSurface_new(0, 0))));
}

void GDStrokeSurface_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDStrokeSurface", GDStrokeSurface_staticInitBody);
}

void GDStrokeSurface_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDStrokeSurface", nullptr);
    java_register_class_name("GDStrokeSurface", "org.allbinary.game.layer.GDStrokeSurface");
    java_register_method("GDStrokeSurface", "width", (void*) GDStrokeSurface_width);
    java_register_method("GDStrokeSurface", "width()", (void*) GDStrokeSurface_width);
    java_register_method("GDStrokeSurface", "width@1", (void*) GDStrokeSurface_width);
    java_register_method("GDStrokeSurface", "height", (void*) GDStrokeSurface_height);
    java_register_method("GDStrokeSurface", "height()", (void*) GDStrokeSurface_height);
    java_register_method("GDStrokeSurface", "height@1", (void*) GDStrokeSurface_height);
    java_register_method("GDStrokeSurface", "left", (void*) GDStrokeSurface_left);
    java_register_method("GDStrokeSurface", "left()", (void*) GDStrokeSurface_left);
    java_register_method("GDStrokeSurface", "left@1", (void*) GDStrokeSurface_left);
    java_register_method("GDStrokeSurface", "top", (void*) GDStrokeSurface_top);
    java_register_method("GDStrokeSurface", "top()", (void*) GDStrokeSurface_top);
    java_register_method("GDStrokeSurface", "top@1", (void*) GDStrokeSurface_top);
    java_register_method("GDStrokeSurface", "setColor", (void*) GDStrokeSurface_setColor);
    java_register_method("GDStrokeSurface", "setColor(int|)", (void*) GDStrokeSurface_setColor);
    java_register_method("GDStrokeSurface", "setColor@2", (void*) GDStrokeSurface_setColor);
    java_register_method("GDStrokeSurface", "clear", (void*) GDStrokeSurface_clear);
    java_register_method("GDStrokeSurface", "clear()", (void*) GDStrokeSurface_clear);
    java_register_method("GDStrokeSurface", "clear@1", (void*) GDStrokeSurface_clear);
    java_register_method("GDStrokeSurface", "stroke", (void*) GDStrokeSurface_stroke);
    java_register_method("GDStrokeSurface", "stroke(double|double|double|double|double|)", (void*) GDStrokeSurface_stroke);
    java_register_method("GDStrokeSurface", "stroke@6", (void*) GDStrokeSurface_stroke);
    java_register_method("GDStrokeSurface", "pixel", (void*) GDStrokeSurface_pixel);
    java_register_method("GDStrokeSurface", "pixel(int|int|)", (void*) GDStrokeSurface_pixel);
    java_register_method("GDStrokeSurface", "pixel@3", (void*) GDStrokeSurface_pixel);
    java_register_method("GDStrokeSurface", "snapshot", (void*) GDStrokeSurface_snapshot);
    java_register_method("GDStrokeSurface", "snapshot()", (void*) GDStrokeSurface_snapshot);
    java_register_method("GDStrokeSurface", "snapshot@1", (void*) GDStrokeSurface_snapshot);
    java_register_method("GDStrokeSurface", "paint", (void*) GDStrokeSurface_paint);
    java_register_method("GDStrokeSurface", "paint(Graphics|int|int|)", (void*) GDStrokeSurface_paint);
    java_register_method("GDStrokeSurface", "paint@4", (void*) GDStrokeSurface_paint);
    registered = true;
}

static void GDStrokeSurface_initFields(GDStrokeSurface* this) {
    
    
    
    
    
    
    
    J_S(J_SET(this->color, ((int32_t) 0xff000000u)));
}


void GDStrokeSurface_init(GDStrokeSurface* this, int32_t width, int32_t height) {
    GDStrokeSurface_register();
    GDStrokeSurface_staticInit();
    GDStrokeSurface_initFields(this);
        J_S(J_SET(this->stride, width));
        J_S(J_SET(this->rows, height));
        J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, width * height))));
        J_S(J_SET(this->left, width));
        J_S(J_SET(this->top, height));
}

GDStrokeSurface* GDStrokeSurface_new(int32_t width, int32_t height) {
    GDStrokeSurface* this = JAVA_NEW(GDStrokeSurface);
    GDStrokeSurface_init(this, width, height);
    return this;
}


int32_t GDStrokeSurface_width(GDStrokeSurface* this) {
        return J_X(J_X(JAVA_MAX(0, J_X(J_F(this->right) - J_F(this->left)))));
}


int32_t GDStrokeSurface_height(GDStrokeSurface* this) {
        return J_X(J_X(JAVA_MAX(0, J_X(J_F(this->bottom) - J_F(this->top)))));
}


int32_t GDStrokeSurface_left(GDStrokeSurface* this) {
        return J_X(J_F(this->left));
}


int32_t GDStrokeSurface_top(GDStrokeSurface* this) {
        return J_X(J_F(this->top));
}


void GDStrokeSurface_setColor(GDStrokeSurface* this, int32_t rgb) {
        if (J_X(this != J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY))) {
            J_S(J_SET(this->color, ((int32_t) 0xff000000u) | rgb));
        }
}


void GDStrokeSurface_clear(GDStrokeSurface* this) {
        if (J_X(J_X(((typeof(&GDStrokeSurface_width)) java_virtual_method(this, "width", "width()", (void*) &GDStrokeSurface_width))(this)) == 0)) {
            return;
        }
        for (int32_t y = J_X(J_F(this->top)); J_X(y < J_F(this->bottom)); y++) {
            J_S(Arrays_fill(J_F(this->pixels), J_X(J_X(y * J_F(this->stride)) + J_F(this->left)), J_X(J_X(y * J_F(this->stride)) + J_F(this->right)), 0));
        }
        J_S(J_SET(this->left, J_F(this->stride)));
        J_S(J_SET(this->right, 0));
        J_S(J_SET(this->top, J_F(this->rows)));
        J_S(J_SET(this->bottom, 0));
}


void GDStrokeSurface_stroke(GDStrokeSurface* this, double x1, double y1, double x2, double y2, double diameter) {
        if (J_X(diameter <= 0.0 || J_X(this == J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY)))) {
            return;
        }
        double radius = J_X(J_X(JAVA_MAX(0.5, diameter / 2.0)));
        int32_t minX = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(floor(J_X(J_X(JAVA_MIN(x1, x2)) - radius))))))));
        int32_t minY = J_X(J_X(JAVA_MAX(0, J_X(java_double_to_int32(J_X(floor(J_X(J_X(JAVA_MIN(y1, y2)) - radius))))))));
        int32_t maxX = J_X(J_X(JAVA_MIN(J_X(J_F(this->stride) - 1), J_X(java_double_to_int32(J_X(ceil(J_X(J_X(JAVA_MAX(x1, x2)) + radius))))))));
        int32_t maxY = J_X(J_X(JAVA_MIN(J_X(J_F(this->rows) - 1), J_X(java_double_to_int32(J_X(ceil(J_X(J_X(JAVA_MAX(y1, y2)) + radius))))))));
        double dx = x2 - x1;
        double dy = y2 - y1;
        double squared = dx * dx + dy * dy;
        for (int32_t y = minY; y <= maxY; y++) {
            for (int32_t x = minX; x <= maxX; x++) {
                double t = J_X(J_X((squared == 0.0 ? 0 : J_X(JAVA_MAX(0, J_X(JAVA_MIN(1, ((((double) x) - x1) * dx + (((double) y) - y1) * dy) / squared)))))));
                double rx = ((double) x) - x1 - t * dx;
                double ry = ((double) y) - y1 - t * dy;
                if (rx * rx + ry * ry <= radius * radius) {
                    J_S(J_SET((*JAVA_AT(J_F(this->pixels), J_X(J_X(y * J_F(this->stride)) + x))), J_F(this->color)));
                    J_S(J_SET(this->left, J_X(JAVA_MIN(J_F(this->left), x))));
                    J_S(J_SET(this->top, J_X(JAVA_MIN(J_F(this->top), y))));
                    J_S(J_SET(this->right, J_X(JAVA_MAX(J_F(this->right), x + 1))));
                    J_S(J_SET(this->bottom, J_X(JAVA_MAX(J_F(this->bottom), y + 1))));
                }
            }
        }
}


int32_t GDStrokeSurface_pixel(GDStrokeSurface* this, int32_t x, int32_t y) {
        if (J_X(J_X(J_X(J_X(x < J_F(this->left)) || J_X(x >= J_F(this->right))) || J_X(y < J_F(this->top))) || J_X(y >= J_F(this->bottom)))) {
            return 0;
        }
        return J_X(J_L((*JAVA_AT(J_F(this->pixels), J_X(J_X(y * J_F(this->stride)) + x)))));
}


GDStrokeSurface* GDStrokeSurface_snapshot(GDStrokeSurface* this) {
        if (J_X(J_X(((typeof(&GDStrokeSurface_width)) java_virtual_method(this, "width", "width()", (void*) &GDStrokeSurface_width))(this)) == 0)) {
            return J_X(J_LS(GDStrokeSurface_staticInit(), GDStrokeSurface_EMPTY));
        }
        J_VAR(GDStrokeSurface*, image, J_X(GDStrokeSurface_new(J_X(((typeof(&GDStrokeSurface_width)) java_virtual_method(this, "width", "width()", (void*) &GDStrokeSurface_width))(this)), J_X(((typeof(&GDStrokeSurface_height)) java_virtual_method(this, "height", "height()", (void*) &GDStrokeSurface_height))(this)))));
        J_S(J_SET(image->left, 0));
        J_S(J_SET(image->top, 0));
        J_S(J_SET(image->right, J_F(image->stride)));
        J_S(J_SET(image->bottom, J_F(image->rows)));
        for (int32_t row = 0; J_X(row < J_F(image->rows)); row++) {
            J_S(java_array_copy(J_F(this->pixels), J_X(J_X((J_X(row + J_F(this->top))) * J_F(this->stride)) + J_F(this->left)), J_F(image->pixels), J_X(row * J_F(image->stride)), J_F(image->stride)));
        }
        return J_X(image);
}


void GDStrokeSurface_paint(GDStrokeSurface* this, Graphics* graphics, int32_t x, int32_t y) {
        if (J_X(J_X(J_X(((typeof(&GDStrokeSurface_width)) java_virtual_method(this, "width", "width()", (void*) &GDStrokeSurface_width))(this)) > 0) && J_X(J_X(((typeof(&GDStrokeSurface_height)) java_virtual_method(this, "height", "height()", (void*) &GDStrokeSurface_height))(this)) > 0))) {
            J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), J_X(J_X(J_F(this->top) * J_F(this->stride)) + J_F(this->left)), J_F(this->stride), J_X(x + J_F(this->left)), J_X(y + J_F(this->top)), J_X(((typeof(&GDStrokeSurface_width)) java_virtual_method(this, "width", "width()", (void*) &GDStrokeSurface_width))(this)), J_X(((typeof(&GDStrokeSurface_height)) java_virtual_method(this, "height", "height()", (void*) &GDStrokeSurface_height))(this)), true); }));
        }
}

