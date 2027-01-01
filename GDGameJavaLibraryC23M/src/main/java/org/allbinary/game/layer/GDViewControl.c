// Generated Code Do Not Modify
#include "org/allbinary/game/layer/GDViewControl.h"
#include "javax/microedition/lcdui/Graphics.h"
#if __has_include("org/allbinary/game/layer/GDRichText.h")
#include "org/allbinary/game/layer/GDRichText.h"
#endif


GDViewControl* GDViewControl_EMPTY;
JAVA_REFS_OF(GDViewControl, nullptr, JAVA_FIELD_OFFSET(GDViewControl, width), JAVA_FIELD_OFFSET(GDViewControl, size), JAVA_FIELD_OFFSET(GDViewControl, color), JAVA_FIELD_OFFSET(GDViewControl, trackHeight), JAVA_FIELD_OFFSET(GDViewControl, low), JAVA_FIELD_OFFSET(GDViewControl, high), JAVA_FIELD_OFFSET(GDViewControl, spacing), JAVA_FIELD_OFFSET(GDViewControl, value), JAVA_FIELD_OFFSET(GDViewControl, checkbox), JAVA_FIELD_OFFSET(GDViewControl, checked), JAVA_FIELD_OFFSET(GDViewControl, readOnly), JAVA_FIELD_OFFSET(GDViewControl, topAligned), JAVA_FIELD_OFFSET(GDViewControl, border), JAVA_FIELD_OFFSET(GDViewControl, left), JAVA_FIELD_OFFSET(GDViewControl, top), JAVA_FIELD_OFFSET(GDViewControl, right), JAVA_FIELD_OFFSET(GDViewControl, bottom), JAVA_FIELD_OFFSET(GDViewControl, outline), JAVA_FIELD_OFFSET(GDViewControl, thickness), JAVA_FIELD_OFFSET(GDViewControl, drawBorder), JAVA_FIELD_OFFSET(GDViewControl, pixels), JAVA_FIELD_OFFSET(GDViewControl, lineColor), JAVA_FIELD_OFFSET(GDViewControl, filledWidth), -1);


















static void GDViewControl_paintMeter(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y);

static void GDViewControl_edge(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height);


static void GDViewControl_staticInitBody(void) {
    J_S(J_SET(GDViewControl_EMPTY, J_X(GDViewControl_new())));
}

void GDViewControl_staticInit(void) {
    static JavaClassState java_class_state;
    JAVA_CLASS_INITIALIZE(java_class_state, "org.allbinary.game.layer.GDViewControl", GDViewControl_staticInitBody);
}

void GDViewControl_register(void) {
    static volatile bool registered = false;
    if (registered) {
        return;
    }
    java_register_class("GDViewControl", nullptr);
    java_register_class_name("GDViewControl", "org.allbinary.game.layer.GDViewControl");
    java_register_method("GDViewControl", "<new>", (void*) GDViewControl_new);
    java_register_method("GDViewControl", "meter", (void*) GDViewControl_meter);
    java_register_method("GDViewControl", "meter(int|int|double|double|)", (void*) GDViewControl_meter);
    java_register_method("GDViewControl", "meter@5", (void*) GDViewControl_meter);
    java_register_method("GDViewControl", "maximum", (void*) GDViewControl_maximum);
    java_register_method("GDViewControl", "maximum()", (void*) GDViewControl_maximum);
    java_register_method("GDViewControl", "maximum@1", (void*) GDViewControl_maximum);
    java_register_method("GDViewControl", "isMeter", (void*) GDViewControl_isMeter);
    java_register_method("GDViewControl", "isMeter()", (void*) GDViewControl_isMeter);
    java_register_method("GDViewControl", "isMeter@1", (void*) GDViewControl_isMeter);
    java_register_method("GDViewControl", "parseColor", (void*) GDViewControl_parseColor);
    java_register_method("GDViewControl", "parseColor(String|)", (void*) GDViewControl_parseColor);
    java_register_method("GDViewControl", "parseColor@2", (void*) GDViewControl_parseColor);
    java_register_method("GDViewControl", "slider", (void*) GDViewControl_slider);
    java_register_method("GDViewControl", "slider(int|int|int|int|double|double|double|double|)", (void*) GDViewControl_slider);
    java_register_method("GDViewControl", "slider@9", (void*) GDViewControl_slider);
    java_register_method("GDViewControl", "checkbox", (void*) GDViewControl_checkbox);
    java_register_method("GDViewControl", "checkbox(int|int|boolean|)", (void*) GDViewControl_checkbox);
    java_register_method("GDViewControl", "checkbox@4", (void*) GDViewControl_checkbox);
    java_register_method("GDViewControl", "setChecked", (void*) GDViewControl_setChecked);
    java_register_method("GDViewControl", "setChecked(boolean|)", (void*) GDViewControl_setChecked);
    java_register_method("GDViewControl", "setChecked@2", (void*) GDViewControl_setChecked);
    java_register_method("GDViewControl", "setReadOnly", (void*) GDViewControl_setReadOnly);
    java_register_method("GDViewControl", "setReadOnly(boolean|)", (void*) GDViewControl_setReadOnly);
    java_register_method("GDViewControl", "setReadOnly@2", (void*) GDViewControl_setReadOnly);
    java_register_method("GDViewControl", "checked", (void*) GDViewControl_checked);
    java_register_method("GDViewControl", "checked()", (void*) GDViewControl_checked);
    java_register_method("GDViewControl", "checked@1", (void*) GDViewControl_checked);
    java_register_method("GDViewControl", "setValue", (void*) GDViewControl_setValue);
    java_register_method("GDViewControl", "setValue(double|)", (void*) GDViewControl_setValue);
    java_register_method("GDViewControl", "setValue@2", (void*) GDViewControl_setValue);
    java_register_method("GDViewControl", "setMaximum", (void*) GDViewControl_setMaximum);
    java_register_method("GDViewControl", "setMaximum(double|)", (void*) GDViewControl_setMaximum);
    java_register_method("GDViewControl", "setMaximum@2", (void*) GDViewControl_setMaximum);
    java_register_method("GDViewControl", "value", (void*) GDViewControl_value);
    java_register_method("GDViewControl", "value()", (void*) GDViewControl_value);
    java_register_method("GDViewControl", "value@1", (void*) GDViewControl_value);
    java_register_method("GDViewControl", "contains", (void*) GDViewControl_contains);
    java_register_method("GDViewControl", "contains(int|int|)", (void*) GDViewControl_contains);
    java_register_method("GDViewControl", "contains@3", (void*) GDViewControl_contains);
    java_register_method("GDViewControl", "input", (void*) GDViewControl_input);
    java_register_method("GDViewControl", "input(int|boolean|)", (void*) GDViewControl_input);
    java_register_method("GDViewControl", "input@3", (void*) GDViewControl_input);
    java_register_method("GDViewControl", "rectangle", (void*) GDViewControl_rectangle);
    java_register_method("GDViewControl", "rectangle(int|int|int|int|int|)", (void*) GDViewControl_rectangle);
    java_register_method("GDViewControl", "rectangle@6", (void*) GDViewControl_rectangle);
    java_register_method("GDViewControl", "beginFrame", (void*) GDViewControl_beginFrame);
    java_register_method("GDViewControl", "beginFrame()", (void*) GDViewControl_beginFrame);
    java_register_method("GDViewControl", "beginFrame@1", (void*) GDViewControl_beginFrame);
    java_register_method("GDViewControl", "paintMeter", (void*) GDViewControl_paintMeter);
    java_register_method("GDViewControl", "paintMeter(Graphics|int|int|)", (void*) GDViewControl_paintMeter);
    java_register_method("GDViewControl", "paintMeter@4", (void*) GDViewControl_paintMeter);
    java_register_method("GDViewControl", "edge", (void*) GDViewControl_edge);
    java_register_method("GDViewControl", "edge(Graphics|int|int|int|int|)", (void*) GDViewControl_edge);
    java_register_method("GDViewControl", "edge@6", (void*) GDViewControl_edge);
    java_register_method("GDViewControl", "paint", (void*) GDViewControl_paint);
    java_register_method("GDViewControl", "paint(Graphics|int|int|)", (void*) GDViewControl_paint);
    java_register_method("GDViewControl", "paint@4", (void*) GDViewControl_paint);
    registered = true;
}

static void GDViewControl_initFields(GDViewControl* this) {
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    J_S(J_SET(this->thickness, 1));
    
    J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, 0))));
    
    J_S(J_SET(this->filledWidth, -1));
}

void GDViewControl_init(GDViewControl* this) {
    GDViewControl_register();
    GDViewControl_staticInit();
    GDViewControl_initFields(this);
}

GDViewControl* GDViewControl_new(void) {
    GDViewControl* this = JAVA_NEW(GDViewControl);
    GDViewControl_init(this);
    return this;
}


void GDViewControl_meter(GDViewControl* this, int32_t width, int32_t height, double maximum, double value) {
        if (width < 1 || height < 1 || width > 4096 || height > 4096 || width * height > 4194304) {
            java_throw(J_X(java_exception_new("IllegalArgumentException", "Invalid continuous bar dimensions")));
        }
        J_S(((typeof(&GDViewControl_slider)) java_virtual_method(this, "slider", "slider(int|int|int|int|double|double|double|double|)", (void*) &GDViewControl_slider))(this, width, height, 1, 0x1877d3, 0, maximum, 0, value));
        J_S(J_SET(this->readOnly, true));
        J_S(J_SET(this->topAligned, true));
}


double GDViewControl_maximum(GDViewControl* this) {
        return J_X(J_F(this->high));
}


bool GDViewControl_isMeter(GDViewControl* this) {
        return J_X(J_F(this->topAligned));
}


int32_t GDViewControl_parseColor(GDViewControl* this, const char* tint) {
        return J_X(J_X(GDRichText_rgb(J_X(java_string_replace(tint, " ", "")))));
}


void GDViewControl_slider(GDViewControl* this, int32_t length, int32_t height, int32_t thumb, int32_t tint, double minimum, double maximum, double interval, double initial) {
        J_S(J_SET(this->width, J_X(JAVA_MAX(1, length))));
        J_S(J_SET(this->trackHeight, J_X(JAVA_MAX(1, height))));
        J_S(J_SET(this->size, J_X(JAVA_MAX(1, thumb))));
        J_S(J_SET(this->color, tint));
        J_S(J_SET(this->low, minimum));
        J_S(J_SET(this->high, maximum));
        J_S(J_SET(this->spacing, interval));
        J_S(((typeof(&GDViewControl_setValue)) java_virtual_method(this, "setValue", "setValue(double|)", (void*) &GDViewControl_setValue))(this, initial));
}


void GDViewControl_checkbox(GDViewControl* this, int32_t side, int32_t tint, bool initial) {
        J_S(J_SET(this->checkbox, true));
        J_S(J_SET(this->color, tint));
        J_S(J_SET(this->size, side));
        J_S(J_SET(this->checked, initial));
}


void GDViewControl_setChecked(GDViewControl* this, bool value) {
        J_S(J_SET(this->checked, value));
}


void GDViewControl_setReadOnly(GDViewControl* this, bool readOnly) {
        J_S(J_SET(this->readOnly, readOnly));
}


bool GDViewControl_checked(GDViewControl* this) {
        return J_X(J_F(this->checked));
}


void GDViewControl_setValue(GDViewControl* this, double next) {
        J_S(J_SET(this->value, J_X(JAVA_MIN(J_F(this->high), J_X(JAVA_MAX(J_F(this->low), next))))));
}


void GDViewControl_setMaximum(GDViewControl* this, double maximum) {
        J_S(J_SET(this->high, J_X(JAVA_MAX(J_F(this->low), maximum))));
        J_S(((typeof(&GDViewControl_setValue)) java_virtual_method(this, "setValue", "setValue(double|)", (void*) &GDViewControl_setValue))(this, J_F(this->value)));
}


double GDViewControl_value(GDViewControl* this) {
        return J_X(J_F(this->value));
}


bool GDViewControl_contains(GDViewControl* this, int32_t x, int32_t y) {
        if (J_F(this->readOnly)) {
            return false;
        }
        if (J_F(this->checkbox)) {
            return J_X(J_X(J_X(x >= 0 && y >= 0 && J_X(x < J_F(this->size))) && J_X(y < J_F(this->size))));
        }
        return J_X(J_X(J_X(J_X(J_X(!J_F(this->border)) && J_X(x >= J_X(J_X(-J_F(this->size)) / 2))) && J_X(x <= J_X(J_F(this->width) + J_X(J_F(this->size) / 2)))) && J_X(J_X(JAVA_ABS(y)) <= J_F(this->size))));
}


void GDViewControl_input(GDViewControl* this, int32_t x, bool press) {
        if (J_F(this->readOnly)) {
            return;
        }
        if (J_F(this->checkbox)) {
            if (press) {
                J_S(J_SET(this->checked, J_X(!J_F(this->checked))));
            }
            return;
        }
        double offset = J_X(J_X(J_X(((double) x) * (J_X(J_F(this->high) - J_F(this->low)))) / ((double) J_F(this->width))));
        if (J_X(J_F(this->spacing) > 0.0)) {
            int64_t ticks = J_X(J_X(JAVA_ROUND(J_X(offset / J_F(this->spacing)))));
            double inverse = J_X(J_X(1.0 / J_F(this->spacing)));
            J_S(((typeof(&GDViewControl_setValue)) java_virtual_method(this, "setValue", "setValue(double|)", (void*) &GDViewControl_setValue))(this, J_X(J_F(this->low) + (J_X((J_X(inverse == J_X(rint(inverse))) ? ((double) ticks) / inverse : J_X(((double) ticks) * J_F(this->spacing))))))));
        } else {
            J_S(((typeof(&GDViewControl_setValue)) java_virtual_method(this, "setValue", "setValue(double|)", (void*) &GDViewControl_setValue))(this, J_X(J_F(this->low) + offset)));
        }
}


void GDViewControl_rectangle(GDViewControl* this, int32_t x1, int32_t y1, int32_t x2, int32_t y2, int32_t tint) {
        J_S(J_SET(this->border, true));
        J_S(J_SET(this->drawBorder, true));
        J_S(J_SET(this->left, x1));
        J_S(J_SET(this->top, y1));
        J_S(J_SET(this->right, x2));
        J_S(J_SET(this->bottom, y2));
        J_S(J_SET(this->color, tint));
}


void GDViewControl_beginFrame(GDViewControl* this) {
        J_S(J_SET(this->drawBorder, false));
}


static void GDViewControl_paintMeter(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y) {
        int32_t filled = J_X(J_X((J_X(J_F(this->high) > J_F(this->low)) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(((double) J_F(this->width)) * (J_X(J_F(this->value) - J_F(this->low)))) / (J_X(J_F(this->high) - J_F(this->low)))))))) : 0)));
        int32_t length = J_X(J_X(J_F(this->width) * J_F(this->trackHeight)));
        if (J_X(J_X(J_X(length != J_X(java_array_length(J_F(this->pixels)))) || J_X(filled != J_F(this->filledWidth))) || J_X(J_F(this->lineColor) != J_F(this->color)))) {
            if (J_X(J_X(java_array_length(J_F(this->pixels))) != length)) {
                J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, length))));
            }
            J_S(J_SET(this->lineColor, J_F(this->color)));
            J_S(J_SET(this->filledWidth, filled));
            int32_t paint = J_X(J_X(((int32_t) 0xff000000u) | J_F(this->color)));
            for (int32_t column = 0; J_X(column < J_F(this->width)); column++) {
                J_S(J_SET((*JAVA_AT(J_F(this->pixels), column)), (column < filled ? paint : 0x609ba9b8)));
            }
            for (int32_t offset = J_X(J_F(this->width)); offset < length; J_S(offset += J_F(this->width))) {
                J_S(java_array_copy(J_F(this->pixels), 0, J_F(this->pixels), offset, J_F(this->width)));
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, J_F(this->width), x, J_X((J_F(this->topAligned) ? y : J_X(y - J_X(J_F(this->trackHeight) / 2)))), J_F(this->width), J_F(this->trackHeight), true); }));
}


static void GDViewControl_edge(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y, int32_t width, int32_t height) {
        int32_t left = J_X(J_X(JAVA_MAX(x, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); })))));
        int32_t top = J_X(J_X(JAVA_MAX(y, J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); })))));
        int32_t right = J_X(J_X(({ auto jo1 = J_X(x + width); JAVA_MIN(jo1, J_X(({ auto jo2 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipX)) java_virtual_method(c23_receiver, "getClipX", "getClipX()", (void*) &Graphics_getClipX))(c23_receiver); }))); jo2 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipWidth)) java_virtual_method(c23_receiver, "getClipWidth", "getClipWidth()", (void*) &Graphics_getClipWidth))(c23_receiver); })); }))); })));
        int32_t bottom = J_X(J_X(JAVA_MIN(y + height, J_X(({ auto jo3 = J_X(J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipY)) java_virtual_method(c23_receiver, "getClipY", "getClipY()", (void*) &Graphics_getClipY))(c23_receiver); }))); jo3 + J_X(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_getClipHeight)) java_virtual_method(c23_receiver, "getClipHeight", "getClipHeight()", (void*) &Graphics_getClipHeight))(c23_receiver); })); })))));
        if (left >= right || top >= bottom) {
            return;
        }
        int32_t length = (right - left) * (bottom - top);
        if (J_X(J_X(length > J_X(java_array_length(J_F(this->pixels)))) || J_X(J_F(this->lineColor) != J_F(this->color)))) {
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, length))));
            J_S(J_SET(this->lineColor, J_F(this->color)));
            J_S(Arrays_fill(J_F(this->pixels), J_X(((int32_t) 0xff000000u) | J_F(this->color))));
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, right - left, left, top, right - left, bottom - top, true); }));
}


void GDViewControl_paint(GDViewControl* this, Graphics* graphics, int32_t x, int32_t y) {
        if (J_F(this->border)) {
            if (J_F(this->drawBorder)) {
                int32_t width = J_X(J_X(J_F(this->right) - J_F(this->left)));
                int32_t height = J_X(J_X(J_F(this->bottom) - J_F(this->top)));
                J_S(GDViewControl_edge(this, graphics, J_X(x + J_F(this->left)), J_X(y + J_F(this->top)), width, J_F(this->thickness)));
                J_S(GDViewControl_edge(this, graphics, J_X(x + J_F(this->left)), J_X(J_X(y + J_F(this->bottom)) - J_F(this->thickness)), width, J_F(this->thickness)));
                J_S(GDViewControl_edge(this, graphics, J_X(x + J_F(this->left)), J_X(y + J_F(this->top)), J_F(this->thickness), height));
                J_S(GDViewControl_edge(this, graphics, J_X(J_X(x + J_F(this->right)) - J_F(this->thickness)), J_X(y + J_F(this->top)), J_F(this->thickness), height));
            }
            return;
        }
        if (J_X(J_X(J_F(this->readOnly) && J_X(!J_F(this->checkbox))) && (J_X(J_F(this->topAligned) || J_X(J_F(this->trackHeight) >= J_F(this->size)))))) {
            J_S(GDViewControl_paintMeter(this, graphics, x, y));
            return;
        }
        int32_t radius = J_X(J_X(J_F(this->size) / 2));
        int32_t width = J_X(J_X((J_F(this->checkbox) ? J_F(this->size) : J_X(J_F(this->width) + J_F(this->size)))));
        if (J_X(width <= 0 || J_X(J_F(this->size) <= 0))) {
            return;
        }
        if (J_X(J_X(java_array_length(J_F(this->pixels))) != J_X(width * J_F(this->size)))) {
            J_S(J_SET(this->pixels, J_X(JAVA_ARRAY_NEW(int32_t, J_X(width * J_F(this->size))))));
        }
        int32_t thumb = J_X(J_X(radius + (J_X((J_X(J_F(this->high) > J_F(this->low)) ? J_X(JAVA_TO_INT32(J_X(JAVA_ROUND(J_X(J_X(((double) J_F(this->width)) * (J_X(J_F(this->value) - J_F(this->low)))) / (J_X(J_F(this->high) - J_F(this->low)))))))) : 0)))));
        int32_t ink = J_X(J_X(((int32_t) 0xff000000u) | J_F(this->color)));
        for (int32_t row = 0; J_X(row < J_F(this->size)); row++) {
            for (int32_t column = 0; column < width; column++) {
                int32_t pixel = 0;
                if (J_F(this->checkbox)) {
                    bool edge = J_X(J_X(J_X(row < 2 || column < 2 || J_X(row >= J_X(J_F(this->size) - 2))) || J_X(column >= J_X(J_F(this->size) - 2))));
                    bool tick = J_X(J_X(J_X(J_X(J_X(JAVA_ABS(J_X(J_X(row + J_X(JAVA_ABS(J_X(column - J_X(J_F(this->size) / 3))))) - J_X(J_X(J_F(this->size) * 2) / 3)))) <= 1) && J_X(column >= J_X(J_F(this->size) / 6))) && J_X(column < J_X(J_X(J_F(this->size) * 5) / 6))));
                    J_S(pixel = J_X((J_X(edge || (J_X(J_F(this->checked) && !tick))) ? ink : ((int32_t) 0xffffffffu))));
                } else {
                    int32_t dx = column - thumb;
                    int32_t dy = row - radius;
                    if (dx * dx + dy * dy <= radius * radius) {
                        pixel = ink;
                    } else if (J_X(J_X(column >= radius && column < width - radius && J_X(row >= J_X(radius - J_X(J_F(this->trackHeight) / 2)))) && J_X(row < J_X(J_X(radius - J_X(J_F(this->trackHeight) / 2)) + J_F(this->trackHeight))))) {
                        pixel = (column < thumb ? ink : ((int32_t) 0xff9ba9b8u));
                    }
                }
                J_S(J_SET((*JAVA_AT(J_F(this->pixels), row * width + column)), pixel));
            }
        }
        J_S(({ void* c23_receiver = (void*) (graphics); ((typeof(&Graphics_drawRGB)) java_virtual_method(c23_receiver, "drawRGB", "drawRGB(int[]|int|int|int|int|int|int|boolean|)", (void*) &Graphics_drawRGB))(c23_receiver, J_F(this->pixels), 0, width, J_X((J_F(this->checkbox) ? x : x - radius)), J_X((J_F(this->checkbox) ? y : y - radius)), width, J_F(this->size), true); }));
}

